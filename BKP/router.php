<?php
// Apenas para pré-visualização local: php -S 127.0.0.1:8080 -t public_html router.php
$path=parse_url($_SERVER['REQUEST_URI'],PHP_URL_PATH);
if(preg_match('~^/app(?:/|$)|/\.~',$path)){http_response_code(403);exit;}
if($path==='/admin'||$path==='/admin/'){require __DIR__.'/public_html/admin/index.php';return true;}
if($path!=='/'&&is_file(__DIR__.'/public_html'.$path))return false;
require __DIR__.'/public_html/index.php';
