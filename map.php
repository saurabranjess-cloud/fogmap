<?php
declare(strict_types=1);
require_once __DIR__ . '/includes/config.php';
require_login();
$pdo = fogmap_pdo();
$pageTitle = 'Interactive Disease Hotspot Map';
$active = 'map';

$barangays = $pdo->query('SELECT * FROM barangays ORDER BY name')->fetchAll();
$cases = $pdo->query('SELECT c.*, b.name AS barangay_name FROM disease_cases c JOIN barangays b ON b.id=c.barangay_id')->fetchAll();
$hotspots = $pdo->query('SELECT * FROM hotspots ORDER BY case_count DESC')->fetchAll();
$nodes = $pdo->query('SELECT * FROM network_nodes')->fetchAll();
$edges = $pdo->query('SELECT e.*, a.lat AS alat, a.lng AS alng, b.lat AS blat, b.lng AS blng FROM road_edges e JOIN network_nodes a ON a.id=e.from_node JOIN network_nodes b ON b.id=e.to_node')->fetchAll();
$routes = $pdo->query('SELECT * FROM routes ORDER BY id DESC LIMIT 1')->fetch();

include __DIR__ . '/includes/header.php';
?>
<div class="card">
    <form id="mapFilters" class="toolbar">
        <div class="field"><label>Disease</label>
            <select id="fDisease"><option value="">All diseases</option><option>Dengue</option><option>Malaria</option><option>Leptospirosis</option></select>
        </div>
        <div class="field"><label>From</label><input type="date" id="fFrom"></div>
        <div class="field"><label>To</label><input type="date" id="fTo"></div>
        <div class="field"><label>Barangay</label>
            <select id="fBarangay"><option value="">All barangays</option>
                <?php foreach ($barangays as $b): ?><option><?php echo h($b['name']); ?></option><?php endforeach; ?>
            </select>
        </div>
        <div class="field"><label>Hotspot level</label>
            <select id="fRisk"><option value="">All levels</option><option>Low</option><option>Moderate</option><option>High</option></select>
        </div>
        <label class="tiny"><input type="checkbox" id="showCases" checked> Show cases</label>
        <label class="tiny"><input type="checkbox" id="showRoutes" checked> Show routes</label>
        <button class="btn" type="button" id="resetMap">Reset Map</button>
        <a class="btn btn-teal" href="hotspot-analysis.php">Run K-Means</a>
    </form>
    <div id="hotspotMap" class="map-frame map-tall"></div>
    <div class="legend">
        <span><i class="dot dot-low"></i>Low risk</span>
        <span><i class="dot dot-mod"></i>Moderate risk</span>
        <span><i class="dot dot-high"></i>High risk</span>
        <span class="tiny">Click a cluster circle for barangay, case count, disease, classification, coordinates, and recommended action.</span>
    </div>
</div>
<?php
$payload = [
    'center' => [MAP_CENTER_LAT, MAP_CENTER_LNG],
    'barangays' => array_map(static fn($b) => [
        'name' => $b['name'], 'lat' => (float) $b['lat'], 'lng' => (float) $b['lng'],
        'boundary' => json_decode($b['boundary_json'] ?: '[]', true),
    ], $barangays),
    'cases' => array_map(static fn($c) => [
        'lat' => (float) $c['lat'], 'lng' => (float) $c['lng'], 'disease' => $c['disease_type'],
        'barangay' => $c['barangay_name'], 'date' => $c['date_reported'], 'code' => $c['case_code'], 'status' => $c['status'],
    ], $cases),
    'hotspots' => array_map(static fn($h) => [
        'label' => $h['cluster_label'], 'barangay' => $h['barangay'], 'disease' => $h['disease'],
        'cases' => (int) $h['case_count'], 'risk' => $h['risk_level'],
        'lat' => (float) $h['lat'], 'lng' => (float) $h['lng'], 'action' => $h['recommended_action'],
    ], $hotspots),
    'roads' => array_map(static fn($e) => [
        [[(float) $e['alat'], (float) $e['alng']], [(float) $e['blat'], (float) $e['blng']]],
        $e['road_name'],
    ], $edges),
    'route' => $routes ? json_decode($routes['summary_json'] ?: 'null', true) : null,
];
$inlineScript = 'window.FOGMAP_DATA=' . json_encode($payload) . ';';
$pageScripts = ['assets/js/map.js'];
include __DIR__ . '/includes/footer.php';
