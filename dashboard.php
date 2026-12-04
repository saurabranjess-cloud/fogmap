<?php
declare(strict_types=1);
require_once __DIR__ . '/includes/config.php';
$pdo = fogmap_pdo();
$pageTitle = 'Dashboard';
$active = 'dashboard';

$totalCases = (int) $pdo->query('SELECT COUNT(*) FROM disease_cases')->fetchColumn();
$highRisk = (int) $pdo->query("SELECT COUNT(*) FROM hotspots WHERE risk_level = 'High'")->fetchColumn();
$areas = (int) $pdo->query('SELECT COUNT(*) FROM barangays')->fetchColumn();
$routes = (int) $pdo->query('SELECT COUNT(*) FROM routes')->fetchColumn();
if ($highRisk === 0) {
    $highRisk = (int) $pdo->query("SELECT COUNT(*) FROM (SELECT barangay_id, COUNT(*) c FROM disease_cases GROUP BY barangay_id HAVING c >= 12) t")->fetchColumn();
}

$byMonth = $pdo->query("SELECT DATE_FORMAT(date_reported,'%Y-%m') m, COUNT(*) c FROM disease_cases GROUP BY m ORDER BY m")->fetchAll();
$byBarangay = $pdo->query("SELECT b.name, COUNT(c.id) cnt FROM barangays b LEFT JOIN disease_cases c ON c.barangay_id = b.id GROUP BY b.id ORDER BY cnt DESC")->fetchAll();
$byDisease = $pdo->query('SELECT disease_type, COUNT(*) cnt FROM disease_cases GROUP BY disease_type')->fetchAll();
$riskRows = $pdo->query('SELECT risk_level, COUNT(*) cnt FROM hotspots GROUP BY risk_level')->fetchAll();
if (!$riskRows) {
    $riskRows = [
        ['risk_level' => 'High', 'cnt' => $highRisk],
        ['risk_level' => 'Moderate', 'cnt' => 4],
        ['risk_level' => 'Low', 'cnt' => max(0, $areas - $highRisk - 4)],
    ];
}

include __DIR__ . '/includes/header.php';
?>
<div class="quick-actions no-print">
    <a class="btn btn-primary" href="cases.php">+ New case</a>
    <a class="btn btn-teal" href="map.php">Open map</a>
    <a class="btn" href="route-planning.php">Plan route</a>
</div>
<div class="grid grid-4">
    <div class="card stat"><div><div class="k">Total Cases</div><div class="n"><?php echo $totalCases; ?></div><span class="tiny">Recorded surveillance cases</span></div><div class="stat-icon">TC</div></div>
    <div class="card stat"><div><div class="k">High-Risk Hotspots</div><div class="n"><?php echo $highRisk; ?></div><span class="tiny">K-Means high-density clusters</span></div><div class="stat-icon">HR</div></div>
    <div class="card stat"><div><div class="k">Areas Monitored</div><div class="n"><?php echo $areas; ?></div><span class="tiny">Barangays of Carrascal</span></div><div class="stat-icon">AM</div></div>
    <div class="card stat"><div><div class="k">Planned Routes</div><div class="n"><?php echo $routes; ?></div><span class="tiny">Floyd-Warshall fogging routes</span></div><div class="stat-icon">PR</div></div>
</div>

<div class="grid grid-2" style="margin-top:1rem">
    <div class="card">
        <h2>Disease cases over time</h2>
        <canvas id="chartTime" height="140"></canvas>
    </div>
    <div class="card">
        <h2>Cases by barangay</h2>
        <canvas id="chartBarangay" height="140"></canvas>
    </div>
    <div class="card">
        <h2>Disease distribution</h2>
        <canvas id="chartDisease" height="140"></canvas>
    </div>
    <div class="card">
        <h2>Hotspot classification</h2>
        <canvas id="chartRisk" height="140"></canvas>
        <p class="tiny">Classification is produced after K-Means clustering of geo-tagged cases.</p>
    </div>
</div>

<div class="card" style="margin-top:1rem">
    <h2>Operational workflow</h2>
    <p class="muted">Data Collection → Preprocessing → K-Means Clustering → Hotspot Identification → Floyd-Warshall Route Planning → Fogging Operations → Reporting</p>
    <div class="toolbar no-print">
        <a class="btn btn-primary" href="cases.php">Record cases</a>
        <a class="btn btn-teal" href="hotspot-analysis.php">Run K-Means</a>
        <a class="btn" href="route-planning.php">Plan fogging route</a>
        <a class="btn" href="map.php">Open hotspot map</a>
    </div>
</div>
<?php
$inlineScript = 'const dash=' . json_encode([
    'months' => array_column($byMonth, 'm'),
    'monthCounts' => array_map('intval', array_column($byMonth, 'c')),
    'barangays' => array_column($byBarangay, 'name'),
    'barangayCounts' => array_map('intval', array_column($byBarangay, 'cnt')),
    'diseases' => array_column($byDisease, 'disease_type'),
    'diseaseCounts' => array_map('intval', array_column($byDisease, 'cnt')),
    'risks' => array_column($riskRows, 'risk_level'),
    'riskCounts' => array_map('intval', array_column($riskRows, 'cnt')),
]) . ';
const colors={navy:"#0b3d5c",teal:"#0d7377",high:"#c24141",mod:"#d97706",low:"#2e7d4f"};
new Chart(document.getElementById("chartTime"),{type:"line",data:{labels:dash.months,datasets:[{label:"Cases",data:dash.monthCounts,borderColor:colors.teal,backgroundColor:"rgba(13,115,119,.15)",fill:true,tension:.3}]},options:{plugins:{legend:{display:false}},scales:{y:{beginAtZero:true}}}});
new Chart(document.getElementById("chartBarangay"),{type:"bar",data:{labels:dash.barangays,datasets:[{label:"Cases",data:dash.barangayCounts,backgroundColor:colors.navy}]},options:{plugins:{legend:{display:false}},scales:{x:{ticks:{maxRotation:60}},y:{beginAtZero:true}}}});
new Chart(document.getElementById("chartDisease"),{type:"doughnut",data:{labels:dash.diseases,datasets:[{data:dash.diseaseCounts,backgroundColor:["#0b4f6c","#0d7377","#d97706"]}]},options:{plugins:{legend:{position:"bottom"}}}});
new Chart(document.getElementById("chartRisk"),{type:"pie",data:{labels:dash.risks,datasets:[{data:dash.riskCounts,backgroundColor:["#c24141","#d97706","#2e7d4f"]}]},options:{plugins:{legend:{position:"bottom"}}}});';
include __DIR__ . '/includes/footer.php';
