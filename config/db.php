<?php

$db_host = '127.0.0.1';
$db_user = 'root';
$db_pass = '';
$db_name = 'tukarskill';
$db_port = 3306;

mysqli_report(MYSQLI_REPORT_OFF);

$db_connected = false;
$db_error_message = '';

$conn = mysqli_init();
if ($conn) {
    mysqli_options($conn, MYSQLI_OPT_CONNECT_TIMEOUT, 2);

    $connected = @mysqli_real_connect($conn, $db_host, $db_user, $db_pass, $db_name, $db_port);

    if ($connected) {
        $db_connected = true;

        $conn->set_charset("utf8mb4");
    } else {
        $errno = mysqli_connect_errno();
        $error = mysqli_connect_error();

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

function is_db_connected() {
    global $db_connected;
    return $db_connected;
}
