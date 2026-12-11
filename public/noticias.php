<?php
require dirname(__DIR__).'/app/bootstrap.php';
$repo=new Feis\Repositories\PostRepository(feis_db()); $posts=$repo->page('news',isset($_GET['cursor'])?(string)$_GET['cursor']:null,10); feis_header('Noticias','news',$posts); feis_footer();
