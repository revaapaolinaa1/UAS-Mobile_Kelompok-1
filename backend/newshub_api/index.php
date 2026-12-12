<?php

// Konfigurasi CORS untuk Flutter Web
header('Access-Control-Allow-Origin: http://localhost:50317');
header('Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, Authorization, X-Auth-Token');

// Menangani preflight request
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(204);
    exit;
}

require __DIR__ . '/config.php';
require __DIR__ . '/helpers.php';

header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store');

try {
    $db = db();
    $action = $_GET['action'] ?? '';
    $method = $_SERVER['REQUEST_METHOD'];
    $id = (int) ($_GET['id'] ?? 0);

    // Pengujian koneksi database
    if ($action === 'health' && $method === 'GET') {
        query($db, 'SELECT 1');
        reply(200, ['message' => 'API NewsHub berjalan']);
    }

    require __DIR__ . '/auth.php';
    require __DIR__ . '/news.php';
    require __DIR__ . '/interaction.php';
    require __DIR__ . '/admin.php';

    reply(404, [
        'message' => 'Endpoint atau metode tidak ditemukan'
    ]);

} catch (Throwable $e) {
    error_log($e->getMessage());

    reply(500, [
        'message' => 'Kesalahan server. Periksa log PHP dan database.'
    ]);
}