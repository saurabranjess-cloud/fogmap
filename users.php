<?php
declare(strict_types=1);
require_once __DIR__ . '/includes/config.php';
$admin = require_admin();
$pdo = fogmap_pdo();
$pageTitle = 'System Users';
$active = 'users';
$roles = ['Administrator' => 'Administrator', 'MHO' => 'Municipal Health Office Personnel', 'RHU' => 'Rural Health Unit Personnel'];

if ($_SERVER['REQUEST_METHOD'] === 'POST' && csrf_ok($_POST['csrf'] ?? null)) {
    $action = $_POST['action'] ?? '';
    $id = (int) ($_POST['id'] ?? 0);
    if ($action === 'save') {
        $name = trim((string) ($_POST['full_name'] ?? ''));
        $username = trim((string) ($_POST['username'] ?? ''));
        $email = trim((string) ($_POST['email'] ?? ''));
        $role = $_POST['role'] ?? 'RHU';
        if (!isset($roles[$role])) {
            $role = 'RHU';
        }
        $office = trim((string) ($_POST['office'] ?? 'Municipal Health Office'));
        $password = (string) ($_POST['password'] ?? '');
        if ($name && $username && $email) {
            if ($id) {
                $pdo->prepare('UPDATE users SET full_name=?, username=?, email=?, role=?, office=? WHERE id=?')->execute([$name, $username, $email, $role, $office, $id]);
                flash_set('success', 'User updated.');
            } else {
                $hash = password_hash($password !== '' ? $password : 'admin123', PASSWORD_DEFAULT);
                $pdo->prepare('INSERT INTO users (full_name, username, email, password_hash, role, office) VALUES (?,?,?,?,?,?)')->execute([$name, $username, $email, $hash, $role, $office]);
                flash_set('success', 'User added.');
            }
        }
    } elseif ($action === 'disable' && $id && $id !== (int) $admin['id']) {
        $pdo->prepare('UPDATE users SET is_active = 0 WHERE id=?')->execute([$id]);
        flash_set('success', 'User disabled.');
    } elseif ($action === 'enable' && $id) {
        $pdo->prepare('UPDATE users SET is_active = 1 WHERE id=?')->execute([$id]);
        flash_set('success', 'User enabled.');
    } elseif ($action === 'reset' && $id) {
        $pdo->prepare('UPDATE users SET password_hash=? WHERE id=?')->execute([password_hash('admin123', PASSWORD_DEFAULT), $id]);
        flash_set('success', 'Password reset to admin123.');
    }
    header('Location: users.php');
    exit;
}

$edit = null;
if (!empty($_GET['edit'])) {
    $st = $pdo->prepare('SELECT * FROM users WHERE id=?');
    $st->execute([(int) $_GET['edit']]);
    $edit = $st->fetch() ?: null;
}
$users = $pdo->query('SELECT * FROM users ORDER BY role, full_name')->fetchAll();
include __DIR__ . '/includes/header.php';
$e = $edit ?? [];
?>
<div class="grid grid-2">
    <div class="card">
        <h2><?php echo $edit ? 'Edit user' : 'Add user'; ?></h2>
        <form method="post">
            <input type="hidden" name="csrf" value="<?php echo h(csrf_token()); ?>">
            <input type="hidden" name="action" value="save">
            <input type="hidden" name="id" value="<?php echo (int) ($e['id'] ?? 0); ?>">
            <div class="field"><label>Full name</label><input name="full_name" required value="<?php echo h($e['full_name'] ?? ''); ?>"></div>
            <div class="field"><label>Username</label><input name="username" required value="<?php echo h($e['username'] ?? ''); ?>"></div>
            <div class="field"><label>Email</label><input type="email" name="email" required value="<?php echo h($e['email'] ?? ''); ?>"></div>
            <div class="field"><label>Role</label>
                <select name="role">
                    <?php foreach ($roles as $k => $label): ?>
                        <option value="<?php echo $k; ?>" <?php echo (($e['role'] ?? '') === $k) ? 'selected' : ''; ?>><?php echo h($label); ?></option>
                    <?php endforeach; ?>
                </select>
            </div>
            <div class="field"><label>Office</label><input name="office" value="<?php echo h($e['office'] ?? 'Municipal Health Office'); ?>"></div>
            <?php if (!$edit): ?>
            <div class="field"><label>Temporary password</label><input name="password" placeholder="Default admin123 if blank"></div>
            <?php endif; ?>
            <button class="btn btn-primary" type="submit"><?php echo $edit ? 'Save user' : 'Add user'; ?></button>
            <?php if ($edit): ?><a class="btn" href="users.php">Cancel</a><?php endif; ?>
        </form>
    </div>
    <div class="card">
        <h2>Authorized personnel</h2>
        <div class="table-wrap">
            <table class="data">
                <thead><tr><th>Name</th><th>Username</th><th>Role</th><th>Status</th><th>Actions</th></tr></thead>
                <tbody>
                <?php foreach ($users as $u): ?>
                    <tr>
                        <td><?php echo h($u['full_name']); ?><div class="tiny"><?php echo h($u['email']); ?></div></td>
                        <td><?php echo h($u['username']); ?></td>
                        <td><?php echo h(role_label($u['role'])); ?></td>
                        <td><?php echo (int) $u['is_active'] ? 'Active' : 'Disabled'; ?></td>
                        <td>
                            <a href="users.php?edit=<?php echo $u['id']; ?>">Edit</a>
                            <form method="post" style="display:inline">
                                <input type="hidden" name="csrf" value="<?php echo h(csrf_token()); ?>">
                                <input type="hidden" name="id" value="<?php echo $u['id']; ?>">
                                <input type="hidden" name="action" value="<?php echo (int) $u['is_active'] ? 'disable' : 'enable'; ?>">
                                <button class="btn btn-ghost" type="submit"><?php echo (int) $u['is_active'] ? 'Disable' : 'Enable'; ?></button>
                            </form>
                            <form method="post" style="display:inline" onsubmit="return confirm('Reset password to admin123?');">
                                <input type="hidden" name="csrf" value="<?php echo h(csrf_token()); ?>">
                                <input type="hidden" name="id" value="<?php echo $u['id']; ?>">
                                <input type="hidden" name="action" value="reset">
                                <button class="btn" type="submit">Reset password</button>
                            </form>
                        </td>
                    </tr>
                <?php endforeach; ?>
                </tbody>
            </table>
        </div>
    </div>
</div>
<?php include __DIR__ . '/includes/footer.php';
