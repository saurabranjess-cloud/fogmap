<?php
declare(strict_types=1);
require_once __DIR__ . '/includes/config.php';
require_login();
$pdo = fogmap_pdo();
$pageTitle = 'Optimized Fogging Route';
$active = 'routes';

$id = (int) ($_GET['id'] ?? 0);
$stmt = $pdo->prepare('SELECT * FROM routes WHERE id = ?');
$stmt->execute([$id]);
$route = $stmt->fetch();
if (!$route) {
    $route = $pdo->query('SELECT * FROM routes ORDER BY id DESC LIMIT 1')->fetch();
}
if (!$route) {
    flash_set('error', 'Generate a route first.');
    header('Location: route-planning.php');
    exit;
}
$summary = json_decode($route['summary_json'] ?: '{}', true) ?: [];
$stops = $summary['stops'] ?? [];

if (isset($_GET['export']) && $_GET['export'] === 'csv') {
    header('Content-Type: text/csv');
    header('Content-Disposition: attachment; filename="' . $route['route_code'] . '.csv"');
    $out = fopen('php://output', 'w');
    fputcsv($out, ['FogMap Optimized Fogging Route']);
    fputcsv($out, ['Route', $route['route_code']]);
    fputcsv($out, ['Algorithm', $route['algorithm']]);
    fputcsv($out, ['Total km', $route['total_distance_km']]);
    fputcsv($out, ['Hotspots', $route['hotspots_covered']]);
    fputcsv($out, ['Sequence', 'Stop']);
    foreach ($stops as $s) {
        fputcsv($out, [$s['seq'], $s['label']]);
    }
    fclose($out);
    exit;
}

include __DIR__ . '/includes/header.php';
?>
<div class="grid grid-2">
    <div class="card">
        <h2>Optimized Fogging Route</h2>
        <p class="tiny">Route <?php echo h($route['route_code']); ?> · Generated <?php echo h($route['created_at']); ?></p>
        <div class="flow">
            <?php foreach ($stops as $i => $s): ?>
                <div class="flow-step">
                    <strong><?php echo $i === 0 ? '1 · Start' : $i + 1 . ' · Hotspot'; ?></strong>
                    <span><?php echo h($s['label']); ?>
                    <?php if (!empty($s['risk']) && $s['risk'] !== 'Start'): ?>
                        <span class="badge badge-<?php echo strtolower($s['risk']); ?>"><?php echo h($s['risk']); ?></span>
                    <?php endif; ?>
                </div>
                <?php if ($i < count($stops) - 1): ?><div class="flow-arrow">↓</div><?php endif; ?>
            <?php endforeach; ?>
        </div>
        <div class="grid grid-2" style="margin-top:1rem">
            <div><span class="tiny">Total Distance</span><div class="n" style="font-size:1.4rem"><?php echo h($route['total_distance_km']); ?> km</div></div>
            <div><span class="tiny">Number of Hotspots</span><div class="n" style="font-size:1.4rem"><?php echo (int) $route['hotspots_covered']; ?></div></div>
            <div><span class="tiny">Priority Areas</span><div><?php echo h($route['priority']); ?></div></div>
            <div><span class="tiny">Route Efficiency</span><div><?php echo h($route['efficiency']); ?>%</div></div>
            <div><span class="tiny">Generated Date</span><div><?php echo h($route['created_at']); ?></div></div>
            <div><span class="tiny">Algorithm Used</span><div>Floyd-Warshall</div></div>
        </div>
        <div class="toolbar no-print" style="margin-top:1rem">
            <button class="btn btn-primary" type="button" onclick="window.print()">Print Route</button>
            <a class="btn" href="route-result.php?id=<?php echo (int) $route['id']; ?>&export=csv">Export Report</a>
            <a class="btn btn-teal" href="route-planning.php">Generate New Route</a>
            <span class="tiny">This route is saved in FogMap (<?php echo h($route['route_code']); ?>).</span>
        </div>
    </div>
    <div class="card">
        <h2>Route on map</h2>
        <div id="resultMap" class="map-frame map-tall"></div>
    </div>
</div>
<?php
$inlineScript = 'const S=' . json_encode($summary) . ';
const map=L.map("resultMap").setView([' . MAP_CENTER_LAT . ',' . MAP_CENTER_LNG . '], 12);
L.tileLayer("https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",{attribution:"© OpenStreetMap"}).addTo(map);
if(S.polyline){ L.polyline(S.polyline,{color:"#0b3d5c",weight:5}).addTo(map); }
(S.stops||[]).forEach((s,i)=>{
  L.circleMarker([s.lat,s.lng],{radius:i===0?9:8,color:i===0?"#0d7377":"#c24141",fillOpacity:1})
    .addTo(map).bindPopup((i===0?"Start: ":"Stop "+i+": ")+s.label);
});';
include __DIR__ . '/includes/footer.php';
