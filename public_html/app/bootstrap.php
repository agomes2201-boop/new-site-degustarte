<?php
declare(strict_types=1);
const CATS=['cafe-da-manha'=>'Café da manhã e tarde','cestas-de-chocolate'=>'Chocolates','cervejas-e-petiscos'=>'Cervejas e petiscos','vinhos-e-petiscos'=>'Vinhos e espumantes'];
const CAT_IMAGES=['cafe-da-manha'=>'bandeja-cafe-compartilhar-g-1.webp','cestas-de-chocolate'=>'chocolate-com-flores-1.webp','cervejas-e-petiscos'=>'box-happy-hour-1.webp','vinhos-e-petiscos'=>'cesta-premium-1.webp'];
const PHONE='5531993321520';
$config=is_file(__DIR__.'/config.php')? require __DIR__.'/config.php':null;
$preview=$config===null; $db=null;
if(!$preview){try{$db=new PDO('mysql:host='.$config['db_host'].';dbname='.$config['db_name'].';charset=utf8mb4',$config['db_user'],$config['db_pass'],[PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION,PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC,PDO::ATTR_EMULATE_PREPARES=>false]);}catch(Throwable $e){error_log($e->getMessage());http_response_code(503);exit('Catálogo temporariamente indisponível. Verifique a configuração do banco.');}}
$base=rtrim($config['site_url']??'https://degustartebh.com.br','/');
function e(mixed $s):string{return htmlspecialchars((string)$s,ENT_QUOTES|ENT_SUBSTITUTE,'UTF-8');}
function money(mixed $p):string{return 'R$ '.number_format((float)$p,2,',','.');}
function wa(string $msg='Olá! Gostaria de conhecer as opções da Degustarte.'):string{return 'https://wa.me/'.PHONE.'?text='.rawurlencode($msg);}
function slugify(string $s):string{$s=iconv('UTF-8','ASCII//TRANSLIT//IGNORE',$s)?:$s;return trim(preg_replace('/[^a-z0-9]+/','-',strtolower($s)),'-');}
function gallery(array $p):array{$g=is_array($p['images'])?$p['images']:json_decode($p['images'],true);return is_array($g)?array_values(array_filter($g,fn($v)=>is_string($v)&&preg_match('~^(assets/img|uploads)/[a-zA-Z0-9_-]+\.(webp|png|jpe?g)$~D',$v))):[];}
function img(array $p):string{return '/'.(gallery($p)[0]??'assets/img/logo.webp');}
function products(bool $all=false):array{global $db;if(!$db){$a=json_decode(file_get_contents(__DIR__.'/seed.json'),true)['products'];return $all?$a:array_values(array_filter($a,fn($p)=>$p['active']));}return $db->query('SELECT * FROM products '.($all?'':'WHERE active=1').' ORDER BY sort_order,id')->fetchAll();}
function extras():array{global $db;return $db?$db->query('SELECT name,price FROM extras ORDER BY id')->fetchAll():array_map(fn($x)=>['name'=>$x[0],'price'=>$x[1]],json_decode(file_get_contents(__DIR__.'/seed.json'),true)['extras']);}
function settings():array{global $db;return $db?$db->query('SELECT `key`,`value` FROM settings')->fetchAll(PDO::FETCH_KEY_PAIR):[];}
function lines(string $s):array{return array_values(array_filter(array_map('trim',preg_split('/\R/u',$s)?:[])));}
function jsonld(array $a):string{return json_encode($a,JSON_UNESCAPED_UNICODE|JSON_UNESCAPED_SLASHES|JSON_HEX_TAG|JSON_HEX_AMP|JSON_HEX_APOS|JSON_HEX_QUOT);}
function card(array $p):void{?>
<article class="product-card"><a class="product-image" href="/produto/<?=e($p['slug'])?>"><img loading="lazy" decoding="async" src="<?=e(img($p))?>" alt="<?=e($p['name'])?> — Degustarte BH" width="600" height="600"></a><div class="product-body"><span class="eyebrow"><?=e(CATS[$p['category']]??'Presentes')?></span><h3><a href="/produto/<?=e($p['slug'])?>"><?=e($p['name'])?></a></h3><div class="product-bottom"><p class="price"><?php if($p['price_from']):?><small>A partir de</small><?php endif;?><?=money($p['price'])?></p><a class="circle-link" href="/produto/<?=e($p['slug'])?>" aria-label="Ver detalhes de <?=e($p['name'])?>">↗</a></div></div></article>
<?php }
