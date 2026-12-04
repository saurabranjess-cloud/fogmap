<?php
declare(strict_types=1);
require_once __DIR__ . '/includes/config.php';
require_once __DIR__ . '/includes/kmeans.php';
$user = require_login();
$pdo = fogmap_pdo();
$pageTitle = 'K-Means Hotspot Analysis';
$active = 'analysis';

$k = max(2, min(6, (int) ($_POST['k'] ?? $_GET['k'] ?? 3)));
$disease = $_POST['disease'] ?? $_GET['disease'] ?? '';
$result = null;

$sql = 'SELECT c.*, b.name AS barangay FROM disease_cases c JOIN barangays b ON b.id=c.barangay_id';
$params = [];
if ($disease !== '') {
    $sql .= ' WHERE c.disease_type = ?';
    $params[] = $disease;
}
$st = $pdo->prepare($sql);
$st->execute($params);
$rows = $st->fetchAll();
$points = array_map(static fn($r) => [
    'id' => (int) $r['id'],
    'lat' => (float) $r['lat'],
    'lng' => (float) $r['lng'],
    'barangay' => $r['barangay'],
    'disease' => $r['disease_type'],
    'code' => $r['case_code'],
], $rows);

if ($_SERVER['REQUEST_METHOD'] === 'POST' && csrf_ok($_POST['csrf'] ?? null) && ($_POST['action'] ?? '') === 'run') {
    $result = kmeans_cluster($points, $k);
    persist_kmeans_run($pdo, $result, (int) $user['id'], ['disease' => $disease, 'k' => $k]);
    flash_set('success', 'K-Means analysis completed. Hotspots were written to the map layer.');
    $_SESSION['last_kmeans'] = $result;
    header('Location: hotspot-analysis.php?ran=1&k=' . $k . ($disease !== '' ? '&disease=' . urlencode($disease) : ''));
    exit;
}

if (!empty($_GET['ran']) && !empty($_SESSION['last_kmeans'])) {
    $result = $_SESSION['last_kmeans'];
} else {
    $last = $pdo->query('SELECT result_json FROM analysis_runs ORDER BY id DESC LIMIT 1')->fetch();
    if ($last) {
        $result = json_decode($last['result_json'], true);
    }
}

include __DIR__ . '/includes/header.php';
?>
<div class="grid grid-2">
    <div class="card">
        <h2>K-Means Clustering Analysis</h2>
        <p>K-Means is used to group geo-tagged disease cases by location and identify areas with consistently high case counts. Those groups become fogging hotspots for the Municipal Health Office and Rural Health Unit of Carrascal.</p>
        <ul class="muted">
            <li>Dataset: <?php echo count($points); ?> geo-tagged cases<?php echo $disease ? ' (' . h($disease) . ')' : ''; ?></li>
            <li>Features: latitude, longitude</li>
            <li>Default clusters (k): 3 — typically mapped to Low, Moderate, and High risk after density ranking</li>
        </ul>
        <form method="post" class="toolbar">
            <input type="hidden" name="csrf" value="<?php echo h(csrf_token()); ?>">
            <input type="hidden" name="action" value="run">
            <div class="field">
                <label>Number of clusters (k)</label>
                <input type="number" name="k" min="2" max="6" value="<?php echo $k; ?>">
            </div>
            <div class="field">
                <label>Disease filter</label>
                <select name="disease">
                    <option value="">All diseases</option>
                    <?php foreach (['Dengue', 'Malaria', 'Leptospirosis'] as $d): ?>
                        <option <?php echo $disease === $d ? 'selected' : ''; ?>><?php echo $d; ?></option>
                    <?php endforeach; ?>
                </select>
            </div>
            <button class="btn btn-primary" type="submit">Run K-Means Analysis</button>
        </form>
    </div>
    <div class="card">
        <h2>Cluster visualization</h2>
        <p class="tiny">Each dot is a disease case. Color follows the assigned K-Means cluster / risk class.</p>
        <div class="cluster-chart" id="clusterDots"></div>
        <div class="legend">
            <span><i class="dot dot-high"></i>High</span>
            <span><i class="dot dot-mod"></i>Moderate</span>
            <span><i class="dot dot-low"></i>Low</span>
        </div>
    </div>
</div>

<?php if ($result && !empty($result['clusters'])): ?>
<div class="card" style="margin-top:1rem">
    <h2>Analysis output</h2>
    <p class="muted"><?php echo h($result['description'] ?? ''); ?> Iterations: <?php echo (int) ($result['iterations'] ?? 0); ?> · k = <?php echo (int) $result['k']; ?></p>
    <div class="grid grid-3">
        <?php foreach ($result['clusters'] as $cluster): ?>
            <div class="card" style="box-shadow:none">
                <h3><?php echo h($cluster['label']); ?> · <span class="badge badge-<?php echo strtolower($cluster['risk']); ?>"><?php echo h($cluster['risk']); ?> Risk</span></h3>
                <p><strong><?php echo (int) $cluster['case_count']; ?></strong> affected cases</p>
                <p><strong><?php echo h($cluster['primary_barangay']); ?></strong> · <?php echo h($cluster['primary_disease']); ?></p>
                <p class="tiny">Centroid: <?php echo number_format((float) $cluster['centroid']['lat'], 5); ?>, <?php echo number_format((float) $cluster['centroid']['lng'], 5); ?></p>
                <p class="tiny">Barangays: <?php echo h(implode(', ', array_keys($cluster['barangays']))); ?></p>
                <p class="result-note">→ <?php echo h($cluster['recommended_action']); ?></p>
            </div>
        <?php endforeach; ?>
    </div>
    <p style="margin-top:1rem"><a class="btn btn-teal" href="map.php">Display hotspots on map</a> <a class="btn" href="route-planning.php">Select priority hotspots for routing</a></p>
</div>
<?php else: ?>
<div class="alert" style="margin-top:1rem">No saved analysis yet. Run K-Means to classify Carrascal disease locations into hotspot clusters.</div>
<?php endif; ?>

<?php
$inlineScript = 'const km=' . json_encode($result) . ';
(function(){
  const box=document.getElementById("clusterDots");
  if(!box || !km || !km.clusters) return;
  const all=[];
  km.clusters.forEach(c=>c.members.forEach(m=>all.push({lat:m.lat,lng:m.lng,risk:c.risk})));
  if(!all.length) return;
  const lats=all.map(p=>p.lat), lngs=all.map(p=>p.lng);
  const minLa=Math.min(...lats), maxLa=Math.max(...lats), minLn=Math.min(...lngs), maxLn=Math.max(...lngs);
  const colors={High:"#c24141",Moderate:"#d97706",Low:"#2e7d4f"};
  all.forEach(p=>{
    const x=((p.lng-minLn)/Math.max(0.00001,maxLn-minLn))*100;
    const y=100-((p.lat-minLa)/Math.max(0.00001,maxLa-minLa))*100;
    const d=document.createElement("div");
    d.className="cluster-dot";
    d.style.left=x+"%"; d.style.top=y+"%"; d.style.background=colors[p.risk]||"#0d7377";
    box.appendChild(d);
  });
})();';
include __DIR__ . '/includes/footer.php';
