<?php

require_once __DIR__ . '/config/db.php';
require_once __DIR__ . '/includes/functions.php';

if (isset($_SESSION['user_id']) && is_db_connected()) {
    $uid = (int)$_SESSION['user_id'];
    $conn->query("UPDATE users SET remember_token = NULL WHERE id = $uid");
}

if (isset($_COOKIE['tukarskill_remember'])) {
    setcookie('tukarskill_remember', '', time() - 3600, '/');
}

$_SESSION = [];
if (ini_get("session.use_cookies")) {
    $params = session_get_cookie_params();
    setcookie(session_name(), '', time() - 42000,
        $params["path"], $params["domain"],
        $params["secure"], $params["httponly"]
    );
}
session_destroy();

session_start();
set_flash('info', 'Kamu telah berhasil keluar dari akun TukarSkill. Sampai jumpa lagi! 👋');

header('Location: index.php');
exit;
