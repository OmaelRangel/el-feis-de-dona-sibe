<?php
// Copy to config/config.php. Keep this directory outside the web root when possible.
return [
    // El prototipo sigue leyendo JSON hasta cambiar este valor a 'mysql'.
    'news_source' => 'json',
    'db' => [
        'host' => 'localhost',
        'port' => 3306,
        'database' => 'database_name',
        'username' => 'database_user',
        'password' => '',
        'charset' => 'utf8mb4',
    ],
    'security' => [
        // Replace with a long random value; used to hash short-lived IP rate-limit keys.
        'rate_limit_secret' => 'replace-with-a-random-secret-at-least-32-characters',
        'session_name' => 'feis_session',
    ],
    'antispam' => [
        'min_seconds' => 4,
        'max_seconds' => 7200,
        'max_comment_length' => 2000,
        'ip_window_seconds' => 3600,
        'ip_max' => 8,
        'post_window_seconds' => 3600,
        'post_max' => 20,
        'duplicate_window_seconds' => 86400,
        'blocked_patterns' => [], // Add anchored or plain case-insensitive regex patterns, e.g. '~casino~iu'.
        'max_repeated_chars' => 8,
    ],
];
