<?php
declare(strict_types=1);
require_once __DIR__ . '/includes/config.php';
$sent = false;
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $sent = true;
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Forgot Password · FogMap</title>
    <link rel="stylesheet" href="assets/css/style.css?v=20261123-logo-size">
    <link rel="icon" type="image/png" href="assets/img/fogmaplang.png">
</head>
<body class="auth-body">
<div class="auth-shell">
    <div class="login-card">
        <div class="login-brand">
            <img class="login-brand-logo-compact" src="assets/img/fogmaplang.png" alt="FogMap logo">
            <div>
                <h1>Password assistance</h1>
                <p>FogMap · MHO Carrascal</p>
            </div>
        </div>
        <?php if ($sent): ?>
            <div class="alert alert-success">If the account exists, the administrator will receive a reset request. For this deployment, contact the MHO administrator to restore access.</div>
            <a class="btn btn-primary btn-block" href="index.php">Back to login</a>
        <?php else: ?>
            <p class="muted">Enter your official username or email. Password resets are processed by the FogMap administrator.</p>
            <form method="post">
                <div class="field">
                    <label for="u">Username / Email</label>
                    <input id="u" name="username" required>
                </div>
                <button class="btn btn-primary btn-block" type="submit">Submit request</button>
            </form>
            <p style="margin-top:1rem"><a href="index.php">Return to login</a></p>
        <?php endif; ?>
    </div>
</div>
</body>
</html>
