<?php
require __DIR__.'/app/bootstrap.php';
$path=rtrim(parse_url($_SERVER['REQUEST_URI'],PHP_URL_PATH)??'/','/')?:'/';
$all=products();$set=settings();$p=null;$cat=null;$q=trim(is_string($_GET['q']??null)?$_GET['q']:'');$q=substr($q,0,200);
if($path==='/robots.txt'){header('Content-Type: text/plain; charset=utf-8');echo "User-agent: *\nDisallow: /admin/\nDisallow: /app/\nSitemap: $base/sitemap.xml\n";exit;}
if($path==='/sitemap.xml'){header('Content-Type: application/xml; charset=utf-8');echo '<?xml version="1.0" encoding="UTF-8"?><urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">';foreach(array_merge(['/','/catalogo','/sobre-nos','/pagamentos-e-entregas','/contato','/adicionais'],array_map(fn($k)=>'/'.$k,array_keys(CATS)),array_map(fn($x)=>'/produto/'.$x['slug'],$all)) as $u)echo '<url><loc>'.e($base.$u).'</loc></url>';echo '</urlset>';exit;}
if(str_starts_with($path,'/produto/'))foreach($all as $x)if($path==='/produto/'.$x['slug']){$p=$x;break;}
if(isset(CATS[ltrim($path,'/')]))$cat=ltrim($path,'/');
$home=$path==='/';$catalog=$path==='/catalogo'||$cat!==null;
$pages=['/sobre-nos'=>'Sobre nós','/pagamentos-e-entregas'=>'Pagamentos e entregas','/contato'=>'Contato','/adicionais'=>'ITENS ADICIONAIS','/privacidade'=>'Privacidade'];
$notFound=!($home||$catalog||$p||isset($pages[$path]));if($notFound)http_response_code(404);
$title=$p?$p['name']:($cat?CATS[$cat]:($home?'Cestas de café da manhã e presentes em Belo Horizonte':($pages[$path]??($catalog?'Catálogo de cestas e presentes':'Página não encontrada'))));
$desc=$p?($p['name'].' em Belo Horizonte. '.($p['price_from']?'A partir de ':'').money($p['price']).'. '.implode(', ',array_slice(lines($p['description']),0,5)).'. Encomende pelo WhatsApp.'):'Cestas de café da manhã, chocolates, boxes e presentes artesanais em Belo Horizonte e região. Conheça o catálogo Degustarte BH e encomende pelo WhatsApp.';
$canonical=$base.$path;$og=$base.($p?img($p):'/assets/img/brunch02.jpeg');$preview=$p&&isset($_GET['preview']);if($preview)$desc='Pré-visualização do produto '.$p['name'].'. '.$desc;
$filtered=array_values(array_filter($all,fn($x)=>(!$cat||$x['category']===$cat)&&(!$q||str_contains(slugify($x['name'].' '.$x['description']),slugify($q)))));
$sort=is_string($_GET['ordem']??null)?$_GET['ordem']:'';if($sort==='menor')usort($filtered,fn($a,$b)=>$a['price']<=>$b['price']);if($sort==='maior')usort($filtered,fn($a,$b)=>$b['price']<=>$a['price']);
$org=['@context'=>'https://schema.org','@type'=>'LocalBusiness','@id'=>$base.'/#empresa','name'=>'Degustarte BH','url'=>$base,'image'=>$base.'/assets/img/logo.webp','telephone'=>'+55 31 99332-1520','address'=>['@type'=>'PostalAddress','streetAddress'=>'Rua Clarice Lispector, 81 – São João Batista','addressLocality'=>'Belo Horizonte','addressRegion'=>'MG','addressCountry'=>'BR'],'areaServed'=>'Belo Horizonte e região','sameAs'=>['https://www.instagram.com/degustartebh/']];
?><!doctype html><html lang="pt-BR"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title><?=e($title)?> | Degustarte BH</title><meta name="description" content="<?=e($desc)?>"><meta name="robots" content="<?=$notFound||$preview||$q||$sort?'noindex,follow':'index,follow'?>"><link rel="canonical" href="<?=e($canonical)?>"><meta property="og:type" content="<?=$p?'product':'website'?>"><meta property="og:locale" content="pt_BR"><meta property="og:site_name" content="Degustarte BH"><meta property="og:title" content="<?=e($title)?>"><meta property="og:description" content="<?=e($desc)?>"><meta property="og:image" content="<?=e($og)?>"><meta property="og:url" content="<?=e($canonical)?>"><meta name="twitter:card" content="summary_large_image"><meta name="theme-color" content="#682a35"><link rel="icon" href="/assets/img/logo.webp"><link rel="stylesheet" href="/assets/style.css?v=3"><link rel="stylesheet" href="/assets/catalogo-v2.css?v=2"><script type="application/ld+json"><?=jsonld($org)?></script><?php if($p):$schema=['@context'=>'https://schema.org','@type'=>'Product','name'=>$p['name'],'description'=>implode(', ',lines($p['description'])),'image'=>array_map(fn($i)=>$base.'/'.$i,gallery($p)),'brand'=>['@type'=>'Brand','name'=>'Degustarte BH'],'url'=>$canonical];if(!$p['price_from'])$schema['offers']=['@type'=>'Offer','priceCurrency'=>'BRL','price'=>(string)$p['price'],'url'=>$canonical];?><script type="application/ld+json"><?=jsonld($schema)?></script><?php endif;?><script defer src="/assets/site.js?v=3"></script></head><body>
<a class="skip" href="#main">Pular para conteúdo</a><div class="topline">Feito com carinho em Belo Horizonte <span>·</span> Entregas em BH e região</div>
<header class="header"><div class="nav wrap"><a class="brand" href="/" aria-label="Degustarte BH — início"><img src="/assets/img/logo.webp" width="55" height="55" alt=""><span>Degustarte<small>CESTAS, BOX E PRESENTES</small></span></a><button class="menu-btn" type="button" aria-controls="menu" aria-expanded="false">Menu ☰</button><nav id="menu" aria-label="Principal">

    <a href="/">Início</a>

    <a href="/catalogo">Catálogo</a>

    <details class="nav-dropdown">

        <summary>Categorias</summary>

        <div class="nav-dropdown-content">

            <?php foreach(CATS as $slug => $label): ?>

                <a href="/<?=e($slug)?>">
                    <?=e($label)?>
                </a>

            <?php endforeach; ?>

        </div>

    </details>

    <a href="/sobre-nos">Sobre nós</a>

    <a href="/pagamentos-e-entregas">Entregas</a>

    <a href="/contato">Contato</a>

</nav><a class="button small nav-cta" href="<?=e(wa())?>" target="_blank" rel="noopener">Encomendar ↗</a></div></header>
<main id="main">
<?php if($home):?>
<section class="hero wrap"><div class="hero-copy"><div class="eyebrow line">ATELIÊ DE PRESENTES · BH</div><h1>Presentes que<br>fazem o coração<br><em>sorrir.</em></h1><p>Cestas e boxes autorais, preparados com delicadeza para transformar pequenos gestos em grandes memórias.</p><div class="actions"><a class="button" href="/catalogo">Explore o catálogo ↗</a><a class="text-link" href="<?=e(wa())?>">Fale com nosso ateliê</a></div><div class="hero-foot">AFETO EM CADA DETALHE <span>✦</span> EDIÇÃO 2027</div></div><div class="hero-visual"><img fetchpriority="high" src="/assets/img/brunch02.jpeg" alt="Bandeja de café com pães artesanais, frutas e laço dourado" width="850" height="1050"><div class="hero-stamp">Feito<br><i>para</i><br>encantar</div></div></section>
<section class="promise"><div class="wrap promise-grid"><div><span>✦</span> Montagem artesanal</div><div><span>♡</span>Amor em forma de presente</div><div><span>⌖</span> Entregas em BH e região</div></div></section>
<section class="wrap section"><div class="section-head"><div><div class="eyebrow">ENCONTRE O PRESENTE IDEAL</div><h2>Um carinho para cada ocasião.</h2></div><a class="text-link" href="/catalogo">Ver todos os produtos ↗</a></div><div class="category-grid"><?php foreach(CATS as $k=>$label):?><a class="category" href="/<?=e($k)?>"><img loading="lazy" src="/assets/img/<?=e(CAT_IMAGES[$k])?>" alt="<?=e($label)?>" width="450" height="450"><div><h3><?=e($label)?></h3><span>Explorar coleção ↗</span></div></a><?php endforeach;?></div></section>
<section class="wrap section featured"><div class="section-head"><div><div class="eyebrow">ESCOLHAS DO ATELIÊ</div><h2>Detalhes que encantam.</h2></div><a class="text-link" href="/catalogo">Catálogo completo ↗</a></div><div class="product-grid"><?php foreach(array_slice(array_values(array_filter($all,fn($x)=>$x['featured'])),0,6) as $x)card($x);?></div></section>
<!-- <section class="story"><div class="wrap story-grid"><img loading="lazy" src="/assets/img/cesta-cafe-com-flor-1.webp" width="600" height="600" alt="Cesta de café com arranjo de flores"><div><div class="eyebrow">NOSSO ATELIÊ</div><h2>O presente é mais do que a cesta.</h2><p>É uma maneira de estar perto, agradecer, celebrar e demonstrar carinho. A Degustarte cria presentes autorais, bem ornamentados e com produtos selecionados.</p><a class="button outline" href="/sobre-nos">Conheça a Degustarte</a></div></div></section> -->
<section class="wrap section social social-v2" id="avaliacoes">

    <div class="eyebrow"><h2>QUEM RECEBE, SENTE!</h2></div>

    <p>Conheça as experiências de quem já presenteou
       com a Degustarte.</p>

    <?php if (!empty($set['reviews_id'])): ?>

        <div class="elfsight-app-<?=e($set['reviews_id'])?>"
             data-elfsight-app-lazy>
        </div>

    <?php endif; ?>

    <a class="button outline"
       href="https://www.google.com/maps/search/?api=1&amp;query=Degustarte%20BH"
       target="_blank"
       rel="noopener">
        Encontrar no Google ↗
    </a>

</section>
<!-- <section class="wrap section social social-v2" id="instagram">
<div class="eyebrow">ACOMPANHE NOSSO DIA A DIA</div><p><a class="text-link" href="https://www.instagram.com/degustartebh/" target="_blank" rel="noopener">@degustartebh ↗</a></p>
<?php if(!empty($set['instagram_id'])):?>
<div class="social-widget" data-social-widget><div class="widget-placeholder" data-widget-placeholder><p>Veja as publicações recentes do nosso Instagram.</p><button type="button" class="button small" data-load-widgets>Exibir feed do Instagram</button><p class="muted" data-widget-status role="status">Ao ativar, serão carregadas as integrações externas configuradas (Google e/ou Instagram) pela Elfsight.</p></div><div class="elfsight-app-<?=e($set['instagram_id'])?>" data-elfsight-app-lazy></div></div>
<?php else:?><div class="insta-grid"><?php foreach(array_slice($all,1,4) as $x):?><a href="https://www.instagram.com/degustartebh/" target="_blank" rel="noopener"><img loading="lazy" src="<?=e(img($x))?>" alt="<?=e($x['name'])?>"></a><?php endforeach;?></div><p class="muted">Seleção de fotos do catálogo.</p><?php endif;?>
<a class="button outline" href="https://www.instagram.com/degustartebh/" target="_blank" rel="noopener">Seguir no Instagram ↗</a></section> -->
<section class="wrap section social social-v2" id="instagram">

    <?php if (!empty($set['instagram_id'])): ?>

        <div class="elfsight-app-<?=e($set['instagram_id'])?>"
             data-elfsight-app-lazy>
        </div>

    <?php endif; ?>

</section>
<?php elseif($catalog):?>
<section class="page-intro wrap"><div class="eyebrow">COLEÇÃO 2027</div><h1><?=e($cat?CATS[$cat]:'CATÁLOGO DE PRESENTES')?></h1><p>Escolha um presente especial.</p></section><section class="wrap section catalog"><div class="filters"><a class="chip <?=$cat===null?'selected':''?>" href="/catalogo">TODOS</a><?php foreach(CATS as $k=>$v):?><a class="chip <?=$cat===$k?'selected':''?>" href="/<?=e($k)?>"><?=e($v)?></a><?php endforeach;?><a class="chip" href="/adicionais">ADICIONAIS</a></div><form class="searchbar" action="<?=e($path)?>" method="get"><label class="search-field"><span>Buscar produto</span><input name="q" type="search" placeholder="Ex.: cesta com flor" value="<?=e($q)?>"></label><label><span>Ordenar por</span><select name="ordem"><option value="">Ordem do catálogo</option><option value="menor" <?=$sort==='menor'?'selected':''?>>Menor preço</option><option value="maior" <?=$sort==='maior'?'selected':''?>>Maior preço</option></select></label><button class="button small">Buscar</button></form><p class="muted"><?=count($filtered)?> produto(s)</p><div class="product-grid"><?php foreach($filtered as $x)card($x);?></div><?php if(!$filtered):?><p>Nenhum presente encontrado. <a href="/catalogo">Ver todo o catálogo.</a></p><?php endif;?></section>
<?php elseif($p):$gallery=gallery($p);?>
<section class="wrap detail section"><nav class="breadcrumb" aria-label="Localização"><a href="/">Início</a> / <a href="/<?=e($p['category'])?>"><?=e(CATS[$p['category']])?></a> / <?=e($p['name'])?></nav><div class="detail-grid"><div><img id="main-photo" class="detail-photo" fetchpriority="high" src="<?=e(img($p))?>" alt="<?=e($p['name'])?>" width="800" height="800"><?php if(count($gallery)>1):?><div class="thumbs"><?php foreach($gallery as $i=>$g):?><button type="button" class="thumb" data-photo="/<?=e($g)?>" aria-label="Ver foto <?=$i+1?>" aria-pressed="<?=$i===0?'true':'false'?>"><img loading="lazy" src="/<?=e($g)?>" alt="Foto <?=$i+1?> de <?=e($p['name'])?>" width="90" height="90"></button><?php endforeach;?></div><?php endif;?></div><div><div class="eyebrow"><?=e(CATS[$p['category']])?></div><h1><?=e($p['name'])?></h1><p class="price detail-price"><?=$p['price_from']?'A partir de ':''?><?=money($p['price'])?></p><p class="muted">Taxa de entrega calculada conforme a região.</p><?php if($p['notes']):?><p class="note"><?=e($p['notes'])?></p><?php endif;?><a class="button" href="<?=e(wa('Olá! Gostaria de encomendar: '.$p['name'].' ('.$base.$path.'). Podemos verificar disponibilidade e entrega?'))?>" target="_blank" rel="noopener">Encomendar pelo WhatsApp ↗</a><h2 class="subhead">O que vem no presente</h2><ul class="contents"><?php foreach(lines($p['description']) as $l):?><li><?=e($l)?></li><?php endforeach;?></ul><?php if($p['options']):?><h2 class="subhead">Opções e adicionais</h2><ul class="contents"><?php foreach(lines($p['options']) as $l):?><li><?=e($l)?></li><?php endforeach;?></ul><?php endif;?><p class="muted">Fotos do catálogo; confirme disponibilidade, composição e personalização com o ateliê. Bebidas alcoólicas somente para maiores de 18 anos.</p><a class="text-link" href="/adicionais">Ver todos os adicionais ↗</a></div></div></section><section class="wrap section"><div class="section-head"><h2>Você também pode gostar</h2></div><div class="product-grid"><?php foreach(array_slice(array_values(array_filter($all,fn($x)=>$x['category']===$p['category']&&$x['id']!=$p['id'])),0,3) as $x)card($x);?></div></section>
<?php elseif($path==='/adicionais'):?><section class="wrap page-intro"><div class="eyebrow">PERSONALIZE SEU PRESENTE</div><h1>ITENS ADICIONAIS</h1><p>Consulte o ateliê para incluir itens na sua cesta.</p></section><section class="wrap section narrow"><div class="extra-list"><?php foreach(extras() as $x):?><div><span><?=e($x['name'])?></span><strong><?=money($x['price'])?></strong></div><?php endforeach;?></div><p>Itens sujeitos à disponibilidade. Bebidas alcoólicas somente para maiores de 18 anos.</p><a class="button" href="<?=e(wa('Olá! Gostaria de personalizar uma cesta com adicionais.'))?>">Consultar disponibilidade</a></section>
<?php elseif($path==='/pagamentos-e-entregas'):?>

<section class="wrap page-intro">
    <div class="eyebrow"><h2>INFORMAÇÕES IMPORTANTES</h2></div>
</section>

<section class="wrap section">

    <div class="payment-delivery-grid">

        <!-- PAGAMENTO -->
        <div class="payment-column">

            <h2>PAGAMENTO</h2>

            <h3>
                PIX – Pagamento integral no ato do pedido.
            </h3>

            <p>
                SEU PEDIDO SÓ É CONFIRMADO APÓS O PAGAMENTO
                INTEGRAL E ENVIO DO COMPROVANTE.
            </p>

        </div>

        <!-- ENTREGAS -->
        <div class="delivery-column">

            <h2>ENTREGAS</h2>

            <ul>
                <li>
                    A taxa de entrega é calculada de acordo 
                    com a região (VERIFIQUE).
                </li>

                <li>
                    Retirada em nosso ateliê, no bairro 
                    São João Batista/BH, previamente agendada.
                </li>

                <li>
                    Despachamos via aplicativo de entregas
                    (solicitado pelo cliente).
                </li>
            </ul>

        </div>

    </div>

</section>

<?php elseif($path==='/sobre-nos'):?>

<section class="wrap page-intro">
    <div class="eyebrow">CONHEÇA NOSSA HISTÓRIA</div>
    <h1>Sobre nós</h1>
    <p>Transformamos carinho em presentes especiais.</p>
</section>

<section class="wrap section story-grid">

    <img src="/assets/img/chefa.png"
     class="foto-chefa"
     alt="Responsável pelo ateliê Degustarte BH">

    <div class="prose">

        <h2>Presentear é uma forma de carinho.</h2>

        <p>
            Desenvolvida por M° Cecília, a DEGUSTARTE BH é especializada na elaboração e montagem de cestas e box personalizados para todas as ocasiões.
            O projeto surgiu com a necessidade de explorar e diversificar esse nicho de mercado personalíssimo para pessoas que prezam por qualidade, bom gosto e sofisticação.
            A proposta principal é entregar cestas e box's bem ornamentados, com muita delicadeza e produtos de qualidade.
            Nossa missão é levar amor, carinho e sorrisos em forma de presentes.
        </p>

        <p>
            Nosso ateliê é especializado na elaboração de cestas, 
            boxes e presentes personalizados, cuidadosamente 
            preparados para diferentes ocasiões.
        </p>

        <h3>Nosso propósito</h3>

        <p>
            Mais do que reunir produtos em uma cesta, queremos 
            proporcionar experiências. Cada composição é pensada 
            com cuidado, desde a seleção dos produtos até os 
            detalhes da apresentação.
        </p>

        <h3>Nossa essência</h3>

        <p>
            Presentes autorais, ingredientes selecionados, 
            delicadeza e atenção aos detalhes fazem parte 
            da identidade da Degustarte.
        </p>

        <a class="button" href="/catalogo">
            Conheça nossas criações ↗
        </a>

    </div>

</section>

<?php elseif($path==='/contato'):?>

<section class="wrap page-intro">
    <div class="eyebrow">ESTAMOS AQUI PARA VOCÊ</div>
    <h1>Contato</h1>
    <p>Vamos preparar algo especial juntos?</p>
</section>

<section class="wrap section prose narrow contact-content">

    <h2>Fale conosco pelo WhatsApp</h2>

<p>(31) 99332-1520</p>

<a class="button whatsapp-button"
   href="<?=e(wa())?>"
   target="_blank"
   rel="noopener noreferrer">

    <svg xmlns="http://www.w3.org/2000/svg"
         width="22"
         height="22"
         viewBox="0 0 24 24"
         fill="currentColor"
         aria-hidden="true">
        <path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967
        -.273-.099-.471-.148-.67.15-.197.297-.767.966-.94
        1.164-.173.199-.347.223-.644.075-.297-.15-1.255
        -.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059
        -.173-.297-.018-.458.13-.606.134-.133.298-.347
        .446-.52.149-.174.198-.298.298-.497.099-.198
        .05-.372-.025-.521-.075-.149-.669-1.612-.916
        -2.207-.242-.579-.487-.5-.669-.51-.173-.008
        -.371-.01-.57-.01-.198 0-.52.074-.792.372
        -.272.297-1.04 1.016-1.04 2.479s1.065 2.876
        1.213 3.074c.149.198 2.095 3.2 5.076 4.487
        .709.306 1.262.489 1.693.626.712.226 1.36
        .194 1.871.118.571-.085 1.758-.719 2.006
        -1.413.248-.694.248-1.289.173-1.413
        -.074-.124-.272-.198-.57-.347M12.04 21.5
        h-.004a9.87 9.87 0 01-5.031-1.377l-.361
        -.214-3.741.982.998-3.648-.235-.374
        a9.86 9.86 0 01-1.51-5.253c.001-5.45
        4.435-9.884 9.888-9.884a9.82 9.82 0 016.988
        2.9 9.825 9.825 0 012.893 6.994c-.003
        5.45-4.437 9.884-9.885 9.884M20.452 3.48
        A11.815 11.815 0 0012.036 0C5.478 0
        .141 5.337.138 11.896c0 2.096.547 4.142
        1.588 5.945L.038 24l6.305-1.654a11.9
        11.9 0 005.688 1.448h.005c6.557 0
        11.895-5.337 11.898-11.897a11.821
        11.821 0 00-3.482-8.417"/>
    </svg>

    Iniciar conversa ↗

</a>
<br>
<br>
    <h3>Nosso ateliê</h3>

    <p>
        Rua Clarice Lispector, 81<br>
        São João Batista<br>
        Belo Horizonte — MG
    </p>

    <p>
        Retirada de encomendas mediante agendamento prévio.
    </p>
    <a class="button outline"
       href="/pagamentos-e-entregas">
        Informações sobre pagamentos e entregas ↗
    </a>

</section>
<?php elseif($path==='/privacidade'):?><section class="wrap section prose narrow"><h1>Privacidade</h1><p>O catálogo pode ser consultado sem cadastro. Ao entrar em contato pelo WhatsApp, você é direcionado a um serviço externo. O administrador utiliza cookies essenciais de sessão para acesso ao painel.</p><p>Os widgets de avaliações e Instagram, quando ativados pelo visitante, podem carregar recursos de terceiros (Elfsight e respectivas plataformas). Consulte as políticas desses serviços. Para questões sobre dados pessoais, fale com a Degustarte pelo WhatsApp.</p></section>
<?php else:?><section class="wrap section"><h1>Página não encontrada</h1><a class="button" href="/catalogo">Voltar ao catálogo</a></section><?php endif;?>
</main><footer><div class="wrap footer-grid"><div><a class="brand" href="/"><img src="/assets/img/logo.webp" width="55" height="55" alt=""><span>Degustarte<small>CESTAS, BOX E PRESENTES</small></span></a><p>Levando amor e sorrisos através dos nossos presentes.</p></div><div><h3>Explore</h3><a href="/catalogo">Catálogo</a><a href="/adicionais">Adicionais</a><a href="/pagamentos-e-entregas">Pagamentos e entregas</a><a href="/sobre-nos">Sobre nós</a></div><div><h3>Converse com a gente</h3><a href="<?=e(wa())?>">(31) 99332-1520</a><a href="https://www.instagram.com/degustartebh/">@degustartebh</a><p>Belo Horizonte · MG</p></div></div><div class="wrap footer-end"><span>© <?=date('Y')?> Degustarte BH</span><a href="/privacidade">Privacidade</a></div></footer><a class="whatsapp" href="<?=e(wa())?>" target="_blank" rel="noopener" aria-label="Converse pelo WhatsApp"><svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><path d="M20 11.5a8 8 0 0 1-12 7l-4 1 1-4a8 8 0 1 1 15-4Z"/><path d="M9 8c-2 2 2 6 4 7s3-1 2-2l-2-1-1 1-2-2 1-1-1-2Z"/></svg><span>WhatsApp</span></a>
</body>
<?php if ($home && !empty($set['reviews_id'])): ?>
    <script src="https://elfsightcdn.com/platform.js" async></script>
<?php endif; ?></html>
