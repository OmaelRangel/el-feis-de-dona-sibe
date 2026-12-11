<?php
require dirname(__DIR__,2).'/app/bootstrap.php';
use Feis\Core\Http;
try {
    $type=(string)($_GET['type']??'news'); if (!in_array($type,['news','intercept'],true)) Http::json(['error'=>['code'=>'invalid_type','message'=>'Tipo de publicación no válido.']],400);
    $limit=filter_var($_GET['limit']??10,FILTER_VALIDATE_INT,['options'=>['min_range'=>1,'max_range'=>50]]); if (!$limit) Http::json(['error'=>['code'=>'invalid_limit','message'=>'Límite no válido.']],400);
    $data=(new Feis\Repositories\PostRepository(feis_db()))->page($type,isset($_GET['cursor'])?(string)$_GET['cursor']:null,$limit); Http::json(['data'=>$data]);
} catch (InvalidArgumentException $e) { Http::json(['error'=>['code'=>'invalid_cursor','message'=>$e->getMessage()]],400); }
catch (Throwable $e) { error_log('Feis posts endpoint failed.'); Http::json(['error'=>['code'=>'server_error','message'=>'No se pudieron cargar las publicaciones.']],500); }
