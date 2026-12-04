<?php
declare(strict_types=1);
require_once __DIR__ . '/includes/config.php';
$user = require_login();
$pdo = fogmap_pdo();
$pageTitle = 'Disease Case Management';
$active = 'cases';

$barangays = $pdo->query('SELECT * FROM barangays ORDER BY name')->fetchAll();
$diseases = ['Dengue', 'Malaria', 'Leptospirosis'];
$statuses = ['Active', 'Under Treatment', 'Recovered', 'Referred'];

function next_case_code(PDO $pdo): string
{
    $year = date('Y');
    $n = (int) $pdo->query("SELECT COUNT(*) FROM disease_cases WHERE case_code LIKE 'FM-$year-%'")->fetchColumn();
    return 'FM-' . $year . '-' . str_pad((string) ($n + 1), 4, '0', STR_PAD_LEFT);
}

if ($_SERVER['REQUEST_METHOD'] === 'POST' && csrf_ok($_POST['csrf'] ?? null)) {
    $action = $_POST['action'] ?? '';
    if ($action === 'delete' && !empty($_POST['id'])) {
        $pdo->prepare('DELETE FROM disease_cases WHERE id = ?')->execute([(int) $_POST['id']]);
        flash_set('success', 'Case record deleted.');
        header('Location: cases.php');
        exit;
    }
    if ($action === 'save') {
        $id = (int) ($_POST['id'] ?? 0);
        $code = trim((string) ($_POST['case_code'] ?? ''));
        $disease = $_POST['disease_type'] ?? 'Dengue';
        if (!in_array($disease, $diseases, true)) {
            $disease = 'Dengue';
        }
        $ref = trim((string) ($_POST['patient_ref'] ?? ''));
        $barangayId = (int) ($_POST['barangay_id'] ?? 0);
        $loc = trim((string) ($_POST['location_detail'] ?? ''));
        $date = $_POST['date_reported'] ?? date('Y-m-d');
        $lat = (float) ($_POST['lat'] ?? 0);
        $lng = (float) ($_POST['lng'] ?? 0);
        $status = $_POST['status'] ?? 'Active';
        if (!in_array($status, $statuses, true)) {
            $status = 'Active';
        }
        $notes = trim((string) ($_POST['notes'] ?? ''));
        if ($code === '') {
            $code = next_case_code($pdo);
        }
        if ($barangayId && $ref !== '') {
            if ($id > 0) {
                $pdo->prepare('UPDATE disease_cases SET case_code=?, disease_type=?, patient_ref=?, barangay_id=?, location_detail=?, date_reported=?, lat=?, lng=?, status=?, notes=? WHERE id=?')
                    ->execute([$code, $disease, $ref, $barangayId, $loc, $date, $lat, $lng, $status, $notes, $id]);
                flash_set('success', 'Case updated.');
            } else {
                $pdo->prepare('INSERT INTO disease_cases (case_code, disease_type, patient_ref, barangay_id, location_detail, date_reported, lat, lng, status, notes, created_by) VALUES (?,?,?,?,?,?,?,?,?,?,?)')
                    ->execute([$code, $disease, $ref, $barangayId, $loc, $date, $lat, $lng, $status, $notes, $user['id']]);
                flash_set('success', 'Case recorded and geo-tagged.');
            }
            header('Location: cases.php');
            exit;
        }
        flash_set('error', 'Patient reference and barangay are required.');
        header('Location: cases.php');
        exit;
    }
}

$q = trim((string) ($_GET['q'] ?? ''));
$fDisease = $_GET['disease'] ?? '';
$fBarangay = (int) ($_GET['barangay'] ?? 0);
$fStatus = $_GET['status'] ?? '';
$sql = 'SELECT c.*, b.name AS barangay_name FROM disease_cases c JOIN barangays b ON b.id = c.barangay_id WHERE 1=1';
$params = [];
if ($q !== '') {
    $sql .= ' AND (c.case_code LIKE :q OR c.patient_ref LIKE :q OR b.name LIKE :q)';
    $params['q'] = '%' . $q . '%';
}
if ($fDisease !== '') {
    $sql .= ' AND c.disease_type = :d';
    $params['d'] = $fDisease;
}
if ($fBarangay) {
    $sql .= ' AND c.barangay_id = :b';
    $params['b'] = $fBarangay;
}
if ($fStatus !== '') {
    $sql .= ' AND c.status = :s';
    $params['s'] = $fStatus;
}
$sql .= ' ORDER BY c.date_reported DESC, c.id DESC';
$stmt = $pdo->prepare($sql);
$stmt->execute($params);
$cases = $stmt->fetchAll();
$viewId = (int) ($_GET['view'] ?? 0);
$view = null;
if ($viewId) {
    foreach ($cases as $c) {
        if ((int) $c['id'] === $viewId) {
            $view = $c;
            break;
        }
    }
}

$edit = null;
if (!empty($_GET['edit'])) {
    $st = $pdo->prepare('SELECT * FROM disease_cases WHERE id = ?');
    $st->execute([(int) $_GET['edit']]);
    $edit = $st->fetch() ?: null;
}

include __DIR__ . '/includes/header.php';
$next = next_case_code($pdo);
$e = $edit ?? [];
?>
<div class="grid grid-2">
    <div class="card">
        <h2><?php echo $edit ? 'Edit case' : 'Record disease case'; ?></h2>
        <form method="post">
            <input type="hidden" name="csrf" value="<?php echo h(csrf_token()); ?>">
            <input type="hidden" name="action" value="save">
            <input type="hidden" name="id" value="<?php echo (int) ($e['id'] ?? 0); ?>">
            <div class="grid grid-2">
                <div class="field">
                    <label for="case_code">Case ID</label>
                    <input id="case_code" name="case_code" value="<?php echo h($e['case_code'] ?? $next); ?>">
                </div>
                <div class="field">
                    <label for="disease_type">Disease Type</label>
                    <select id="disease_type" name="disease_type">
                        <?php foreach ($diseases as $d): ?>
                            <option <?php echo (($e['disease_type'] ?? '') === $d) ? 'selected' : ''; ?>><?php echo $d; ?></option>
                        <?php endforeach; ?>
                    </select>
                </div>
                <div class="field">
                    <label for="patient_ref">Patient / Case Reference</label>
                    <input id="patient_ref" name="patient_ref" required value="<?php echo h($e['patient_ref'] ?? ''); ?>">
                </div>
                <div class="field">
                    <label for="barangay_id">Barangay</label>
                    <select id="barangay_id" name="barangay_id" required>
                        <option value="">Select barangay</option>
                        <?php foreach ($barangays as $b): ?>
                            <option value="<?php echo $b['id']; ?>" data-lat="<?php echo $b['lat']; ?>" data-lng="<?php echo $b['lng']; ?>" <?php echo ((int) ($e['barangay_id'] ?? 0) === (int) $b['id']) ? 'selected' : ''; ?>><?php echo h($b['name']); ?></option>
                        <?php endforeach; ?>
                    </select>
                </div>
                <div class="field">
                    <label for="location_detail">Location</label>
                    <input id="location_detail" name="location_detail" value="<?php echo h($e['location_detail'] ?? ''); ?>" placeholder="Sitio / purok / landmark">
                </div>
                <div class="field">
                    <label for="date_reported">Date Reported</label>
                    <input id="date_reported" type="date" name="date_reported" value="<?php echo h($e['date_reported'] ?? date('Y-m-d')); ?>">
                </div>
                <div class="field">
                    <label for="lat">Latitude</label>
                    <input id="lat" name="lat" required value="<?php echo h((string) ($e['lat'] ?? MAP_CENTER_LAT)); ?>">
                </div>
                <div class="field">
                    <label for="lng">Longitude</label>
                    <input id="lng" name="lng" required value="<?php echo h((string) ($e['lng'] ?? MAP_CENTER_LNG)); ?>">
                </div>
                <div class="field">
                    <label for="status">Case Status</label>
                    <select id="status" name="status">
                        <?php foreach ($statuses as $s): ?>
                            <option <?php echo (($e['status'] ?? 'Active') === $s) ? 'selected' : ''; ?>><?php echo $s; ?></option>
                        <?php endforeach; ?>
                    </select>
                </div>
            </div>
            <div class="field">
                <label for="notes">Additional Notes</label>
                <textarea id="notes" name="notes"><?php echo h($e['notes'] ?? ''); ?></textarea>
            </div>
            <div class="toolbar">
                <button class="btn btn-primary" type="submit"><?php echo $edit ? 'Save Case' : 'Add Case'; ?></button>
                <?php if ($edit): ?><a class="btn" href="cases.php">New record</a><?php endif; ?>
            </div>
        </form>
        <p class="tiny">Selecting a barangay fills approximate coordinates. Adjust pins for exact geo-tagging. Map preview is below the case table.</p>
    </div>
    <div class="card">
        <h2>Geo-tagged case locations</h2>
        <div id="caseMap" class="map-frame"></div>
        <div class="legend"><span><i class="dot" style="background:#0b4f6c"></i>Dengue</span><span><i class="dot" style="background:#5b21b6"></i>Malaria</span><span><i class="dot" style="background:#0f766e"></i>Leptospirosis</span></div>
    </div>
</div>

<div class="card" style="margin-top:1rem">
    <h2>Recorded cases</h2>
    <form class="toolbar" method="get">
        <div class="field"><label>Search</label><input name="q" value="<?php echo h($q); ?>" placeholder="Case ID, reference, barangay"></div>
        <div class="field"><label>Disease</label>
            <select name="disease"><option value="">All</option>
                <?php foreach ($diseases as $d): ?><option <?php echo $fDisease === $d ? 'selected' : ''; ?>><?php echo $d; ?></option><?php endforeach; ?>
            </select>
        </div>
        <div class="field"><label>Barangay</label>
            <select name="barangay"><option value="0">All</option>
                <?php foreach ($barangays as $b): ?><option value="<?php echo $b['id']; ?>" <?php echo $fBarangay === (int) $b['id'] ? 'selected' : ''; ?>><?php echo h($b['name']); ?></option><?php endforeach; ?>
            </select>
        </div>
        <div class="field"><label>Status</label>
            <select name="status"><option value="">All</option>
                <?php foreach ($statuses as $s): ?><option <?php echo $fStatus === $s ? 'selected' : ''; ?>><?php echo $s; ?></option><?php endforeach; ?>
            </select>
        </div>
        <button class="btn btn-primary" type="submit">Filter</button>
        <a class="btn" href="cases.php">Reset</a>
    </form>
    <div class="table-wrap">
        <table class="data">
            <thead>
            <tr><th>Case ID</th><th>Disease</th><th>Reference</th><th>Barangay</th><th>Date</th><th>Coordinates</th><th>Status</th><th>Actions</th></tr>
            </thead>
            <tbody>
            <?php foreach ($cases as $c): ?>
                <tr>
                    <td><?php echo h($c['case_code']); ?></td>
                    <td><span class="badge <?php echo 'badge-' . strtolower($c['disease_type']); ?>"><?php echo h($c['disease_type']); ?></span></td>
                    <td><?php echo h($c['patient_ref']); ?></td>
                    <td><?php echo h($c['barangay_name']); ?></td>
                    <td><?php echo h($c['date_reported']); ?></td>
                    <td><?php echo number_format((float) $c['lat'], 5); ?>, <?php echo number_format((float) $c['lng'], 5); ?></td>
                    <td><?php echo h($c['status']); ?></td>
                    <td>
                        <a class="btn btn-sm" href="cases.php?view=<?php echo $c['id']; ?>">View</a>
                        <a class="btn btn-sm" href="cases.php?edit=<?php echo $c['id']; ?>">Edit</a>
                    </td>
                </tr>
            <?php endforeach; ?>
            <?php if (!$cases): ?><tr><td colspan="8">No cases match the current filter.</td></tr><?php endif; ?>
            </tbody>
        </table>
    </div>
</div>

<?php if ($view): ?>
<div class="card" style="margin-top:1rem">
    <h2>Case details · <?php echo h($view['case_code']); ?></h2>
    <p><strong>Disease:</strong> <?php echo h($view['disease_type']); ?> · <strong>Status:</strong> <?php echo h($view['status']); ?></p>
    <p><strong>Reference:</strong> <?php echo h($view['patient_ref']); ?> · <strong>Barangay:</strong> <?php echo h($view['barangay_name']); ?></p>
    <p><strong>Location:</strong> <?php echo h($view['location_detail']); ?></p>
    <p><strong>Coordinates:</strong> <?php echo h($view['lat']); ?>, <?php echo h($view['lng']); ?></p>
    <p><strong>Date reported:</strong> <?php echo h($view['date_reported']); ?></p>
    <p><?php echo nl2br(h($view['notes'] ?? '')); ?></p>
    <div class="toolbar no-print">
        <a class="btn" href="cases.php?edit=<?php echo (int) $view['id']; ?>">Edit case</a>
        <form method="post" onsubmit="return confirm('Delete this case?');">
            <input type="hidden" name="csrf" value="<?php echo h(csrf_token()); ?>">
            <input type="hidden" name="action" value="delete">
            <input type="hidden" name="id" value="<?php echo (int) $view['id']; ?>">
            <button class="btn btn-danger" type="submit">Delete case</button>
        </form>
    </div>
</div>
<?php endif; ?>

<?php
$points = array_map(static fn($c) => [
    'lat' => (float) $c['lat'], 'lng' => (float) $c['lng'], 'code' => $c['case_code'],
    'disease' => $c['disease_type'], 'barangay' => $c['barangay_name'],
], $cases);
$inlineScript = 'const casePoints=' . json_encode($points) . ';
const map=L.map("caseMap").setView([' . MAP_CENTER_LAT . ',' . MAP_CENTER_LNG . '], 12);
L.tileLayer("https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",{attribution:"© OpenStreetMap"}).addTo(map);
const colors={Dengue:"#0b4f6c",Malaria:"#5b21b6",Leptospirosis:"#0f766e"};
casePoints.forEach(p=>{
  L.circleMarker([p.lat,p.lng],{radius:7,color:colors[p.disease]||"#0d7377",fillOpacity:.8}).addTo(map)
    .bindPopup("<strong>"+p.code+"</strong><br>"+p.disease+" · "+p.barangay);
});
const bSel=document.getElementById("barangay_id");
if(bSel){bSel.addEventListener("change",()=>{const o=bSel.selectedOptions[0]; if(!o||!o.dataset.lat)return; document.getElementById("lat").value=o.dataset.lat; document.getElementById("lng").value=o.dataset.lng;});}';
include __DIR__ . '/includes/footer.php';
