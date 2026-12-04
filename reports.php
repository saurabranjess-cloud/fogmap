<?php
declare(strict_types=1);
require_once __DIR__ . '/includes/config.php';
require_login();
$pdo = fogmap_pdo();
$pageTitle = 'Reports';
$active = 'reports';

$type = $_GET['type'] ?? 'cases';
$from = $_GET['from'] ?? '2026-01-01';
$to = $_GET['to'] ?? date('Y-m-d');
$disease = $_GET['disease'] ?? '';
$barangay = (int) ($_GET['barangay'] ?? 0);
$risk = $_GET['risk'] ?? '';
$generated = isset($_GET['generate']);

$barangays = $pdo->query('SELECT * FROM barangays ORDER BY name')->fetchAll();

$where = 'c.date_reported BETWEEN :from AND :to';
$params = ['from' => $from, 'to' => $to];
if ($disease !== '') {
    $where .= ' AND c.disease_type = :d';
    $params['d'] = $disease;
}
if ($barangay) {
    $where .= ' AND c.barangay_id = :b';
    $params['b'] = $barangay;
}

$cases = [];
$hotspots = [];
$routes = [];
$barangayStats = [];
$monthly = [];

$st = $pdo->prepare("SELECT c.*, b.name AS barangay_name FROM disease_cases c JOIN barangays b ON b.id=c.barangay_id WHERE $where ORDER BY c.date_reported");
$st->execute($params);
$cases = $st->fetchAll();

$st = $pdo->prepare("SELECT b.name, COUNT(c.id) cnt, SUM(c.disease_type='Dengue') dengue, SUM(c.disease_type='Malaria') malaria, SUM(c.disease_type='Leptospirosis') lepto FROM barangays b LEFT JOIN disease_cases c ON c.barangay_id=b.id AND c.date_reported BETWEEN :from AND :to GROUP BY b.id ORDER BY cnt DESC");
$st->execute(['from' => $from, 'to' => $to]);
$barangayStats = $st->fetchAll();

$st = $pdo->prepare("SELECT DATE_FORMAT(date_reported,'%Y-%m') m, disease_type, COUNT(*) cnt FROM disease_cases c WHERE date_reported BETWEEN :from AND :to GROUP BY m, disease_type ORDER BY m");
$st->execute(['from' => $from, 'to' => $to]);
$monthly = $st->fetchAll();

$hsSql = 'SELECT * FROM hotspots WHERE 1=1';
$hsP = [];
if ($risk !== '') {
    $hsSql .= ' AND risk_level = ?';
    $hsP[] = $risk;
}
$hs = $pdo->prepare($hsSql);
$hs->execute($hsP);
$hotspots = $hs->fetchAll();
$routes = $pdo->query('SELECT * FROM routes ORDER BY created_at DESC')->fetchAll();

if (isset($_GET['export'])) {
    $exportType = $_GET['export'];

    if ($exportType === 'excel') {
        header('Content-Type: application/vnd.ms-excel; charset=utf-8');
        header('Content-Disposition: attachment; filename="fogmap-report-' . $type . '.xls"');
        echo "<table border='1'><tr><th colspan='8'>FogMap Report — " . htmlspecialchars($type) . "</th></tr>";
        if ($type === 'routes') {
            echo '<tr><th>Code</th><th>Priority</th><th>Distance</th><th>Hotspots</th><th>Efficiency</th><th>Date</th></tr>';
            foreach ($routes as $r) {
                echo '<tr><td>' . h($r['route_code']) . '</td><td>' . h($r['priority']) . '</td><td>' . h($r['total_distance_km']) . '</td><td>' . h((string) $r['hotspots_covered']) . '</td><td>' . h($r['efficiency']) . '</td><td>' . h($r['created_at']) . '</td></tr>';
            }
        } elseif ($type === 'hotspots' || $type === 'efficiency') {
            echo '<tr><th>Cluster</th><th>Barangay</th><th>Disease</th><th>Cases</th><th>Risk</th></tr>';
            foreach ($hotspots as $h) {
                echo '<tr><td>' . h($h['cluster_label']) . '</td><td>' . h($h['barangay']) . '</td><td>' . h($h['disease']) . '</td><td>' . (int) $h['case_count'] . '</td><td>' . h($h['risk_level']) . '</td></tr>';
            }
        } elseif ($type === 'barangay' || $type === 'monthly') {
            echo '<tr><th>Barangay</th><th>Total</th><th>Dengue</th><th>Malaria</th><th>Leptospirosis</th></tr>';
            foreach ($barangayStats as $b) {
                echo '<tr><td>' . h($b['name']) . '</td><td>' . (int) $b['cnt'] . '</td><td>' . (int) $b['dengue'] . '</td><td>' . (int) $b['malaria'] . '</td><td>' . (int) $b['lepto'] . '</td></tr>';
            }
        } else {
            echo '<tr><th>Case ID</th><th>Disease</th><th>Barangay</th><th>Date</th><th>Status</th><th>Lat</th><th>Lng</th></tr>';
            foreach ($cases as $c) {
                echo '<tr><td>' . h($c['case_code']) . '</td><td>' . h($c['disease_type']) . '</td><td>' . h($c['barangay_name']) . '</td><td>' . h($c['date_reported']) . '</td><td>' . h($c['status']) . '</td><td>' . h($c['lat']) . '</td><td>' . h($c['lng']) . '</td></tr>';
            }
        }
        echo '</table>';
        exit;
    }

    if ($exportType === 'pdf' || $exportType === 'print') {
        $title = 'FogMap Report — ' . ucfirst((string) $type);
        echo '<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8"><title>' . h($title) . '</title>';
        echo '<style>body{font-family:Arial,sans-serif;padding:24px;color:#1c2b36;} table{width:100%;border-collapse:collapse;margin-top:16px;} th,td{border:1px solid #d5dee6;padding:8px;text-align:left;vertical-align:top;} th{background:#f3f6f8;} .tiny{color:#5b6b78;font-size:12px;} h2{margin:0 0 8px;} .meta{margin-bottom:8px;color:#5b6b78;} </style>';
        echo '</head><body>';
        echo '<h2>' . h($title) . '</h2>';
        echo '<div class="meta">' . h(FOGMAP_LGU) . ', ' . h(FOGMAP_LGU_PLACE) . ' · Period: ' . h($from) . ' to ' . h($to) . '</div>';
        if ($type === 'routes') {
            echo '<table><tr><th>Route</th><th>Priority</th><th>Distance (km)</th><th>Hotspots</th><th>Efficiency</th><th>Date</th></tr>';
            foreach ($routes as $r) {
                echo '<tr><td>' . h($r['route_code']) . '</td><td>' . h($r['priority']) . '</td><td>' . h($r['total_distance_km']) . '</td><td>' . h((string) $r['hotspots_covered']) . '</td><td>' . h($r['efficiency']) . '%</td><td>' . h($r['created_at']) . '</td></tr>';
            }
            echo '</table>';
        } elseif ($type === 'hotspots' || $type === 'efficiency') {
            echo '<table><tr><th>Cluster</th><th>Barangay</th><th>Disease</th><th>Cases</th><th>Risk</th></tr>';
            foreach ($hotspots as $h) {
                echo '<tr><td>' . h($h['cluster_label']) . '</td><td>' . h($h['barangay']) . '</td><td>' . h($h['disease']) . '</td><td>' . (int) $h['case_count'] . '</td><td>' . h($h['risk_level']) . '</td></tr>';
            }
            echo '</table>';
        } elseif ($type === 'barangay' || $type === 'monthly') {
            echo '<table><tr><th>Barangay</th><th>Total</th><th>Dengue</th><th>Malaria</th><th>Leptospirosis</th></tr>';
            foreach ($barangayStats as $b) {
                echo '<tr><td>' . h($b['name']) . '</td><td>' . (int) $b['cnt'] . '</td><td>' . (int) $b['dengue'] . '</td><td>' . (int) $b['malaria'] . '</td><td>' . (int) $b['lepto'] . '</td></tr>';
            }
            echo '</table>';
        } else {
            echo '<table><tr><th>Case ID</th><th>Disease</th><th>Barangay</th><th>Date</th><th>Status</th><th>Coordinates</th></tr>';
            foreach ($cases as $c) {
                echo '<tr><td>' . h($c['case_code']) . '</td><td>' . h($c['disease_type']) . '</td><td>' . h($c['barangay_name']) . '</td><td>' . h($c['date_reported']) . '</td><td>' . h($c['status']) . '</td><td>' . h($c['lat']) . ', ' . h($c['lng']) . '</td></tr>';
            }
            echo '</table>';
        }
        echo '<script>window.onload = function(){ window.print(); setTimeout(function(){ window.close(); }, 1500); };</script>';
        echo '</body></html>';
        exit;
    }
}

include __DIR__ . '/includes/header.php';
?>
<div class="card no-print">
    <h2>Generate official report</h2>
    <form id="reportForm" class="toolbar" method="get">
        <div class="field"><label>Report type</label>
            <select name="type">
                <option value="cases" <?php echo $type === 'cases' ? 'selected' : ''; ?>>Disease Cases</option>
                <option value="hotspots" <?php echo $type === 'hotspots' ? 'selected' : ''; ?>>Hotspot Analysis</option>
                <option value="barangay" <?php echo $type === 'barangay' ? 'selected' : ''; ?>>Barangay Statistics</option>
                <option value="routes" <?php echo $type === 'routes' ? 'selected' : ''; ?>>Fogging Routes</option>
                <option value="efficiency" <?php echo $type === 'efficiency' ? 'selected' : ''; ?>>Route Efficiency</option>
                <option value="monthly" <?php echo $type === 'monthly' ? 'selected' : ''; ?>>Monthly Disease Summary</option>
            </select>
        </div>
        <div class="field"><label>Date from</label><input type="date" name="from" value="<?php echo h($from); ?>"></div>
        <div class="field"><label>Date to</label><input type="date" name="to" value="<?php echo h($to); ?>"></div>
        <div class="field"><label>Disease</label>
            <select name="disease"><option value="">All</option>
                <?php foreach (['Dengue','Malaria','Leptospirosis'] as $d): ?><option <?php echo $disease===$d?'selected':''; ?>><?php echo $d; ?></option><?php endforeach; ?>
            </select>
        </div>
        <div class="field"><label>Barangay</label>
            <select name="barangay"><option value="0">All</option>
                <?php foreach ($barangays as $b): ?><option value="<?php echo $b['id']; ?>" <?php echo $barangay===(int)$b['id']?'selected':''; ?>><?php echo h($b['name']); ?></option><?php endforeach; ?>
            </select>
        </div>
        <div class="field"><label>Hotspot level</label>
            <select name="risk"><option value="">All</option>
                <?php foreach (['Low','Moderate','High'] as $r): ?><option <?php echo $risk===$r?'selected':''; ?>><?php echo $r; ?></option><?php endforeach; ?>
            </select>
        </div>
        <button class="btn btn-primary" name="generate" value="1">Generate Report</button>
        <button class="btn" type="button" id="printBtn">Print</button>
        <button class="btn" type="button" id="pdfBtn">Export PDF</button>
        <button class="btn" type="button" id="excelBtn">Export Excel</button>
    </form>
</div>

<?php if ($generated || true): ?>
<div class="card report-card" id="reportContent" style="margin-top:1rem">
    <h2>FogMap · <?php echo h(ucwords(str_replace('_', ' ', $type))); ?> Report</h2>
    <p class="tiny"><?php echo FOGMAP_LGU; ?>, <?php echo FOGMAP_LGU_PLACE; ?> · Period: <?php echo h($from); ?> to <?php echo h($to); ?></p>

    <?php if ($type === 'hotspots'): ?>
        <table class="data"><thead><tr><th>Cluster</th><th>Barangay</th><th>Disease</th><th>Cases</th><th>Risk</th><th>Action</th></tr></thead>
        <tbody><?php foreach ($hotspots as $h): ?>
            <tr><td><?php echo h($h['cluster_label']); ?></td><td><?php echo h($h['barangay']); ?></td><td><?php echo h($h['disease']); ?></td><td><?php echo (int)$h['case_count']; ?></td><td><?php echo h($h['risk_level']); ?></td><td><?php echo h($h['recommended_action']); ?></td></tr>
        <?php endforeach; ?></tbody></table>
    <?php elseif ($type === 'barangay' || $type === 'monthly'): ?>
        <table class="data"><thead><tr><th>Barangay</th><th>Total</th><th>Dengue</th><th>Malaria</th><th>Leptospirosis</th></tr></thead>
        <tbody><?php foreach ($barangayStats as $b): ?>
            <tr><td><?php echo h($b['name']); ?></td><td><?php echo (int)$b['cnt']; ?></td><td><?php echo (int)$b['dengue']; ?></td><td><?php echo (int)$b['malaria']; ?></td><td><?php echo (int)$b['lepto']; ?></td></tr>
        <?php endforeach; ?></tbody></table>
        <?php if ($type === 'monthly'): ?>
        <h3 style="margin-top:1rem">Monthly disease counts</h3>
        <table class="data"><thead><tr><th>Month</th><th>Disease</th><th>Cases</th></tr></thead>
        <tbody><?php foreach ($monthly as $m): ?>
            <tr><td><?php echo h($m['m']); ?></td><td><?php echo h($m['disease_type']); ?></td><td><?php echo (int)$m['cnt']; ?></td></tr>
        <?php endforeach; ?></tbody></table>
        <?php endif; ?>
    <?php elseif ($type === 'routes' || $type === 'efficiency'): ?>
        <table class="data"><thead><tr><th>Route</th><th>Priority</th><th>Distance (km)</th><th>Hotspots</th><th>Efficiency</th><th>Algorithm</th><th>Date</th></tr></thead>
        <tbody><?php foreach ($routes as $r): ?>
            <tr><td><a href="route-result.php?id=<?php echo $r['id']; ?>"><?php echo h($r['route_code']); ?></a></td><td><?php echo h($r['priority']); ?></td><td><?php echo h($r['total_distance_km']); ?></td><td><?php echo (int)$r['hotspots_covered']; ?></td><td><?php echo h($r['efficiency']); ?>%</td><td><?php echo h($r['algorithm']); ?></td><td><?php echo h($r['created_at']); ?></td></tr>
        <?php endforeach; if (!$routes): ?><tr><td colspan="7">No saved routes yet.</td></tr><?php endif; ?></tbody></table>
    <?php else: ?>
        <table class="data"><thead><tr><th>Case ID</th><th>Disease</th><th>Barangay</th><th>Date</th><th>Status</th><th>Coordinates</th></tr></thead>
        <tbody><?php foreach ($cases as $c): ?>
            <tr><td><?php echo h($c['case_code']); ?></td><td><?php echo h($c['disease_type']); ?></td><td><?php echo h($c['barangay_name']); ?></td><td><?php echo h($c['date_reported']); ?></td><td><?php echo h($c['status']); ?></td><td><?php echo h($c['lat']); ?>, <?php echo h($c['lng']); ?></td></tr>
        <?php endforeach; ?></tbody></table>
        <p class="tiny"><?php echo count($cases); ?> records in this period.</p>
    <?php endif; ?>
</div>
<?php endif; ?>
<script>
(function () {
    const form = document.getElementById('reportForm');
    if (!form) return;

    const printBtn = document.getElementById('printBtn');
    const pdfBtn = document.getElementById('pdfBtn');
    const excelBtn = document.getElementById('excelBtn');
    const reportContent = document.getElementById('reportContent');

    function buildQueryString(extra) {
        const params = new URLSearchParams(new FormData(form));
        Object.entries(extra || {}).forEach(([key, value]) => {
            if (value !== null && value !== undefined && value !== '') {
                params.set(key, String(value));
            }
        });
        return params.toString();
    }

    function setButtonState(button, isBusy, busyText) {
        if (!button) return;
        button.disabled = isBusy;
        if (isBusy) {
            button.dataset.originalText = button.textContent;
            button.textContent = busyText;
            button.setAttribute('aria-busy', 'true');
        } else {
            const originalText = button.dataset.originalText || busyText;
            button.textContent = originalText;
            button.removeAttribute('aria-busy');
        }
    }

    function loadScript(src) {
        return new Promise((resolve, reject) => {
            const existing = document.querySelector('script[src="' + src + '"]');
            if (existing) {
                if (existing.dataset.loaded === 'true') {
                    resolve();
                    return;
                }
                existing.addEventListener('load', resolve, { once: true });
                existing.addEventListener('error', () => reject(new Error('Failed to load library: ' + src)), { once: true });
                return;
            }

            const script = document.createElement('script');
            script.src = src;
            script.async = true;
            script.onload = function () {
                script.dataset.loaded = 'true';
                resolve();
            };
            script.onerror = function () {
                reject(new Error('Failed to load library: ' + src));
            };
            document.head.appendChild(script);
        });
    }

    async function ensurePdfLibraries() {
        if (!window.html2canvas || !window.jspdf || !window.jspdf.jsPDF) {
            await Promise.all([
                loadScript('https://cdnjs.cloudflare.com/ajax/libs/html2canvas/1.4.1/html2canvas.min.js'),
                loadScript('https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js')
            ]);
        }
    }

    async function exportPdf() {
        if (!reportContent) {
            throw new Error('Report content could not be found.');
        }

        setButtonState(pdfBtn, true, 'Generating PDF...');

        try {
            await ensurePdfLibraries();

            const canvas = await window.html2canvas(reportContent, {
                scale: 2,
                useCORS: true,
                backgroundColor: '#ffffff',
                logging: false,
                scrollX: 0,
                scrollY: 0,
                windowWidth: document.documentElement.scrollWidth,
                windowHeight: document.documentElement.scrollHeight
            });

            const { jsPDF } = window.jspdf;
            const pdf = new jsPDF({ orientation: 'portrait', unit: 'pt', format: 'a4' });
            const pageWidth = pdf.internal.pageSize.getWidth();
            const pageHeight = pdf.internal.pageSize.getHeight();
            const margin = 24;
            const imgWidth = pageWidth - (margin * 2);
            const imgHeight = (canvas.height * imgWidth) / canvas.width;
            let heightLeft = imgHeight;
            let position = margin;

            pdf.addImage(canvas.toDataURL('image/png'), 'PNG', margin, position, imgWidth, imgHeight, undefined, 'FAST');
            heightLeft -= (pageHeight - (margin * 2));

            while (heightLeft > 0) {
                position = position - (pageHeight - (margin * 2));
                pdf.addPage();
                pdf.addImage(canvas.toDataURL('image/png'), 'PNG', margin, position, imgWidth, imgHeight, undefined, 'FAST');
                heightLeft -= (pageHeight - (margin * 2));
            }

            pdf.save('fogmap-report-' + (form.type && form.type.value ? form.type.value : 'report') + '.pdf');
        } catch (error) {
            console.error('PDF export failed:', error);
            alert('PDF export failed. Please try again or use Print > Save as PDF.');
            throw error;
        } finally {
            setButtonState(pdfBtn, false, 'Export PDF');
        }
    }

    if (printBtn) {
        printBtn.addEventListener('click', function () {
            const url = window.location.pathname + '?' + buildQueryString({ export: 'print', generate: 1 });
            const popup = window.open(url, '_blank', 'noopener,noreferrer,width=1000,height=800');
            if (!popup) alert('Please allow popups to print the report.');
        });
    }

    if (pdfBtn) {
        pdfBtn.addEventListener('click', function () {
            exportPdf().catch(function () {
                // Error already surfaced to the user.
            });
        });
    }

    if (excelBtn) {
        excelBtn.addEventListener('click', function () {
            const url = window.location.pathname + '?' + buildQueryString({ export: 'excel', generate: 1 });
            window.location.href = url;
        });
    }
})();
</script>
<?php include __DIR__ . '/includes/footer.php';
