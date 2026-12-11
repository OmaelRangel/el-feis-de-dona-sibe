<?php
require dirname(__DIR__,2).'/app/bootstrap.php';
use Feis\Core\Http;
Http::method('POST');
try {
    if ((int)($_SERVER['CONTENT_LENGTH']??0)>16000) Http::json(['error'=>['code'=>'too_large','message'=>'La solicitud es demasiado grande.']],413);
    $input=json_decode(file_get_contents('php://input') ?: '',true); if (!is_array($input)) Http::json(['error'=>['code'=>'invalid_json','message'=>'Solicitud no válida.']],400);
    if (!hash_equals((string)($_SESSION['csrf']??''),(string)($input['csrf']??''))) Http::json(['error'=>['code'=>'csrf','message'=>'La sesión expiró. Recarga la página e inténtalo de nuevo.']],403);
    if (!empty($input['website'])) Http::json(['error'=>['code'=>'rejected','message'=>'No se pudo aceptar el comentario.']],422);
    $policy=feis_config()['antispam']; $issued=(int)($_SESSION['form_issued']??0); $elapsed=$issued?time()-$issued:0;
    if ($elapsed<(int)$policy['min_seconds'] || $elapsed>(int)$policy['max_seconds']) Http::json(['error'=>['code'=>'timing','message'=>'Espera un momento y vuelve a enviar el comentario.']],422);
    $postId=filter_var($input['post_id']??null,FILTER_VALIDATE_INT,['options'=>['min_range'=>1]]); if (!$postId) Http::json(['error'=>['code'=>'invalid_post_id','message'=>'Publicación no válida.']],400);
    foreach (['nickname','email','body'] as $field) if (!isset($input[$field]) || !is_string($input[$field])) Http::json(['error'=>['code'=>'validation','message'=>'Completa todos los campos correctamente.']],422);
    $nickname=trim($input['nickname']); $email=trim($input['email']); $body=trim($input['body']); $posts=new Feis\Repositories\PostRepository(feis_db()); if (!$posts->publishedExists((int)$postId)) Http::json(['error'=>['code'=>'not_found','message'=>'Publicación no disponible.']],404);
    $guard=new Feis\Services\SpamGuard($policy); if ($message=$guard->validate($nickname,$email,$body)) Http::json(['error'=>['code'=>'validation','message'=>$message]],422);
    $ip=(string)($_SERVER['REMOTE_ADDR']??'unknown'); $hash=hash_hmac('sha256',$ip,(string)feis_config()['security']['rate_limit_secret']); $comments=new Feis\Repositories\CommentRepository(feis_db());
    if ($comments->recentByIp($hash,(int)$policy['ip_window_seconds']) >= (int)$policy['ip_max'] || $comments->recentByPost((int)$postId,(int)$policy['post_window_seconds']) >= (int)$policy['post_max']) Http::json(['error'=>['code'=>'rate_limit','message'=>'Se alcanzó el límite temporal de comentarios. Inténtalo más tarde.']],429);
    if ($comments->isDuplicate((int)$postId,$body,(int)$policy['duplicate_window_seconds'])) Http::json(['error'=>['code'=>'duplicate','message'=>'Ese comentario ya fue enviado.']],409);
    $id=$comments->create((int)$postId,$nickname,$email,$body,$hash);
    Http::json(['data'=>['id'=>$id,'nickname'=>$nickname,'body'=>$body,'created_at'=>gmdate('Y-m-d H:i:s')],'message'=>'Comentario publicado.'],201);
} catch (Throwable $e) { error_log('Feis comment create endpoint failed.'); Http::json(['error'=>['code'=>'server_error','message'=>'No se pudo enviar el comentario.']],500); }
