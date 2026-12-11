<?php
require dirname(__DIR__).'/app/bootstrap.php';
$repo=new Feis\Repositories\PostRepository(feis_db()); $posts=$repo->page('intercept',isset($_GET['cursor'])?(string)$_GET['cursor']:null,10); feis_header('Sibelleaks','leaks',$posts); feis_footer();
