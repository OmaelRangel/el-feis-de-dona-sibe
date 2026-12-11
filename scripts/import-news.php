<?php
declare(strict_types=1);
if (PHP_SAPI !== 'cli') { http_response_code(404); exit; }
require dirname(__DIR__).'/app/bootstrap.php';
$path=$argv[1]??dirname(__DIR__).'/fixtures/news.json'; $raw=@file_get_contents($path);
if ($raw===false) { fwrite(STDERR,"No se pudo leer el fixture: {$path}\n"); exit(2); }
try { $doc=json_decode($raw,true,512,JSON_THROW_ON_ERROR); } catch (Throwable $e) { fwrite(STDERR,"JSON inválido: {$e->getMessage()}\n"); exit(2); }
if (is_array($doc) && is_array($doc['publicaciones'] ?? null)) {
    $posts=[];
    foreach ($doc['publicaciones'] as $index=>$publication) {
        if (!is_array($publication)) { fwrite(STDERR,'Publicación '.($index+1).": se esperaba un objeto.\n"); exit(2); }
        $sourceNames=[];
        $publicationSources=$publication['fuentes']??[];
        if (!is_array($publicationSources)) $publicationSources=[];
        foreach ($publicationSources as $sourceItem) if (is_array($sourceItem) && trim((string)($sourceItem['nombre']??''))!=='') $sourceNames[]=trim((string)$sourceItem['nombre']);
        $media=[];
        foreach (['voz','fuentes','imagen','imagen_alt','imagen_credito','imagen_credito_url','verificacion','me_gusta','relevancia'] as $field) if (array_key_exists($field,$publication)) $media[$field]=$publication[$field];
        $posts[]=[
            'id'=>(string)($publication['id']??''),
            'date'=>(string)($publication['fecha']??''),
            'type'=>'news',
            'location'=>'',
            'headline'=>(string)($publication['titulo']??''),
            'body'=>(string)($publication['texto']??''),
            'source'=>implode(' · ',$sourceNames),
            'status'=>'published',
            'media'=>$media,
        ];
    }
    usort($posts,static function(array $a,array $b):int { return [$a['date'],$a['id']] <=> [$b['date'],$b['id']]; });
    $doc=['schema_version'=>1,'chronology'=>'ascending','posts'=>$posts];
}
if (!is_array($doc) || ($doc['schema_version']??null)!==1 || ($doc['chronology']??null)!=='ascending' || !is_array($doc['posts']??null)) { fwrite(STDERR,"Estructura raíz inválida; se requiere schema_version 1, chronology ascending y posts.\n"); exit(2); }
$required=['id','date','type','location','headline','body','source','status']; $seen=[]; $lastDate=''; $ok=0; $bad=0; $db=feis_db();
$sql='INSERT INTO feis_posts(editorial_id,date,type,location,headline,body,source,status,media_json) VALUES(:id,:date,:type,:location,:headline,:body,:source,:status,:media_json) ON DUPLICATE KEY UPDATE date=VALUES(date),type=VALUES(type),location=VALUES(location),headline=VALUES(headline),body=VALUES(body),source=VALUES(source),status=VALUES(status),media_json=VALUES(media_json)'; $stmt=$db->prepare($sql);
foreach ($doc['posts'] as $index=>$p) {
    $errors=[]; if (!is_array($p)) { fwrite(STDERR,'Entrada '.($index+1).": se esperaba un objeto.\n"); $bad++; continue; }
    foreach($required as $key) if (!array_key_exists($key,$p)) $errors[]="falta {$key}";
    if (!$errors) {
        $id=trim((string)$p['id']); $date=(string)$p['date']; $type=(string)$p['type']; $status=(string)$p['status'];
        if ($id===''||mb_strlen($id)>100) $errors[]='id vacío o mayor de 100 caracteres';
        if (isset($seen[$id])) $errors[]='id duplicado'; else $seen[$id]=true;
        $d=DateTimeImmutable::createFromFormat('!Y-m-d',$date); if (!$d||$d->format('Y-m-d')!==$date) $errors[]='fecha no ISO YYYY-MM-DD';
        if (!in_array($type,['news','intercept'],true)) $errors[]='type inválido'; if (!in_array($status,['published','draft'],true)) $errors[]='status inválido';
        if ($lastDate!==''&&$date<$lastDate) $errors[]='el archivo no está en orden ascendente'; if ($d && $date>=$lastDate) $lastDate=$date;
        foreach(['headline'=>500,'location'=>255,'source'=>500] as $field=>$max) if (mb_strlen((string)$p[$field],'UTF-8')>$max) $errors[]="{$field} supera {$max} caracteres";
        if (trim((string)$p['headline'])==='') $errors[]='headline vacío'; if (!is_string($p['body'])) $errors[]='body debe ser texto';
        $media=$p['media']??[]; if (!is_array($media)) $errors[]='media debe ser un objeto';
        if (is_array($media)) {
            $sources=$media['fuentes']??$media['sources']??[];
            if (!is_array($sources)) $errors[]='media.fuentes debe ser una lista';
            else foreach($sources as $sourceItem) {
                if (!is_array($sourceItem)||trim((string)($sourceItem['nombre']??''))===''||!filter_var((string)($sourceItem['url']??''),FILTER_VALIDATE_URL)||!preg_match('~^https://~i',(string)$sourceItem['url'])) { $errors[]='cada fuente requiere nombre y URL https'; break; }
            }
            foreach(['imagen','image'] as $imageField) if (!empty($media[$imageField])&&(!filter_var((string)$media[$imageField],FILTER_VALIDATE_URL)||!preg_match('~^https://~i',(string)$media[$imageField]))) { $errors[]="media.{$imageField} debe usar una URL https"; break; }
            if (isset($media['relevancia'])&&(!is_numeric($media['relevancia'])||(int)$media['relevancia']<0||(int)$media['relevancia']>100)) $errors[]='media.relevancia debe ser un número entre 0 y 100';
        }
    }
    if ($errors) { fwrite(STDERR,'Entrada '.($index+1).' ('.(string)($p['id']??'?').'): '.implode('; ',$errors)."\n"); $bad++; continue; }
    try { $mediaJson=!empty($media)?json_encode($media,JSON_UNESCAPED_SLASHES|JSON_UNESCAPED_UNICODE|JSON_THROW_ON_ERROR):null; $stmt->execute([':id'=>$id,':date'=>$date,':type'=>$type,':location'=>($p['location']===''?null:$p['location']),':headline'=>$p['headline'],':body'=>$p['body'],':source'=>$p['source'],':status'=>$status,':media_json'=>$mediaJson]); $ok++; }
    catch(Throwable $e) { fwrite(STDERR,'Entrada '.($index+1)." ({$id}): error de escritura en base de datos.\n"); $bad++; }
}
fwrite(STDOUT,"Importadas/actualizadas: {$ok}; con error: {$bad}. No se eliminaron registros.\n"); exit($bad?1:0);
