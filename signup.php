<?php
declare(strict_types=1);
require_once __DIR__ . '/includes/auth.php';

if (current_user()) {
    $currentUser = current_user();
    header('Location: ' . role_home_url($currentUser['role']));
    exit;
}

$error = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!csrf_ok($_POST['csrf'] ?? null)) {
        $error = 'Session expired. Please try again.';
    } else {
        $fullName = trim((string) ($_POST['full_name'] ?? ''));
        $username = trim((string) ($_POST['username'] ?? ''));
        $email = trim((string) ($_POST['email'] ?? ''));
        $password = (string) ($_POST['password'] ?? '');
        $confirmPassword = (string) ($_POST['confirm_password'] ?? '');
        $role = in_array($_POST['role'] ?? '', ['MHO', 'RHU'], true) ? (string) $_POST['role'] : 'RHU';
        $office = trim((string) ($_POST['office'] ?? 'Municipal Health Office'));

        if ($password !== $confirmPassword) {
            $error = 'Passwords do not match.';
        } else {
            $res = register_user($fullName, $username, $email, $password, $role, $office);
            if ($res['ok']) {
                flash_set('success', 'Account created successfully. You can now log in.');
                header('Location: ' . FOGMAP_BASE . '/index.php');
                exit;
            }
            $error = $res['error'];
        }
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account · FogMap</title>
    <link rel="icon" type="image/png" href="assets/img/fogmaplang.png">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Source+Sans+3:wght@400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style.css?v=20261123-logo-size">
</head>
<body class="auth-body">
<div class="auth-shell">
    <div>
        <div class="login-card">
            <div class="login-brand">
                <img src="assets/img/fogmaplang.png" alt="FogMap logo">
                <div>
                    <h1>FogMap</h1>
                    <p><?php echo FOGMAP_LGU_PLACE; ?></p>
                </div>
            </div>
            <p class="login-sub">Create a new account for the system</p>
            <?php if ($error): ?><div class="alert alert-danger"><?php echo h($error); ?></div><?php endif; ?>
            <form method="post" autocomplete="off">
                <input type="hidden" name="csrf" value="<?php echo h(csrf_token()); ?>">
                <div class="field">
                    <label for="full_name">Full name</label>
                    <input id="full_name" name="full_name" required value="<?php echo h($_POST['full_name'] ?? ''); ?>">
                </div>
                <div class="field">
                    <label for="username">Username</label>
                    <input id="username" name="username" required value="<?php echo h($_POST['username'] ?? ''); ?>">
                </div>
                <div class="field">
                    <label for="email">Email</label>
                    <input id="email" name="email" type="email" required value="<?php echo h($_POST['email'] ?? ''); ?>">
                </div>
                <div class="field">
                    <label for="role">Role</label>
                    <select id="role" name="role">
                        <option value="RHU" <?php echo (($_POST['role'] ?? 'RHU') === 'RHU') ? 'selected' : ''; ?>>Rural Health Unit Personnel</option>
                        <option value="MHO" <?php echo (($_POST['role'] ?? '') === 'MHO') ? 'selected' : ''; ?>>Municipal Health Office Personnel</option>
                    </select>
                </div>
                <div class="field">
                    <label for="office">Office</label>
                    <input id="office" name="office" value="<?php echo h($_POST['office'] ?? 'Municipal Health Office'); ?>">
                </div>
                <div class="field">
                    <label for="password">Password</label>
                    <div class="password-wrap">
                        <input id="password" name="password" type="password" required minlength="8">
                        <button type="button" data-show-password="password">Show</button>
                    </div>
                </div>
                <div class="field">
                    <label for="confirm_password">Confirm password</label>
                    <div class="password-wrap">
                        <input id="confirm_password" name="confirm_password" type="password" required minlength="8">
                        <button type="button" data-show-password="confirm_password">Show</button>
                    </div>
                </div>
                <button class="btn btn-primary btn-block" type="submit">Create Account</button>
            </form>
            <p style="margin-top:0.9rem"><a href="index.php">Already have an account? Login</a></p>
        </div>
        <div class="gov-strip">
            <span>Municipal Health Office</span>
            <span>Rural Health Unit</span>
        </div>
    </div>
</div>
<script src="assets/js/app.js"></script>
</body>
</html>
