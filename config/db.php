<?php

$db_host = getenv('DB_HOST') ?: '127.0.0.1';
$db_user = getenv('DB_USER') ?: 'root';
$db_pass = getenv('DB_PASS') !== false ? getenv('DB_PASS') : '';
$db_name = getenv('DB_NAME') ?: 'tukarskill';
$db_port = (int)(getenv('DB_PORT') ?: 3306);
$db_ssl  = in_array(strtolower((string)getenv('DB_SSL')), ['1', 'true', 'yes'], true);
$is_cloud = (getenv('VERCEL') !== false || getenv('DB_HOST') !== false);

mysqli_report(MYSQLI_REPORT_OFF);

$db_connected = false;
$db_error_message = '';

$conn = mysqli_init();
if ($conn) {
    mysqli_options($conn, MYSQLI_OPT_CONNECT_TIMEOUT, 2);

    if ($db_ssl) {
        mysqli_ssl_set($conn, null, null, null, null, null);
        $connected = @mysqli_real_connect($conn, $db_host, $db_user, $db_pass, $db_name, $db_port, null, MYSQLI_CLIENT_SSL);
    } else {
        $connected = @mysqli_real_connect($conn, $db_host, $db_user, $db_pass, $db_name, $db_port);
    }

    if ($connected) {
        $db_connected = true;
        $conn->set_charset("utf8mb4");
    } else {
        $errno = mysqli_connect_errno();
        $error = mysqli_connect_error();

        if ($is_cloud) {
            $db_error_message = "Database belum terhubung. Atur Environment Variables (DB_HOST, DB_USER, DB_PASS, DB_NAME, DB_PORT) di Vercel dengan cloud MySQL untuk mengaktifkan login & CRUD.";
        } else {
            $test_conn = mysqli_init();
            mysqli_options($test_conn, MYSQLI_OPT_CONNECT_TIMEOUT, 1);
            if (@mysqli_real_connect($test_conn, $db_host, $db_user, $db_pass, '', $db_port)) {
                $db_error_message = "Database 'tukarskill' belum ditemukan di phpMyAdmin. Silakan import file 'docs.sql' di phpMyAdmin ya!";
                @mysqli_close($test_conn);
            } else {
                $db_error_message = "MySQL di XAMPP belum aktif. Klik tombol 'Start' pada MySQL di XAMPP Control Panel.";
            }
        }
    }
}

function is_db_connected() {
    global $db_connected;
    return $db_connected;
}
