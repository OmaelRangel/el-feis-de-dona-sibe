<?php
declare(strict_types=1);
namespace Feis\Database;
use PDO;
use PDOException;

final class Connection
{
    public static function fromConfig(array $config): PDO
    {
        $dsn = sprintf('mysql:host=%s;port=%d;dbname=%s;charset=%s', $config['host'], (int)($config['port'] ?? 3306), $config['database'], $config['charset'] ?? 'utf8mb4');
        try { return new PDO($dsn, $config['username'], $config['password'], [PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION, PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC, PDO::ATTR_EMULATE_PREPARES=>false]); }
        catch (PDOException $e) { error_log('Feis DB connection failed (' . $e->getCode() . ').'); throw new \RuntimeException('No se pudo conectar con la base de datos.', 0, $e); }
    }
}
