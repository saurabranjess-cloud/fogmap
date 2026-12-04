<?php
declare(strict_types=1);

require_once __DIR__ . '/includes/auth.php';
require_once __DIR__ . '/includes/kmeans.php';
require_once __DIR__ . '/includes/floyd.php';

header('Cache-Control: no-store');
header('Content-Type: application/json; charset=utf-8');

set_exception_handler(static function (Throwable $exception): void {
    error_log('FogMap API error: ' . $exception->getMessage());
    json_out([
        'ok' => false,
        'error' => 'The PHP backend could not complete the request. Check the database configuration and server logs.',
    ], 500);
});

function api_fail(string $message, int $status = 400): void
{
    json_out(['ok' => false, 'error' => $message], $status);
}

function api_personnel(array $user): void
{
    if ($user['role'] === 'Administrator') {
        api_fail('This page is available to MHO and RHU personnel only.', 403);
    }
}

function api_success(array $data = [], int $status = 200): void
{
    json_out(['ok' => true] + $data, $status);
}

function api_input(): array
{
    $raw = file_get_contents('php://input');
    $input = json_decode($raw === false ? '' : $raw, true);
    if (!is_array($input)) {
        api_fail('Request body must be valid JSON.');
    }
    return $input;
}

function api_check_csrf(array $input): void
{
    if (!csrf_ok(isset($input['csrf']) && is_string($input['csrf']) ? $input['csrf'] : null)) {
        api_fail('Your session expired. Refresh the page and try again.', 419);
    }
}

function api_current_user(PDO $pdo): array
{
    $stored = current_user();
    if (!$stored || empty($stored['id'])) {
        api_fail('Please log in to continue.', 401);
    }
    $stmt = $pdo->prepare('SELECT id, full_name, username, email, role, office, is_active, last_login, created_at FROM users WHERE id = ?');
    $stmt->execute([(int) $stored['id']]);
    $user = $stmt->fetch();
    if (!$user || (int) $user['is_active'] !== 1) {
        unset($_SESSION['fogmap_user']);
        api_fail('This account is disabled or no longer exists.', 401);
    }
    $_SESSION['fogmap_user'] = $user;
    return $user;
}

function api_admin(PDO $pdo): array
{
    $user = api_current_user($pdo);
    if ($user['role'] !== 'Administrator') {
        api_fail('Administrator access is required.', 403);
    }
    return $user;
}

function api_nearest_node(array $nodes, float $lat, float $lng): array
{
    if (!$nodes) {
        api_fail('The road network has no nodes. Reinstall the system data first.', 500);
    }
    $best = $nodes[0];
    $bestDistance = PHP_FLOAT_MAX;
    foreach ($nodes as $node) {
        $distance = hypot($lat - (float) $node['lat'], $lng - (float) $node['lng']);
        if ($distance < $bestDistance) {
            $bestDistance = $distance;
            $best = $node;
        }
    }
    return $best;
}

function api_public_user(array $user): array
{
    unset($user['password_hash']);
    return $user;
}

$action = (string) ($_GET['action'] ?? '');
$method = strtoupper((string) ($_SERVER['REQUEST_METHOD'] ?? 'GET'));
$pdo = null;

if ($action === 'session' && $method === 'GET') {
    $user = null;
    if (current_user()) {
        $pdo = fogmap_pdo();
        $stored = current_user();
        $stmt = $pdo->prepare('SELECT id, full_name, username, email, role, office, is_active, last_login, created_at FROM users WHERE id = ?');
        $stmt->execute([(int) ($stored['id'] ?? 0)]);
        $fresh = $stmt->fetch();
        if ($fresh && (int) $fresh['is_active'] === 1) {
            $_SESSION['fogmap_user'] = $fresh;
            $user = api_public_user($fresh);
        } else {
            unset($_SESSION['fogmap_user']);
        }
    }
    api_success(['user' => $user, 'csrf' => csrf_token()]);
}

if ($action === 'profile-photo' && $method === 'GET') {
    $pdo = fogmap_pdo();
    $user = api_current_user($pdo);
    $stmt = $pdo->prepare('SELECT mime_type, photo_data FROM user_profile_photos WHERE user_id = ?');
    $stmt->execute([$user['id']]);
    $photo = $stmt->fetch();
    if (!$photo || !in_array($photo['mime_type'], ['image/jpeg', 'image/png', 'image/webp'], true)) {
        api_fail('Profile photo not found.', 404);
    }
    header('Content-Type: ' . $photo['mime_type']);
    header('Content-Length: ' . strlen($photo['photo_data']));
    header('Cache-Control: private, no-store');
    header('X-Content-Type-Options: nosniff');
    echo $photo['photo_data'];
    exit;
}

if ($method !== 'POST') {
    api_fail('Unsupported request method.', 405);
}

$contentType = (string) ($_SERVER['CONTENT_TYPE'] ?? '');
$input = stripos($contentType, 'multipart/form-data') === 0 ? $_POST : api_input();
api_check_csrf($input);
$action = (string) ($input['action'] ?? $action);

if ($action === 'login') {
    $login = trim((string) ($input['username'] ?? ''));
    $password = (string) ($input['password'] ?? '');
    $result = attempt_login($login, $password);
    if (!$result['ok']) {
        api_fail($result['error'], 401);
    }
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
    api_success(['user' => api_public_user($result['user']), 'csrf' => csrf_token()]);
}

if ($action === 'signup') {
    $role = (string) ($input['role'] ?? 'RHU');
    if (!in_array($role, ['MHO', 'RHU'], true)) {
        api_fail('Public registration is limited to MHO and RHU personnel.');
    }
    $result = register_user(
        (string) ($input['full_name'] ?? ''),
        (string) ($input['username'] ?? ''),
        (string) ($input['email'] ?? ''),
        (string) ($input['password'] ?? ''),
        $role,
        (string) ($input['office'] ?? 'Municipal Health Office')
    );
    if (!$result['ok']) {
        api_fail($result['error']);
    }
    api_success(['message' => 'Account created. You can now log in.'], 201);
}

if ($action === 'forgot-password') {
    api_fail('Password reset email is not configured on this PHP host. Contact your administrator to reset your account.', 501);
}

if ($action === 'logout') {
    logout_user();
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
    api_success(['csrf' => csrf_token()]);
}

$pdo = fogmap_pdo();
$user = api_current_user($pdo);

if ($action === 'profile-get') {
    $stmt = $pdo->prepare('SELECT professional_title, background_info, interests, updated_at FROM user_profiles WHERE user_id = ?');
    $stmt->execute([$user['id']]);
    $profile = $stmt->fetch() ?: [
        'professional_title' => '',
        'background_info' => '',
        'interests' => '',
        'updated_at' => null,
    ];
    $photoStmt = $pdo->prepare('SELECT updated_at FROM user_profile_photos WHERE user_id = ?');
    $photoStmt->execute([$user['id']]);
    $photoUpdatedAt = $photoStmt->fetchColumn();
    $profile['has_photo'] = $photoUpdatedAt !== false;
    $profile['photo_updated_at'] = $photoUpdatedAt !== false ? $photoUpdatedAt : null;
    api_success(['personal_profile' => $profile]);
}

if ($action === 'profile-save') {
    $title = trim((string) ($input['professional_title'] ?? ''));
    $background = trim((string) ($input['background_info'] ?? ''));
    $interests = trim((string) ($input['interests'] ?? ''));
    if (preg_match('/\A.{0,120}\z/us', $title) !== 1 ||
        preg_match('/\A.{0,5000}\z/us', $background) !== 1 ||
        preg_match('/\A.{0,2000}\z/us', $interests) !== 1) {
        api_fail('Keep the title to 120 characters, background to 5,000, and interests to 2,000.');
    }

    $stmt = $pdo->prepare(
        'INSERT INTO user_profiles (user_id, professional_title, background_info, interests) VALUES (?,?,?,?)
         ON DUPLICATE KEY UPDATE professional_title=VALUES(professional_title), background_info=VALUES(background_info), interests=VALUES(interests)'
    );
    $stmt->execute([$user['id'], $title, $background, $interests]);
    $stmt = $pdo->prepare('SELECT professional_title, background_info, interests, updated_at FROM user_profiles WHERE user_id = ?');
    $stmt->execute([$user['id']]);
    api_success(['personal_profile' => $stmt->fetch(), 'message' => 'Your personal profile has been saved.']);
}

if ($action === 'profile-photo-save') {
    $upload = $_FILES['photo'] ?? null;
    if (!is_array($upload) || !isset($upload['error'], $upload['tmp_name'], $upload['size'])) {
        api_fail('Choose a photo to upload.');
    }
    if ($upload['error'] !== UPLOAD_ERR_OK) {
        if ($upload['error'] === UPLOAD_ERR_INI_SIZE || $upload['error'] === UPLOAD_ERR_FORM_SIZE) {
            api_fail('Photo must be no larger than 2 MB.');
        }
        api_fail('The photo upload did not complete. Choose a photo and try again.');
    }
    if ((int) $upload['size'] < 1 || (int) $upload['size'] > 2097152 || !is_uploaded_file((string) $upload['tmp_name'])) {
        api_fail('Photo must be a valid image no larger than 2 MB.');
    }

    $imageInfo = false;
    set_error_handler(static function (int $severity, string $message, string $file, int $line): bool {
        throw new ErrorException($message, 0, $severity, $file, $line);
    });
    try {
        $imageInfo = getimagesize((string) $upload['tmp_name']);
    } catch (ErrorException $exception) {
        $imageInfo = false;
    } finally {
        restore_error_handler();
    }

    $mime = is_array($imageInfo) ? (string) ($imageInfo['mime'] ?? '') : '';
    $width = is_array($imageInfo) ? (int) ($imageInfo[0] ?? 0) : 0;
    $height = is_array($imageInfo) ? (int) ($imageInfo[1] ?? 0) : 0;
    if (!in_array($mime, ['image/jpeg', 'image/png', 'image/webp'], true) ||
        $width < 1 || $height < 1 || $width > 6000 || $height > 6000 || $width * $height > 20000000) {
        api_fail('Upload a valid JPEG, PNG, or WebP image with dimensions no larger than 6,000 by 6,000 pixels.');
    }

    $photoData = file_get_contents((string) $upload['tmp_name']);
    if ($photoData === false) {
        api_fail('The uploaded photo could not be read.');
    }
    $stmt = $pdo->prepare(
        'INSERT INTO user_profile_photos (user_id, mime_type, photo_data) VALUES (?,?,?)
         ON DUPLICATE KEY UPDATE mime_type=VALUES(mime_type), photo_data=VALUES(photo_data), updated_at=CURRENT_TIMESTAMP'
    );
    $stmt->execute([$user['id'], $mime, $photoData]);
    api_success(['message' => 'Professional photo uploaded.']);
}

if ($action === 'profile-photo-remove') {
    $stmt = $pdo->prepare('DELETE FROM user_profile_photos WHERE user_id = ?');
    $stmt->execute([$user['id']]);
    api_success(['message' => 'Profile photo removed.']);
}

if ($action === 'data' && $method === 'POST') {
    $barangays = $pdo->query('SELECT * FROM barangays ORDER BY name')->fetchAll();
    foreach ($barangays as &$barangay) {
        $barangay['boundary_json'] = json_decode((string) $barangay['boundary_json'], true) ?: [];
    }
    unset($barangay);

    $barangayStatuses = $pdo->query('SELECT s.barangay_id, b.name AS barangay_name, s.status, s.notes, s.updated_by, s.updated_at, u.full_name AS updated_by_name FROM barangay_risk_status s JOIN barangays b ON b.id = s.barangay_id LEFT JOIN users u ON u.id = s.updated_by ORDER BY b.name')->fetchAll();
    $cases = $pdo->query('SELECT c.*, b.name AS barangay_name FROM disease_cases c JOIN barangays b ON b.id = c.barangay_id ORDER BY c.date_reported DESC, c.id DESC')->fetchAll();
    $hotspots = $pdo->query('SELECT * FROM hotspots ORDER BY FIELD(risk_level, "High", "Moderate", "Low"), case_count DESC')->fetchAll();
    $nodes = $pdo->query('SELECT * FROM network_nodes ORDER BY name')->fetchAll();
    $edges = $pdo->query('SELECT * FROM road_edges')->fetchAll();
    $routes = $pdo->query('SELECT * FROM routes ORDER BY created_at DESC LIMIT 50')->fetchAll();
    foreach ($routes as &$route) {
        $route['summary_json'] = json_decode((string) $route['summary_json'], true) ?: [];
    }
    unset($route);
    $lastAnalysis = $pdo->query('SELECT result_json FROM analysis_runs ORDER BY id DESC LIMIT 1')->fetchColumn();
    $lastAnalysis = $lastAnalysis ? json_decode((string) $lastAnalysis, true) : null;

    api_success([
        'barangays' => $barangays,
        'barangay_statuses' => $barangayStatuses,
        'cases' => $cases,
        'hotspots' => $hotspots,
        'nodes' => $nodes,
        'edges' => $edges,
        'routes' => $routes,
        'last_analysis' => $lastAnalysis,
    ]);
}

if ($action === 'barangay-status-save') {
    api_personnel($user);
    $barangayId = (int) ($input['barangay_id'] ?? 0);
    $status = (string) ($input['status'] ?? '');
    $notes = trim((string) ($input['notes'] ?? ''));
    $noteLength = preg_match_all('/./us', $notes);
    if ($barangayId < 1 || !in_array($status, ['Safe', 'Risky'], true) || $noteLength === false || $noteLength > 500) {
        api_fail('Choose a valid barangay status and keep notes to 500 characters or fewer.');
    }

    $barangayCheck = $pdo->prepare('SELECT id FROM barangays WHERE id = ?');
    $barangayCheck->execute([$barangayId]);
    if (!$barangayCheck->fetchColumn()) {
        api_fail('Choose a valid barangay.');
    }

    $stmt = $pdo->prepare('INSERT INTO barangay_risk_status (barangay_id, status, notes, updated_by) VALUES (?, ?, ?, ?) ON DUPLICATE KEY UPDATE status = VALUES(status), notes = VALUES(notes), updated_by = VALUES(updated_by), updated_at = CURRENT_TIMESTAMP');
    $stmt->execute([$barangayId, $status, $notes, $user['id']]);
    api_success(['message' => 'Barangay status saved.']);
}

if ($action === 'users') {
    api_admin($pdo);
    $users = $pdo->query('SELECT id, full_name, username, email, role, office, is_active, last_login, created_at FROM users ORDER BY role, full_name')->fetchAll();
    api_success(['users' => $users]);
}

if ($action === 'case-save') {
    api_personnel($user);
    $id = (int) ($input['id'] ?? 0);
    $code = trim((string) ($input['case_code'] ?? ''));
    $disease = (string) ($input['disease_type'] ?? '');
    $patientRef = trim((string) ($input['patient_ref'] ?? ''));
    $barangayId = (int) ($input['barangay_id'] ?? 0);
    $location = trim((string) ($input['location_detail'] ?? ''));
    $date = (string) ($input['date_reported'] ?? '');
    $lat = filter_var($input['lat'] ?? null, FILTER_VALIDATE_FLOAT);
    $lng = filter_var($input['lng'] ?? null, FILTER_VALIDATE_FLOAT);
    $status = (string) ($input['status'] ?? '');
    $notes = trim((string) ($input['notes'] ?? ''));
    $validDate = DateTime::createFromFormat('!Y-m-d', $date);
    if ($code === '' || $patientRef === '' || $barangayId < 1 ||
        !in_array($disease, ['Dengue', 'Malaria', 'Leptospirosis'], true) ||
        !in_array($status, ['Active', 'Under Treatment', 'Recovered', 'Referred'], true) ||
        !$validDate || $validDate->format('Y-m-d') !== $date || $lat === false || $lng === false ||
        $lat < -90 || $lat > 90 || $lng < -180 || $lng > 180) {
        api_fail('Please provide a valid case ID, patient reference, barangay, disease, date, status, and coordinates.');
    }
    $barangayCheck = $pdo->prepare('SELECT id FROM barangays WHERE id = ?');
    $barangayCheck->execute([$barangayId]);
    if (!$barangayCheck->fetch()) {
        api_fail('The selected barangay does not exist.');
    }
    if ($id > 0) {
        $exists = $pdo->prepare('SELECT id FROM disease_cases WHERE id=?');
        $exists->execute([$id]);
        if (!$exists->fetch()) {
            api_fail('The case record was not found.', 404);
        }
        $stmt = $pdo->prepare('UPDATE disease_cases SET case_code=?, disease_type=?, patient_ref=?, barangay_id=?, location_detail=?, date_reported=?, lat=?, lng=?, status=?, notes=? WHERE id=?');
        $stmt->execute([$code, $disease, $patientRef, $barangayId, $location, $date, $lat, $lng, $status, $notes, $id]);
        api_success(['message' => 'Case updated.']);
    }
    $stmt = $pdo->prepare('INSERT INTO disease_cases (case_code, disease_type, patient_ref, barangay_id, location_detail, date_reported, lat, lng, status, notes, created_by) VALUES (?,?,?,?,?,?,?,?,?,?,?)');
    $stmt->execute([$code, $disease, $patientRef, $barangayId, $location, $date, $lat, $lng, $status, $notes, $user['id']]);
    api_success(['message' => 'Case recorded.'], 201);
}

if ($action === 'case-delete') {
    api_personnel($user);
    $id = (int) ($input['id'] ?? 0);
    if ($id < 1) {
        api_fail('A valid case ID is required.');
    }
    $stmt = $pdo->prepare('DELETE FROM disease_cases WHERE id = ?');
    $stmt->execute([$id]);
    if ($stmt->rowCount() === 0) {
        api_fail('The case record was not found.', 404);
    }
    api_success(['message' => 'Case record deleted.']);
}

if ($action === 'analysis-run') {
    api_personnel($user);
    $disease = (string) ($input['disease'] ?? '');
    if ($disease !== '' && !in_array($disease, ['Dengue', 'Malaria', 'Leptospirosis'], true)) {
        api_fail('Invalid disease filter.');
    }
    $k = max(2, min(6, (int) ($input['k'] ?? 3)));
    $sql = 'SELECT c.id, c.lat, c.lng, c.case_code AS code, c.disease_type AS disease, b.name AS barangay FROM disease_cases c JOIN barangays b ON b.id = c.barangay_id';
    $params = [];
    if ($disease !== '') {
        $sql .= ' WHERE c.disease_type = ?';
        $params[] = $disease;
    }
    $stmt = $pdo->prepare($sql);
    $stmt->execute($params);
    $points = array_map(static fn(array $row): array => [
        'id' => (int) $row['id'], 'lat' => (float) $row['lat'], 'lng' => (float) $row['lng'],
        'barangay' => $row['barangay'], 'disease' => $row['disease'], 'code' => $row['code'],
    ], $stmt->fetchAll());
    if (!$points) {
        api_fail('There are no cases to analyze for this filter.');
    }
    $result = kmeans_cluster($points, $k);
    $pdo->beginTransaction();
    try {
        $runId = persist_kmeans_run($pdo, $result, (int) $user['id'], ['disease' => $disease, 'k' => $k]);
        $pdo->commit();
    } catch (PDOException $e) {
        $pdo->rollBack();
        throw $e;
    }
    api_success(['result' => $result, 'analysis_id' => $runId]);
}

if ($action === 'route-save') {
    api_personnel($user);
    $nodes = $pdo->query('SELECT * FROM network_nodes ORDER BY kind, name')->fetchAll();
    $edges = $pdo->query('SELECT * FROM road_edges')->fetchAll();
    $hotspots = $pdo->query('SELECT * FROM hotspots ORDER BY FIELD(risk_level, "High", "Moderate", "Low"), case_count DESC')->fetchAll();
    if (!$nodes) {
        api_fail('The road network is empty. Install system data first.', 500);
    }
    if (!$hotspots) {
        $rows = $pdo->query('SELECT c.id, c.lat, c.lng, c.disease_type AS disease, b.name AS barangay FROM disease_cases c JOIN barangays b ON b.id = c.barangay_id')->fetchAll();
        $points = array_map(static fn(array $row): array => [
            'id' => (int) $row['id'], 'lat' => (float) $row['lat'], 'lng' => (float) $row['lng'],
            'barangay' => $row['barangay'], 'disease' => $row['disease'],
        ], $rows);
        if ($points) {
            $analysis = kmeans_cluster($points, 3);
            persist_kmeans_run($pdo, $analysis, (int) $user['id']);
            $hotspots = $pdo->query('SELECT * FROM hotspots ORDER BY FIELD(risk_level, "High", "Moderate", "Low"), case_count DESC')->fetchAll();
        }
    }
    if (!$hotspots) {
        api_fail('There are no hotspots. Record cases before planning a route.');
    }
    $startId = (int) ($input['start_node'] ?? 0);
    $priority = (string) ($input['priority'] ?? 'High');
    if (!in_array($priority, ['High', 'Moderate', 'Low', 'All'], true)) {
        api_fail('Choose a valid route priority.');
    }
    $selected = array_map('intval', is_array($input['hotspots'] ?? null) ? $input['hotspots'] : []);
    $fw = floyd_warshall($nodes, $edges);
    $startIndex = $fw['index'][(string) $startId] ?? null;
    if ($startIndex === null) {
        api_fail('Choose a valid starting point.');
    }

    $visitIndices = [];
    $hotspotByNode = [];
    foreach ($hotspots as $hotspot) {
        if ($selected && !in_array((int) $hotspot['id'], $selected, true)) {
            continue;
        }
        if ($priority !== 'All' && $hotspot['risk_level'] !== $priority && !$selected) {
            continue;
        }
        $nearest = api_nearest_node($nodes, (float) $hotspot['lat'], (float) $hotspot['lng']);
        $index = $fw['index'][(string) $nearest['id']] ?? null;
        if ($index !== null) {
            $visitIndices[] = $index;
            $hotspotByNode[$index] = $hotspot;
        }
    }
    if (!$visitIndices) {
        foreach ($hotspots as $hotspot) {
            if ($hotspot['risk_level'] === 'High') {
                $nearest = api_nearest_node($nodes, (float) $hotspot['lat'], (float) $hotspot['lng']);
                $index = $fw['index'][(string) $nearest['id']];
                $visitIndices[] = $index;
                $hotspotByNode[$index] = $hotspot;
            }
        }
    }
    $plan = plan_fogging_route($fw, $startIndex, $visitIndices, $priority);
    $polyline = [];
    foreach ($plan['full_path'] as $nodeIndex) {
        $node = $fw['nodes'][$nodeIndex];
        $polyline[] = [(float) $node['lat'], (float) $node['lng']];
    }
    $stops = [];
    foreach ($plan['visit_order'] as $sequence => $nodeIndex) {
        $node = $fw['nodes'][$nodeIndex];
        $label = $sequence === 0 ? $node['name'] : (($hotspotByNode[$nodeIndex]['barangay'] ?? $node['name']) . ' hotspot');
        $stops[] = [
            'seq' => $sequence, 'node_id' => (int) $node['id'], 'name' => $node['name'], 'label' => $label,
            'lat' => (float) $node['lat'], 'lng' => (float) $node['lng'],
            'risk' => $hotspotByNode[$nodeIndex]['risk_level'] ?? ($sequence === 0 ? 'Start' : ''),
        ];
    }
    $summary = $plan + ['polyline' => $polyline, 'stops' => $stops, 'start_name' => $fw['nodes'][$startIndex]['name']];
    $code = 'RTE-' . date('Ymd-His') . '-' . random_int(100, 999);
    $pdo->beginTransaction();
    try {
        $stmt = $pdo->prepare('INSERT INTO routes (route_code, start_node_id, priority, total_distance_km, hotspots_covered, efficiency, algorithm, summary_json, created_by) VALUES (?,?,?,?,?,?,?,?,?)');
        $stmt->execute([$code, $startId, $priority, $plan['total_distance_km'], $plan['hotspots_covered'], $plan['route_efficiency'], 'Floyd-Warshall', json_encode($summary), $user['id']]);
        $routeId = (int) $pdo->lastInsertId();
        $insertStop = $pdo->prepare('INSERT INTO route_stops (route_id, seq, node_id, stop_label) VALUES (?,?,?,?)');
        foreach ($stops as $stop) {
            $insertStop->execute([$routeId, $stop['seq'], $stop['node_id'], $stop['label']]);
        }
        $pdo->commit();
    } catch (PDOException $e) {
        $pdo->rollBack();
        throw $e;
    }
    api_success(['route' => ['id' => $routeId, 'route_code' => $code] + $summary], 201);
}

if ($action === 'settings-save') {
    $name = trim((string) ($input['full_name'] ?? ''));
    $office = trim((string) ($input['office'] ?? ''));
    $email = trim((string) ($input['email'] ?? ''));
    $password = (string) ($input['password'] ?? '');
    if ($name === '' || !filter_var($email, FILTER_VALIDATE_EMAIL)) {
        api_fail('Enter a valid name and email address.');
    }
    $check = $pdo->prepare('SELECT id FROM users WHERE email = ? AND id <> ? LIMIT 1');
    $check->execute([$email, $user['id']]);
    if ($check->fetch()) {
        api_fail('That email address is already in use.');
    }
    if ($password !== '' && strlen($password) < 8) {
        api_fail('New password must be at least 8 characters long.');
    }
    if ($password !== '') {
        $stmt = $pdo->prepare('UPDATE users SET full_name=?, email=?, office=?, password_hash=? WHERE id=?');
        $stmt->execute([$name, $email, $office, password_hash($password, PASSWORD_DEFAULT), $user['id']]);
    } else {
        $stmt = $pdo->prepare('UPDATE users SET full_name=?, email=?, office=? WHERE id=?');
        $stmt->execute([$name, $email, $office, $user['id']]);
    }
    $stmt = $pdo->prepare('SELECT id, full_name, username, email, role, office, is_active, last_login, created_at FROM users WHERE id=?');
    $stmt->execute([$user['id']]);
    $fresh = $stmt->fetch();
    $_SESSION['fogmap_user'] = $fresh;
    api_success(['user' => $fresh, 'message' => 'Profile saved.']);
}

if ($action === 'user-create') {
    api_admin($pdo);
    $name = trim((string) ($input['full_name'] ?? ''));
    $username = trim((string) ($input['username'] ?? ''));
    $email = trim((string) ($input['email'] ?? ''));
    $role = (string) ($input['role'] ?? 'RHU');
    $office = trim((string) ($input['office'] ?? 'Municipal Health Office'));
    $password = (string) ($input['password'] ?? '');
    if ($name === '' || $username === '' || !filter_var($email, FILTER_VALIDATE_EMAIL) ||
        !in_array($role, ['Administrator', 'MHO', 'RHU'], true) || strlen($password) < 8) {
        api_fail('Provide a name, username, valid email, role, and password of at least 8 characters.');
    }
    $check = $pdo->prepare('SELECT id FROM users WHERE username=? OR email=? LIMIT 1');
    $check->execute([$username, $email]);
    if ($check->fetch()) {
        api_fail('That username or email is already in use.');
    }
    $stmt = $pdo->prepare('INSERT INTO users (full_name, username, email, password_hash, role, office, is_active) VALUES (?,?,?,?,?,?,1)');
    $stmt->execute([$name, $username, $email, password_hash($password, PASSWORD_DEFAULT), $role, $office]);
    api_success(['message' => 'User account created.'], 201);
}

if ($action === 'user-update') {
    api_admin($pdo);
    $id = (int) ($input['id'] ?? 0);
    $role = (string) ($input['role'] ?? '');
    if ($id < 1 || !in_array($role, ['Administrator', 'MHO', 'RHU'], true)) {
        api_fail('Choose a valid user and role.');
    }
    if ($id === (int) $user['id'] && $role !== 'Administrator') {
        api_fail('You cannot remove your own Administrator role.');
    }
    $stmt = $pdo->prepare('UPDATE users SET role=? WHERE id=?');
    $stmt->execute([$role, $id]);
    if ($stmt->rowCount() === 0) {
        $exists = $pdo->prepare('SELECT id FROM users WHERE id=?');
        $exists->execute([$id]);
        if (!$exists->fetch()) {
            api_fail('The user account was not found.', 404);
        }
    }
    api_success(['message' => 'User role updated.']);
}

if ($action === 'user-status') {
    api_admin($pdo);
    $id = (int) ($input['id'] ?? 0);
    $active = filter_var($input['is_active'] ?? null, FILTER_VALIDATE_BOOLEAN, FILTER_NULL_ON_FAILURE);
    if ($id < 1 || $active === null) {
        api_fail('Choose a valid account status.');
    }
    if ($id === (int) $user['id'] && !$active) {
        api_fail('You cannot disable your own account.');
    }
    $stmt = $pdo->prepare('UPDATE users SET is_active=? WHERE id=?');
    $stmt->execute([$active ? 1 : 0, $id]);
    if ($stmt->rowCount() === 0) {
        $exists = $pdo->prepare('SELECT id FROM users WHERE id=?');
        $exists->execute([$id]);
        if (!$exists->fetch()) {
            api_fail('The user account was not found.', 404);
        }
    }
    api_success(['message' => 'Account status updated.']);
}

if ($action === 'user-password') {
    api_admin($pdo);
    $id = (int) ($input['id'] ?? 0);
    $password = (string) ($input['password'] ?? '');
    if ($id < 1 || strlen($password) < 8) {
        api_fail('Provide a new password with at least 8 characters.');
    }
    $stmt = $pdo->prepare('UPDATE users SET password_hash=? WHERE id=?');
    $stmt->execute([password_hash($password, PASSWORD_DEFAULT), $id]);
    if ($stmt->rowCount() === 0) {
        $exists = $pdo->prepare('SELECT id FROM users WHERE id=?');
        $exists->execute([$id]);
        if (!$exists->fetch()) {
            api_fail('The user account was not found.', 404);
        }
    }
    api_success(['message' => 'Password changed. Give the temporary password to the account owner securely.']);
}

api_fail('Unknown API action.', 404);
