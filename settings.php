<?php
declare(strict_types=1);
require_once __DIR__ . '/includes/config.php';
$user = require_login();
$pdo = fogmap_pdo();
$pageTitle = 'Settings';
$active = 'settings';

if ($_SERVER['REQUEST_METHOD'] === 'POST' && csrf_ok($_POST['csrf'] ?? null)) {
    $name = trim((string) ($_POST['full_name'] ?? ''));
    $email = trim((string) ($_POST['email'] ?? ''));
    $new = (string) ($_POST['new_password'] ?? '');
    if ($name && $email) {
        $pdo->prepare('UPDATE users SET full_name=?, email=? WHERE id=?')->execute([$name, $email, $user['id']]);
        if ($new !== '') {
            $pdo->prepare('UPDATE users SET password_hash=? WHERE id=?')->execute([password_hash($new, PASSWORD_DEFAULT), $user['id']]);
        }
        $st = $pdo->prepare('SELECT * FROM users WHERE id=?');
        $st->execute([$user['id']]);
        $fresh = $st->fetch();
        unset($fresh['password_hash']);
        $_SESSION['fogmap_user'] = $fresh;
        flash_set('success', 'Profile saved.');
        header('Location: settings.php');
        exit;
    }
}
include __DIR__ . '/includes/header.php';
?>
<div class="grid grid-2">
    <div class="card">
        <h2>User profile</h2>
        <form method="post">
            <input type="hidden" name="csrf" value="<?php echo h(csrf_token()); ?>">
            <div class="field"><label>Full name</label><input name="full_name" value="<?php echo h($user['full_name']); ?>"></div>
            <div class="field"><label>Username</label><input value="<?php echo h($user['username']); ?>" disabled></div>
            <div class="field"><label>Email</label><input type="email" name="email" value="<?php echo h($user['email']); ?>"></div>
            <div class="field"><label>Role</label><input value="<?php echo h(role_label($user['role'])); ?>" disabled></div>
            <div class="field"><label>New password</label><input type="password" name="new_password" placeholder="Leave blank to keep current password"></div>
            <button class="btn btn-primary" type="submit">Save profile</button>
        </form>
    </div>
    <div class="card">
        <h2>About FogMap</h2>
        <p><strong><?php echo FOGMAP_TITLE; ?></strong></p>
        <p>Implementing office: <?php echo FOGMAP_LGU; ?>, <?php echo FOGMAP_LGU_PLACE; ?></p>
        <p>Core methods:</p>
        <ul>
            <li>K-Means clustering for disease hotspot identification</li>
            <li>Floyd-Warshall algorithm for shortest-path fogging route planning</li>
        </ul>
        <p class="tiny">Conceptual framework: Data Collection → Data Preprocessing → K-Means Clustering → Floyd-Warshall Algorithm → System Development → Evaluation.</p>
    </div>
</div>
<?php include __DIR__ . '/includes/footer.php';
