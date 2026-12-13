<?php

require_once __DIR__ . '/../config/db.php';
require_once __DIR__ . '/functions.php';

if (!is_logged_in() && isset($_COOKIE['tukarskill_remember']) && is_db_connected()) {
    $raw_token = $_COOKIE['tukarskill_remember'];

    $token_hash = hash('sha256', $raw_token);

    $stmt = $conn->prepare("SELECT id, name, role, is_active FROM users WHERE remember_token = ? LIMIT 1");
    if ($stmt) {
        $stmt->bind_param("s", $token_hash);
        $stmt->execute();
        $res = $stmt->get_result();

        if ($res && $row = $res->fetch_assoc()) {
            if ($row['is_active']) {

                session_regenerate_id(true);
                $_SESSION['user_id'] = (int)$row['id'];
                $_SESSION['user_name'] = $row['name'];
                $_SESSION['user_role'] = $row['role'];
            } else {

                setcookie('tukarskill_remember', '', time() - 3600, '/');
            }
        } else {

            setcookie('tukarskill_remember', '', time() - 3600, '/');
        }
        $stmt->close();
    }
}
