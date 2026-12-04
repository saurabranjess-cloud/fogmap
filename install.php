<?php
declare(strict_types=1);

session_start();

define('FOGMAP_BASE', '/FOGMAP');
define('DB_HOST', '127.0.0.1');
define('DB_USER', 'root');
define('DB_PASS', '');
define('DB_NAME', 'fogmap');

$message = '';
$error = '';
$done = false;

function seed_password(): string
{
    return password_hash('admin123', PASSWORD_DEFAULT);
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    try {
        $pdo = new PDO('mysql:host=' . DB_HOST . ';charset=utf8mb4', DB_USER, DB_PASS, [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        ]);
        $pdo->exec('CREATE DATABASE IF NOT EXISTS `' . DB_NAME . '` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci');
        $pdo->exec('USE `' . DB_NAME . '`');

        $pdo->exec('SET FOREIGN_KEY_CHECKS = 0');
        foreach (['route_stops', 'routes', 'hotspots', 'analysis_runs', 'disease_cases', 'road_edges', 'network_nodes', 'barangay_risk_status', 'barangays', 'users'] as $t) {
            $pdo->exec("DROP TABLE IF EXISTS `$t`");
        }
        $pdo->exec('SET FOREIGN_KEY_CHECKS = 1');

        $pdo->exec("CREATE TABLE users (
            id INT AUTO_INCREMENT PRIMARY KEY,
            full_name VARCHAR(120) NOT NULL,
            username VARCHAR(80) NOT NULL UNIQUE,
            email VARCHAR(160) NOT NULL UNIQUE,
            password_hash VARCHAR(255) NOT NULL,
            role ENUM('Administrator','MHO','RHU') NOT NULL,
            office VARCHAR(160) DEFAULT 'Municipal Health Office',
            is_active TINYINT(1) NOT NULL DEFAULT 1,
            last_login DATETIME NULL,
            created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
        ) ENGINE=InnoDB");

        $pdo->exec("CREATE TABLE barangays (
            id INT AUTO_INCREMENT PRIMARY KEY,
            name VARCHAR(80) NOT NULL UNIQUE,
            lat DECIMAL(10,7) NOT NULL,
            lng DECIMAL(10,7) NOT NULL,
            population INT DEFAULT 0,
            boundary_json TEXT NULL
        ) ENGINE=InnoDB");

        $pdo->exec("CREATE TABLE barangay_risk_status (
            barangay_id INT NOT NULL PRIMARY KEY,
            status ENUM('Safe','Risky') NOT NULL,
            notes VARCHAR(500) NOT NULL DEFAULT '',
            updated_by INT NULL,
            updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
            KEY idx_barangay_risk_status_updated_by (updated_by),
            FOREIGN KEY (barangay_id) REFERENCES barangays(id) ON DELETE CASCADE,
            FOREIGN KEY (updated_by) REFERENCES users(id) ON DELETE SET NULL
        ) ENGINE=InnoDB");

        $pdo->exec("CREATE TABLE disease_cases (
            id INT AUTO_INCREMENT PRIMARY KEY,
            case_code VARCHAR(32) NOT NULL UNIQUE,
            disease_type ENUM('Dengue','Malaria','Leptospirosis') NOT NULL,
            patient_ref VARCHAR(120) NOT NULL,
            barangay_id INT NOT NULL,
            location_detail VARCHAR(180) DEFAULT '',
            date_reported DATE NOT NULL,
            lat DECIMAL(10,7) NOT NULL,
            lng DECIMAL(10,7) NOT NULL,
            status ENUM('Active','Under Treatment','Recovered','Referred') NOT NULL DEFAULT 'Active',
            notes TEXT NULL,
            created_by INT NULL,
            created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
            FOREIGN KEY (barangay_id) REFERENCES barangays(id)
        ) ENGINE=InnoDB");

        $pdo->exec("CREATE TABLE network_nodes (
            id INT AUTO_INCREMENT PRIMARY KEY,
            code VARCHAR(40) NOT NULL UNIQUE,
            name VARCHAR(160) NOT NULL,
            kind ENUM('facility','barangay','junction') NOT NULL DEFAULT 'barangay',
            lat DECIMAL(10,7) NOT NULL,
            lng DECIMAL(10,7) NOT NULL
        ) ENGINE=InnoDB");

        $pdo->exec("CREATE TABLE road_edges (
            id INT AUTO_INCREMENT PRIMARY KEY,
            from_node INT NOT NULL,
            to_node INT NOT NULL,
            road_name VARCHAR(160) DEFAULT '',
            distance_km DECIMAL(8,3) NOT NULL,
            FOREIGN KEY (from_node) REFERENCES network_nodes(id),
            FOREIGN KEY (to_node) REFERENCES network_nodes(id)
        ) ENGINE=InnoDB");

        $pdo->exec("CREATE TABLE analysis_runs (
            id INT AUTO_INCREMENT PRIMARY KEY,
            algorithm VARCHAR(40) NOT NULL,
            k_clusters INT NOT NULL,
            iterations INT NOT NULL,
            filters_json TEXT,
            result_json LONGTEXT,
            created_by INT NULL,
            created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
        ) ENGINE=InnoDB");

        $pdo->exec("CREATE TABLE hotspots (
            id INT AUTO_INCREMENT PRIMARY KEY,
            cluster_label VARCHAR(40) NOT NULL,
            barangay VARCHAR(80) NOT NULL,
            disease VARCHAR(40) NOT NULL,
            case_count INT NOT NULL,
            risk_level ENUM('Low','Moderate','High') NOT NULL,
            lat DECIMAL(10,7) NOT NULL,
            lng DECIMAL(10,7) NOT NULL,
            recommended_action VARCHAR(255) DEFAULT '',
            analysis_run_id INT NULL
        ) ENGINE=InnoDB");

        $pdo->exec("CREATE TABLE routes (
            id INT AUTO_INCREMENT PRIMARY KEY,
            route_code VARCHAR(40) NOT NULL UNIQUE,
            start_node_id INT NOT NULL,
            priority VARCHAR(20) NOT NULL,
            total_distance_km DECIMAL(8,2) NOT NULL,
            hotspots_covered INT NOT NULL,
            efficiency DECIMAL(5,1) NOT NULL,
            algorithm VARCHAR(40) NOT NULL DEFAULT 'Floyd-Warshall',
            summary_json LONGTEXT,
            created_by INT NULL,
            created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
        ) ENGINE=InnoDB");

        $pdo->exec("CREATE TABLE route_stops (
            id INT AUTO_INCREMENT PRIMARY KEY,
            route_id INT NOT NULL,
            seq INT NOT NULL,
            node_id INT NOT NULL,
            stop_label VARCHAR(160) NOT NULL,
            FOREIGN KEY (route_id) REFERENCES routes(id) ON DELETE CASCADE
        ) ENGINE=InnoDB");

        $hash = seed_password();
        $insUser = $pdo->prepare('INSERT INTO users (full_name, username, email, password_hash, role, office) VALUES (?,?,?,?,?,?)');
        $insUser->execute(['Dr. Elena C. Ramirez', 'admin', 'admin@mho.carrascal.gov.ph', $hash, 'Administrator', 'Municipal Health Office']);
        $insUser->execute(['Nurse Marco D. Villanueva', 'mho', 'mho@carrascal.gov.ph', $hash, 'MHO', 'Municipal Health Office']);
        $insUser->execute(['Midwife Ana L. Sison', 'rhu', 'rhu@carrascal.gov.ph', $hash, 'RHU', 'Rural Health Unit']);

        $barangays = [
            ['Adlay', 9.4082, 125.9186, 4200, [[9.418,125.908],[9.418,125.930],[9.398,125.930],[9.398,125.908]]],
            ['Babuyan', 9.3920, 125.9380, 2100, [[9.400,125.928],[9.400,125.948],[9.384,125.948],[9.384,125.928]]],
            ['Bacolod', 9.3610, 125.9620, 2800, [[9.370,125.952],[9.370,125.972],[9.352,125.972],[9.352,125.952]]],
            ['Baybay', 9.3450, 125.9340, 1900, [[9.354,125.924],[9.354,125.944],[9.336,125.944],[9.336,125.924]]],
            ['Bon-ot', 9.3850, 125.9050, 1600, [[9.394,125.895],[9.394,125.915],[9.376,125.915],[9.376,125.895]]],
            ['Caglayag', 9.3280, 125.9580, 1750, [[9.337,125.948],[9.337,125.968],[9.319,125.968],[9.319,125.948]]],
            ['Dahican', 9.3520, 125.9880, 2300, [[9.361,125.978],[9.361,125.998],[9.343,125.998],[9.343,125.978]]],
            ['Doyos', 9.3755, 125.9720, 2050, [[9.384,125.962],[9.384,125.982],[9.366,125.982],[9.366,125.962]]],
            ['Embarcadero', 9.3708, 125.9492, 3100, [[9.378,125.940],[9.378,125.958],[9.363,125.958],[9.363,125.940]]],
            ['Gamuton', 9.3370, 125.9720, 1450, [[9.346,125.962],[9.346,125.982],[9.328,125.982],[9.328,125.962]]],
            ['Panikian', 9.4120, 125.9520, 3600, [[9.422,125.942],[9.422,125.962],[9.402,125.962],[9.402,125.942]]],
            ['Pantukan', 9.4200, 125.9700, 1900, [[9.429,125.960],[9.429,125.980],[9.411,125.980],[9.411,125.960]]],
            ['Saca', 9.3580, 125.9180, 1800, [[9.367,125.908],[9.367,125.928],[9.349,125.928],[9.349,125.908]]],
            ['Tag-Anito', 9.4300, 125.9350, 4800, [[9.442,125.922],[9.442,125.948],[9.418,125.948],[9.418,125.922]]],
        ];

        $insB = $pdo->prepare('INSERT INTO barangays (name, lat, lng, population, boundary_json) VALUES (?,?,?,?,?)');
        $bIds = [];
        foreach ($barangays as $b) {
            $insB->execute([$b[0], $b[1], $b[2], $b[3], json_encode($b[4])]);
            $bIds[$b[0]] = (int) $pdo->lastInsertId();
        }

        $insN = $pdo->prepare('INSERT INTO network_nodes (code, name, kind, lat, lng) VALUES (?,?,?,?,?)');
        $insN->execute(['MHO', 'Municipal Health Office', 'facility', 9.3712, 125.9486]);
        $nodeIds = ['MHO' => (int) $pdo->lastInsertId()];
        foreach ($barangays as $b) {
            $code = strtoupper(str_replace([' ', '-'], '', $b[0]));
            $insN->execute([$code, $b[0] . ' Barangay Hall / Access Point', 'barangay', $b[1], $b[2]]);
            $nodeIds[$code] = (int) $pdo->lastInsertId();
        }

        $roadLinks = [
            ['MHO', 'EMBARCADERO', 'National Highway / Poblacion', 0.45],
            ['MHO', 'DOYOS', 'Carrascal Poblacion Road', 2.40],
            ['MHO', 'BACOLOD', 'Coastal Road', 1.85],
            ['MHO', 'BAYBAY', 'Baybay Access Road', 3.10],
            ['MHO', 'SACA', 'Poblacion Access Road', 3.10],
            ['EMBARCADERO', 'BAYBAY', 'Coastal Road North', 3.20],
            ['DOYOS', 'DAHICAN', 'Dahican Access Road', 2.70],
            ['DOYOS', 'GAMUTON', 'North Coastal Connector', 2.55],
            ['BACOLOD', 'GAMUTON', 'South Coastal Road', 2.90],
            ['BACOLOD', 'CAGLAYAG', 'Caglayag Road', 4.10],
            ['GAMUTON', 'CAGLAYAG', 'Southern Loop Road', 2.20],
            ['GAMUTON', 'DAHICAN', 'Shoreline Access', 2.40],
            ['BAYBAY', 'BONOT', 'Western Interior Road', 2.05],
            ['SACA', 'BONOT', 'Saca–Bon-ot Road', 3.40],
            ['BONOT', 'ADLAY', 'Mining Access / Adlay Road', 3.15],
            ['ADLAY', 'BABUYAN', 'Adlay–Babuyan Road', 2.55],
            ['ADLAY', 'TAGANITO', 'Tag-anito Road', 3.05],
            ['BABUYAN', 'PANIKIAN', 'Panikian Connector', 2.70],
            ['BABUYAN', 'EMBARCADERO', 'Babuyan–Poblacion Road', 3.40],
            ['PANIKIAN', 'TAGANITO', 'Northern Mining Road', 2.85],
            ['PANIKIAN', 'PANTUKAN', 'Panikian–Pantukan Road', 2.95],
            ['PANTUKAN', 'TAGANITO', 'North Ridge Road', 4.20],
            ['DAHICAN', 'CAGLAYAG', 'Southeast Coastal Road', 3.50],
        ];

        $insE = $pdo->prepare('INSERT INTO road_edges (from_node, to_node, road_name, distance_km) VALUES (?,?,?,?)');
        foreach ($roadLinks as $r) {
            if (!isset($nodeIds[$r[0]], $nodeIds[$r[1]])) {
                continue;
            }
            $insE->execute([$nodeIds[$r[0]], $nodeIds[$r[1]], $r[2], $r[3]]);
        }

        $diseases = ['Dengue', 'Malaria', 'Leptospirosis'];
        $statuses = ['Active', 'Under Treatment', 'Recovered', 'Referred'];
        $weights = [
            'Adlay' => ['Dengue' => 18, 'Malaria' => 4, 'Leptospirosis' => 3],
            'Tag-Anito' => ['Dengue' => 16, 'Malaria' => 5, 'Leptospirosis' => 2],
            'Panikian' => ['Dengue' => 12, 'Malaria' => 3, 'Leptospirosis' => 4],
            'Pantukan' => ['Dengue' => 8, 'Malaria' => 2, 'Leptospirosis' => 3],
            'Embarcadero' => ['Dengue' => 6, 'Malaria' => 1, 'Leptospirosis' => 2],
            'Baybay' => ['Dengue' => 5, 'Malaria' => 2, 'Leptospirosis' => 2],
            'Dahican' => ['Dengue' => 4, 'Malaria' => 2, 'Leptospirosis' => 5],
            'Bacolod' => ['Dengue' => 5, 'Malaria' => 1, 'Leptospirosis' => 2],
            'Babuyan' => ['Dengue' => 4, 'Malaria' => 3, 'Leptospirosis' => 1],
            'Bon-ot' => ['Dengue' => 3, 'Malaria' => 4, 'Leptospirosis' => 1],
            'Doyos' => ['Dengue' => 3, 'Malaria' => 1, 'Leptospirosis' => 2],
            'Gamuton' => ['Dengue' => 2, 'Malaria' => 1, 'Leptospirosis' => 3],
            'Saca' => ['Dengue' => 2, 'Malaria' => 1, 'Leptospirosis' => 2],
            'Caglayag' => ['Dengue' => 2, 'Malaria' => 1, 'Leptospirosis' => 3],
        ];

        $insC = $pdo->prepare('INSERT INTO disease_cases (case_code, disease_type, patient_ref, barangay_id, location_detail, date_reported, lat, lng, status, notes, created_by) VALUES (?,?,?,?,?,?,?,?,?,?,1)');
        $seq = 1;
        $start = strtotime('2026-01-08');
        $end = strtotime('2026-10-01');
        foreach ($weights as $bName => $dCounts) {
            $baseLat = 0;
            $baseLng = 0;
            foreach ($barangays as $b) {
                if ($b[0] === $bName) {
                    $baseLat = $b[1];
                    $baseLng = $b[2];
                    break;
                }
            }
            foreach ($dCounts as $disease => $count) {
                for ($i = 0; $i < $count; $i++) {
                    $lat = $baseLat + (mt_rand(-45, 45) / 10000);
                    $lng = $baseLng + (mt_rand(-45, 45) / 10000);
                    $day = $start + mt_rand(0, $end - $start);
                    $code = 'FM-' . date('Y', $day) . '-' . str_pad((string) $seq, 4, '0', STR_PAD_LEFT);
                    $ref = 'CRR-' . str_pad((string) (1000 + $seq), 5, '0', STR_PAD_LEFT);
                    $status = $statuses[array_rand($statuses)];
                    $loc = $bName . ' sitio ' . chr(65 + ($i % 6));
                    $notes = $disease . ' case recorded during RHU surveillance in ' . $bName . '.';
                    $insC->execute([$code, $disease, $ref, $bIds[$bName], $loc, date('Y-m-d', $day), $lat, $lng, $status, $notes]);
                    $seq++;
                }
            }
        }

        $done = true;
        $message = 'FogMap database installed with Carrascal barangays, road network, and sample surveillance cases.';
    } catch (Throwable $e) {
        $error = $e->getMessage();
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Install FogMap</title>
    <link rel="icon" type="image/png" href="assets/img/fogmaplang.png">
    <link rel="stylesheet" href="assets/css/style.css?v=20261123-logo-size">
</head>
<body class="auth-body">
<div class="auth-shell">
    <div class="login-card">
        <div class="login-brand">
            <img src="assets/img/fogmaplang.png" alt="FogMap">
            <div>
                <h1>FogMap Setup</h1>
                <p>Municipal Health Office · Carrascal, Surigao del Sur</p>
            </div>
        </div>
        <?php if ($error): ?><div class="alert alert-danger"><?php echo htmlspecialchars($error); ?></div><?php endif; ?>
        <?php if ($done): ?>
            <div class="alert alert-success"><?php echo htmlspecialchars($message); ?></div>
            <p class="muted">Demo accounts (password <strong>admin123</strong>): admin, mho, rhu</p>
            <a class="btn btn-primary btn-block" href="index.php">Open Login</a>
        <?php else: ?>
            <p>This will create the <strong>fogmap</strong> MySQL database (XAMPP default: root, empty password) and load demo data for Carrascal.</p>
            <form method="post">
                <button class="btn btn-primary btn-block" type="submit">Install FogMap Database</button>
            </form>
        <?php endif; ?>
    </div>
</div>
</body>
</html>
