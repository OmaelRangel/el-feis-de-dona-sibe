<?php
declare(strict_types=1);

define('FEIS_ROOT', dirname(__DIR__));
$configPath = FEIS_ROOT . '/config/config.php';
if (!is_file($configPath)) {
    http_response_code(503);
    if (PHP_SAPI !== 'cli') header('Content-Type: text/plain; charset=utf-8');
    exit('El sitio aún no está configurado. Consulta DEPLOYMENT.md.');
}
$config = require $configPath;
if (!is_array($config)) throw new RuntimeException('Configuración no válida.');
set_exception_handler(static function (Throwable $error): void {
    error_log('Feis uncaught application error (' . get_class($error) . ').');
    if (!headers_sent()) { http_response_code(500); header('Content-Type: text/html; charset=utf-8'); }
    echo 'No se pudo completar la solicitud. Inténtalo más tarde.';
});
date_default_timezone_set('UTC');
if (session_status() !== PHP_SESSION_ACTIVE) {
    session_name((string)($config['security']['session_name'] ?? 'feis_session'));
    if (PHP_SAPI !== 'cli') session_set_cookie_params(['httponly'=>true, 'secure'=>!empty($_SERVER['HTTPS']), 'samesite'=>'Lax', 'path'=>'/']);
    session_start();
}
require_once FEIS_ROOT . '/app/Core/Http.php';
require_once FEIS_ROOT . '/app/Database/Connection.php';
require_once FEIS_ROOT . '/app/Repositories/PostRepository.php';
require_once FEIS_ROOT . '/app/Repositories/CommentRepository.php';
require_once FEIS_ROOT . '/app/Services/SpamGuard.php';
require_once FEIS_ROOT . '/app/Views/layout.php';

function feis_config(): array { global $config; return $config; }
function feis_db(): PDO { static $db; if (!$db) $db = Feis\Database\Connection::fromConfig(feis_config()['db']); return $db; }
