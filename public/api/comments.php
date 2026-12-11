<?php
require dirname(__DIR__,2).'/app/bootstrap.php';
use Feis\Core\Http;
try { $id=filter_var($_GET['post_id']??null,FILTER_VALIDATE_INT,['options'=>['min_range'=>1]]); if (!$id) Http::json(['error'=>['code'=>'invalid_post_id','message'=>'Publicación no válida.']],400); $posts=new Feis\Repositories\PostRepository(feis_db()); if (!$posts->publishedExists((int)$id)) Http::json(['error'=>['code'=>'not_found','message'=>'Publicación no disponible.']],404); $items=(new Feis\Repositories\CommentRepository(feis_db()))->listForPost((int)$id); Http::json(['data'=>['items'=>$items]]); }
catch (Throwable $e) { error_log('Feis comments endpoint failed.'); Http::json(['error'=>['code'=>'server_error','message'=>'No se pudieron cargar los comentarios.']],500); }
