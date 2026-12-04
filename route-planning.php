<?php
declare(strict_types=1);
require_once __DIR__ . '/includes/config.php';
require_once __DIR__ . '/includes/floyd.php';
$user = require_login();
$pdo = fogmap_pdo();
$pageTitle = 'Smart Route Planning';
$active = 'routes';

$nodes = $pdo->query('SELECT * FROM network_nodes ORDER BY kind, name')->fetchAll();
$edges = $pdo->query('SELECT * FROM road_edges')->fetchAll();
$hotspots = $pdo->query('SELECT * FROM hotspots ORDER BY FIELD(risk_level,"High","Moderate","Low"), case_count DESC')->fetchAll();
$edgeDraw = $pdo->query('SELECT e.*, a.lat AS alat, a.lng AS alng, b.lat AS blat, b.lng AS blng, a.name AS aname, b.name AS bname FROM road_edges e JOIN network_nodes a ON a.id=e.from_node JOIN network_nodes b ON b.id=e.to_node')->fetchAll();

if (!$hotspots) {
    require_once __DIR__ . '/includes/kmeans.php';
    $rows = $pdo->query('SELECT c.*, b.name AS barangay FROM disease_cases c JOIN barangays b ON b.id=c.barangay_id')->fetchAll();
    $points = array_map(static fn($r) => [
        'id' => (int) $r['id'], 'lat' => (float) $r['lat'], 'lng' => (float) $r['lng'],
        'barangay' => $r['barangay'], 'disease' => $r['disease_type'],
    ], $rows);
    $km = kmeans_cluster($points, 3);
    persist_kmeans_run($pdo, $km, (int) $user['id']);
    $hotspots = $pdo->query('SELECT * FROM hotspots ORDER BY FIELD(risk_level,"High","Moderate","Low"), case_count DESC')->fetchAll();
}

function nearest_node(array $nodes, float $lat, float $lng): array
{
    $best = $nodes[0];
    $bestD = PHP_FLOAT_MAX;
    foreach ($nodes as $n) {
        $d = hypot($lat - (float) $n['lat'], $lng - (float) $n['lng']);
        if ($d < $bestD) {
            $bestD = $d;
            $best = $n;
        }
    }
    return $best;
}

if ($_SERVER['REQUEST_METHOD'] === 'POST' && csrf_ok($_POST['csrf'] ?? null)) {
    $startId = (int) ($_POST['start_node'] ?? 0);
    $priority = $_POST['priority'] ?? 'High';
    $selectedHs = array_map('intval', $_POST['hotspots'] ?? []);
    $fw = floyd_warshall($nodes, $edges);
    $startIdx = $fw['index'][(string) $startId] ?? 0;

    $visitIdx = [];
    $hsMeta = [];
    foreach ($hotspots as $h) {
        if ($selectedHs && !in_array((int) $h['id'], $selectedHs, true)) {
            continue;
        }
        if ($priority !== 'All' && $h['risk_level'] !== $priority && empty($selectedHs)) {
            continue;
        }
        $nn = nearest_node($nodes, (float) $h['lat'], (float) $h['lng']);
        $idx = $fw['index'][(string) $nn['id']] ?? null;
        if ($idx !== null) {
            $visitIdx[] = $idx;
            $hsMeta[$idx] = $h;
        }
    }
    if (!$visitIdx) {
        foreach ($hotspots as $h) {
            if ($h['risk_level'] === 'High') {
                $nn = nearest_node($nodes, (float) $h['lat'], (float) $h['lng']);
                $visitIdx[] = $fw['index'][(string) $nn['id']];
                $hsMeta[$fw['index'][(string) $nn['id']]] = $h;
            }
        }
    }

    $plan = plan_fogging_route($fw, $startIdx, $visitIdx, $priority);
    $polyline = [];
    $stops = [];
    foreach ($plan['full_path'] as $ni) {
        $node = $fw['nodes'][$ni];
        $polyline[] = [(float) $node['lat'], (float) $node['lng']];
    }
    foreach ($plan['visit_order'] as $seq => $ni) {
        $node = $fw['nodes'][$ni];
        $label = $seq === 0 ? $node['name'] : (($hsMeta[$ni]['barangay'] ?? $node['name']) . ' hotspot');
        $stops[] = [
            'seq' => $seq,
            'node_id' => (int) $node['id'],
            'name' => $node['name'],
            'label' => $label,
            'lat' => (float) $node['lat'],
            'lng' => (float) $node['lng'],
            'risk' => $hsMeta[$ni]['risk_level'] ?? ($seq === 0 ? 'Start' : ''),
        ];
    }
    $summary = $plan + ['polyline' => $polyline, 'stops' => $stops, 'start_name' => $fw['nodes'][$startIdx]['name']];
    $code = 'RTE-' . date('Ymd-His');
    $ins = $pdo->prepare('INSERT INTO routes (route_code, start_node_id, priority, total_distance_km, hotspots_covered, efficiency, algorithm, summary_json, created_by) VALUES (?,?,?,?,?,?,?,?,?)');
    $ins->execute([$code, $startId, $priority, $plan['total_distance_km'], $plan['hotspots_covered'], $plan['route_efficiency'], 'Floyd-Warshall', json_encode($summary), $user['id']]);
    $rid = (int) $pdo->lastInsertId();
    $insS = $pdo->prepare('INSERT INTO route_stops (route_id, seq, node_id, stop_label) VALUES (?,?,?,?)');
    foreach ($stops as $s) {
        $insS->execute([$rid, $s['seq'], $s['node_id'], $s['label']]);
    }
    header('Location: route-result.php?id=' . $rid);
    exit;
}

$startDefault = 0;
foreach ($nodes as $n) {
    if ($n['code'] === 'MHO') {
        $startDefault = (int) $n['id'];
        break;
    }
}

include __DIR__ . '/includes/header.php';
?>
<div class="grid grid-2">
    <div class="card">
        <h2>Smart fogging route planning</h2>
        <p class="muted">The road network of Carrascal is modeled as a weighted graph. Floyd-Warshall computes shortest paths between all nodes. Selected hotspots are then ordered from the start facility using those distances.</p>
        <form method="post">
            <input type="hidden" name="csrf" value="<?php echo h(csrf_token()); ?>">
            <div class="field">
                <label>Starting point</label>
                <select name="start_node" required>
                    <?php foreach ($nodes as $n): ?>
                        <option value="<?php echo $n['id']; ?>" <?php echo (int) $n['id'] === $startDefault ? 'selected' : ''; ?>><?php echo h($n['name']); ?></option>
                    <?php endforeach; ?>
                </select>
            </div>
            <div class="field">
                <label>Priority level</label>
                <select name="priority">
                    <option>High</option>
                    <option>Moderate</option>
                    <option>Low</option>
                    <option>All</option>
                </select>
            </div>
            <div class="field">
                <label>Hotspot areas to visit</label>
                <?php foreach ($hotspots as $h): ?>
                    <label class="tiny" style="display:block;margin:0.25rem 0">
                        <input type="checkbox" name="hotspots[]" value="<?php echo $h['id']; ?>" <?php echo $h['risk_level'] === 'High' ? 'checked' : ''; ?>>
                        <?php echo h($h['cluster_label']); ?> · <?php echo h($h['barangay']); ?>
                        <span class="badge badge-<?php echo strtolower($h['risk_level']); ?>"><?php echo h($h['risk_level']); ?></span>
                        (<?php echo (int) $h['case_count']; ?> cases)
                    </label>
                <?php endforeach; ?>
            </div>
            <button class="btn btn-primary" type="submit">Generate Optimal Route</button>
        </form>
    </div>
    <div class="card">
        <h2>Hotspots and road network</h2>
        <div id="routeMap" class="map-frame"></div>
        <div class="legend">
            <span><i class="dot" style="background:#0b3d5c"></i>Roads</span>
            <span><i class="dot dot-high"></i>High-risk hotspot</span>
            <span><i class="dot dot-mod"></i>Moderate</span>
            <span><i class="dot dot-low"></i>Low</span>
        </div>
    </div>
</div>
<?php
$payload = [
    'center' => [MAP_CENTER_LAT, MAP_CENTER_LNG],
    'roads' => array_map(static fn($e) => [[[(float) $e['alat'], (float) $e['alng']], [(float) $e['blat'], (float) $e['blng']]], $e['road_name']], $edgeDraw),
    'hotspots' => array_map(static fn($h) => [
        'lat' => (float) $h['lat'], 'lng' => (float) $h['lng'], 'risk' => $h['risk_level'],
        'barangay' => $h['barangay'], 'cases' => (int) $h['case_count'],
    ], $hotspots),
    'nodes' => array_map(static fn($n) => ['lat' => (float) $n['lat'], 'lng' => (float) $n['lng'], 'name' => $n['name'], 'kind' => $n['kind']], $nodes),
];
$inlineScript = 'const R=' . json_encode($payload) . ';
const map=L.map("routeMap").setView(R.center,12);
L.tileLayer("https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",{attribution:"© OpenStreetMap"}).addTo(map);
(R.roads||[]).forEach(r=>L.polyline(r[0],{color:"#0b3d5c",weight:3,opacity:.55}).addTo(map));
const rc={High:"#c24141",Moderate:"#d97706",Low:"#2e7d4f"};
(R.hotspots||[]).forEach(h=>L.circle([h.lat,h.lng],{radius:420,color:rc[h.risk],fillOpacity:.3}).addTo(map).bindPopup(h.barangay+" · "+h.risk+" · "+h.cases+" cases"));
(R.nodes||[]).forEach(n=>{ if(n.kind==="facility") L.marker([n.lat,n.lng]).addTo(map).bindPopup(n.name); });';
include __DIR__ . '/includes/footer.php';
