SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS products (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(180) NOT NULL, slug VARCHAR(200) NOT NULL UNIQUE, category VARCHAR(60) NOT NULL,
 price DECIMAL(10,2) NOT NULL, price_from TINYINT(1) NOT NULL DEFAULT 0,
 description TEXT NOT NULL, notes TEXT NOT NULL, options TEXT NOT NULL, images LONGTEXT NOT NULL,
 active TINYINT(1) NOT NULL DEFAULT 1, featured TINYINT(1) NOT NULL DEFAULT 0,
 sort_order INT NOT NULL DEFAULT 0, source_page INT NULL,
 updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 INDEX idx_catalog(active,category,sort_order)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE IF NOT EXISTS admins (id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,email VARCHAR(190) NOT NULL UNIQUE,password_hash VARCHAR(255) NOT NULL) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE IF NOT EXISTS settings (`key` VARCHAR(60) PRIMARY KEY, `value` TEXT NOT NULL) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE IF NOT EXISTS extras (id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,name VARCHAR(180) NOT NULL,price DECIMAL(10,2) NOT NULL) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE IF NOT EXISTS login_attempts (ip_hash CHAR(64) PRIMARY KEY, attempts INT NOT NULL, window_start INT NOT NULL) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
START TRANSACTION;
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (1,'Mimo Café Individual com Balão','mimo-cafe-individual-com-balao','cafe-da-manha',165,0,'Balão metalizado sem escrita (verifique)
Croissant amanteigado (1)
Pão de queijo (2)
Torradas multigrão (2)
Mini bolinho Bauducco (1)
Suco integral 180 ml (1)
Cappuccino sachê (1)
Iogurte tipo grego (1)
Geleia de fruta 15 g (1)
Fruta da estação (1)
Salaminho italiano
Cartão para recado
Caixa preta papel duro 20x16 cm
Finalizada com saco celofane','Cor e formato do balão conforme disponibilidade do dia.','','["assets/img/mimo-cafe-individual-com-balao-1.webp", "assets/img/mimo-cafe-individual-com-balao-2.webp", "assets/img/mimo-cafe-individual-com-balao-3.webp", "assets/img/mimo-cafe-individual-com-balao-4.webp"]',1,0,1,4);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (2,'Cesta Café com Flor','cesta-cafe-com-flor','cafe-da-manha',198,1,'Vaso de flor tipo kalachoe
Delicioso bolo caseiro
Biscoitinho açucarado
Croissant amanteigado
Pão de queijo
Torradinhas
Waffle
Suco integral 180 ml
Cappuccino sachê
Iogurte
Geleia de fruta 15 g
Fruta da estação (1)
Cartão para recado
Bandeja MDF 30x20 cm
Finalizada com saco celofane','Cor da flor conforme disponibilidade do dia.','Montagem com Nutella 140 g — R$ 215,00','["assets/img/cesta-cafe-com-flor-1.webp", "assets/img/cesta-cafe-com-flor-2.webp", "assets/img/cesta-cafe-com-flor-3.webp"]',1,1,2,5);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (3,'Bandeja Café Encanto (P)','bandeja-cafe-encanto-p','cafe-da-manha',248,0,'Suco de uva tinto 300 ml (1)
Nutella 140 g (1)
Cappuccino (1)
Croissant (2)
Pães de queijo (4)
Pãozinho brioche (2)
Torradinhas finas
Mini bolinho (1)
Biscoito folhado (4)
Stroopwafel (1)
Uvas selecionadas
Geleia de frutas sachê 15 g (1)
Iogurte grego (1)
Pão de mel coração (1)
Flor de salame italiano
Cartão para recado
Bandeja redonda 25 cm
Finalizada com saco celofane','Ideal para 1 pessoa.','','["assets/img/bandeja-cafe-encanto-p-1.webp"]',1,1,3,6);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (4,'Bandeja Café Especial (M)','bandeja-cafe-especial-m','cafe-da-manha',269,0,'Suco integral 180 ml (2)
Iogurte tipo grego (1)
Drip Coffee (2)
Sanduíches de presunto e queijo (4)
Croissant (2)
Mini bolinho chocolate (1)
Pães de queijo (6)
Nutella 140 g (1)
Waffle (2)
Biscoitos açucarados (4)
Pão de mel (2)
Geleia de fruta sachê 15 g (2)
Torradas multigrão (6)
Flor de salame tipo italiano
Fruta da estação (1 tipo)
Cartão para recado
Bandeja MDF 32x28 cm
Finalizada com saco celofane','Ideal para até 2 pessoas.','','["assets/img/bandeja-cafe-especial-m-1.webp"]',1,0,4,7);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (5,'Bandeja Café Compartilhar (G)','bandeja-cafe-compartilhar-g','cafe-da-manha',357,0,'Suco de uva tinto 300 ml (2)
Drip coffee (2)
Cappuccino (2)
Croissant amanteigado (4)
Pães de queijo (6)
Pão de sal baguete (1)
Stroopwafel (2)
Waffles (2)
Queijo tipo brie fracionado
Flor de salame tipo italiano
Iogurte tipo grego (1)
Geleia de frutas sachê 15 g (3)
Biscoitos folhados (6)
Frutas da estação (2 tipos)
Nutella 140 g (1)
Macaron (2)
Cartão para recado
Bandeja MDF retangular 30x20 cm
Finalizada com saco celofane','Serve de 3 até 4 pessoas.','','["assets/img/bandeja-cafe-compartilhar-g-1.webp"]',1,1,5,8);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (6,'Cesta Café Mineira','cesta-cafe-mineira','cafe-da-manha',225,1,'Deliciosa broa de fubá
Drip coffee (café para coar sachê)
Suco de uva integral 300 ml
Pão de queijo porcão (4)
Queijo Minas frescal
Goiabada cascão
Salaminho italiano
Biscoitinho de polvilho ou nozes 80 g
Cartão para recado
Bandeja MDF 30x20 cm
Finalizada com saco celofane','','Canequinha esmaltada (adicional) — R$ 20,00
Montagem com café gourmet 250 g — R$ 245,00','["assets/img/cesta-cafe-mineira-1.webp", "assets/img/cesta-cafe-mineira-2.webp", "assets/img/cesta-cafe-mineira-3.webp"]',1,0,6,9);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (7,'Cesta Café Maternidade','cesta-cafe-maternidade','cafe-da-manha',249,0,'Delicioso bolo caseiro
Croissant amanteigado
Pão de queijo
Biscoito açucarado
Torradinhas multigrãos
Suco integral 180 ml
Iogurte
Cappuccino sachê
Geleia de frutas sachê 15 g
Fruta da estação
Balão metalizado sem escrita
Varal de 3 fotos para personalizar
Cartão para recado
Bandeja MDF 30x20 cm
Finalizada com saco celofane','Formato do balão conforme disponibilidade do dia.','','["assets/img/cesta-cafe-maternidade-1.webp", "assets/img/cesta-cafe-maternidade-2.webp", "assets/img/cesta-cafe-maternidade-3.webp", "assets/img/cesta-cafe-maternidade-4.webp", "assets/img/cesta-cafe-maternidade-5.webp"]',1,0,7,10);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (8,'Cesta Café Kids','cesta-cafe-kids','cafe-da-manha',219,0,'Biscoito recheado Passatempo (1)
Chips assado Fandangos (1)
Pão de queijo (4)
Suco Tial (1)
Toddynho (1)
Iogurte (1)
Chocolates (2)
Mini sanduíches presunto e queijo (3)
Bala tipo Fini (1)
Mini bolinho (1)
Balão metalizado sem escrita (verifique)
Cartão para recado
Box MDF 30x20 cm
Finalizada com saco celofane','Cor e formato do balão conforme disponibilidade do dia.','','["assets/img/cesta-cafe-kids-1.webp", "assets/img/cesta-cafe-kids-2.webp", "assets/img/cesta-cafe-kids-3.webp"]',1,0,8,11);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (9,'Cesta Café com Orquídea','cesta-cafe-com-orquidea','cafe-da-manha',365,0,'Vaso de orquídea
Delicioso bolinho caseiro
Pães de queijo
Pãozinho de fermentação natural
Mini tábua de salaminho italiano
Croissant amanteigado
Waffle
Biscoitos açucarados
Torradinhas multigrãos
Geleia de fruta sachê 15 g
Suco integral 180 ml (2)
Iogurte
Drip coffee
Frutas da estação (2 tipos)
Foto tipo polaroid (1)
Cartão para recado
Bandeja MDF 32x28 cm
Finalizada com saco celofane','Cor da flor conforme disponibilidade do dia.','','["assets/img/cesta-cafe-com-orquidea-1.webp", "assets/img/cesta-cafe-com-orquidea-2.webp", "assets/img/cesta-cafe-com-orquidea-3.webp", "assets/img/cesta-cafe-com-orquidea-4.webp"]',1,0,9,12);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (10,'Bandeja Brunch','bandeja-brunch','cafe-da-manha',457,0,'Croissant amanteigado G (1)
Pães de queijo (6)
Torradas finíssimas
Pão brioche (2)
Cookies chocolate (2)
Mini bolo chocolate (1)
Stroopwafel (2)
Iogurte grego (1)
Suco integral 300 ml (1)
Cappuccino (1)
Nozes e frutas secas
Geleia de fruta sachê 15 g (2)
Queijo tipo brie fracionado
Presunto de Parma
Salaminho italiano
Muçarela
Peito de peru
Macaron
Frutas frescas (3 tipos)
Cartão para recado
Bandeja MDF 32x28 cm
Finalizada com saco celofane','Ideal para até 2 pessoas.','','["assets/img/bandeja-brunch-1.webp"]',1,0,10,13);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (11,'Cesta Zero Lactose','cesta-zero-lactose','cafe-da-manha',225,0,'Suco integral 180 ml (1)
Iogurte (1)
Bebida proteica (1)
Brownie (2)
Torradas (porção)
Snack (1 tipo)
Salame tipo italiano
Geleia de fruta sachê 15 g (2)
Drip coffee (2)
Fruta da estação
Cartão para recado
Bandeja MDF 30x20 cm
Finalizada com saco celofane','Confirme ingredientes e restrições alimentares antes da encomenda.','Vaso de flor kalachoe (adicional) — R$ 45,00','["assets/img/cesta-zero-lactose-1.webp"]',1,0,11,14);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (12,'Cesta de Frutas','cesta-de-frutas','cafe-da-manha',245,0,'Mamão
Manga
Kiwi
Uvas
Goiaba
Ameixa
Maçã
Tangerina
Pera
Coco com iogurte
Barrinhas de cereal
Água de coco (2)
Cartão para recado
Bandeja MDF 30x20 cm
Finalizada com saco celofane','','','["assets/img/cesta-de-frutas-1.webp"]',1,0,12,14);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (13,'Cesta Proteica (Fitness)','cesta-proteica-fitness','cafe-da-manha',287,0,'Pasta de amendoim
Bebidas proteicas (3)
Brownies zero açúcar (3)
Barras de whey (2)
Docinhos proteicos (3)
Cartão para recado
Bandeja MDF 30x20 cm
Finalizada com saco celofane','','Foto tipo polaroid (adicional) — R$ 8,00 cada
Vaso de flor kalachoe (adicional) — R$ 45,00','["assets/img/cesta-proteica-fitness-1.webp"]',1,0,13,15);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (14,'Cesta Café Diet (Zero Açúcar)','cesta-cafe-diet-zero-acucar','cafe-da-manha',298,0,'Café gourmet 250 g
Brownie
Geleia de fruta
Fruta da estação
Chocolate barra
Pães de queijo
Água de coco ou suco integral
Caneca de porcelana
Queijo Minas frescal
Doce de paçoca
Cartão para recado
Bandeja MDF 30x20 cm
Finalizada com saco celofane','Confirme ingredientes e restrições alimentares antes da encomenda.','','["assets/img/cesta-cafe-diet-zero-acucar-1.webp"]',1,0,14,15);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (15,'Cesta Café Diet com Orquídea','cesta-cafe-diet-com-orquidea','cafe-da-manha',425,0,'Vaso de orquídea
Água de coco ou suco integral
Café gourmet 250 g
Caneca porcelana
Pão de queijo porcão
Brownie
Mini tábua de salaminho italiano
Queijo ricota ou Minas frescal
Geleia de frutas diet
Fruta da estação
Iogurte sem açúcar
Barra de chocolate sem açúcar
Cartão para recado
Bandeja MDF 32x28 cm
Finalizada com saco celofane','Cor da flor conforme disponibilidade do dia. Confirme ingredientes e restrições alimentares.','','["assets/img/cesta-cafe-diet-com-orquidea-1.webp", "assets/img/cesta-cafe-diet-com-orquidea-2.webp", "assets/img/cesta-cafe-diet-com-orquidea-3.webp"]',1,0,15,16);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (16,'Café Nobre – Família','cafe-nobre-familia','cafe-da-manha',445,0,'Pão ciabatta recheado
Pães de queijo
Croissants amanteigados
Waffles
Delicioso bolo caseiro
Pão baguete
Tábua de frios
Biscoitinhos finos
Patê de frango
Cappuccino (2 sachês)
Suco integral 180 ml (2)
Iogurte tipo grego (2)
Torradinhas integrais
Geleia de fruta
Fruta da estação (1 tipo)
Cartão para recado
Caixa MDF 32x28 cm
Finalizada com saco celofane','Ideal para até 4 pessoas.','','["assets/img/cafe-nobre-familia-1.webp"]',1,0,16,17);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (17,'Cesta de Chocolate I com Balão','cesta-de-chocolate-i-com-balao','cestas-de-chocolate',189,0,'Barras de chocolate
Biscoito recheado
Caixa de Bis
Bombons sortidos
Balão metalizado sem escrita (verifique)
Cartão para recado
Cesta MDF 30x20 cm
Finalizada com saco celofane','','','["assets/img/cesta-de-chocolate-i-com-balao-1.webp"]',1,0,17,19);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (18,'Cesta de Chocolate II','cesta-de-chocolate-ii','cestas-de-chocolate',249,0,'Caixa Ferrero Rocher com 8 unidades
Nutella 140 g
Barras de chocolate
Caixa de Bis
Bombons sortidos
Cartão para recado
Cesta MDF 30x20 cm
Finalizada com saco celofane','','Foto tipo polaroid (adicional) — R$ 8,00 cada','["assets/img/cesta-de-chocolate-ii-1.webp"]',1,0,18,19);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (19,'Chocolate com Flores','chocolate-com-flores','cestas-de-chocolate',265,0,'Vaso de flor tipo kalachoe
Caixa Ferrero Rocher com 4 unidades
Nutella 140 g
Barras de chocolate
Bombons sortidos
Caixa de Bis
Cartão para recado
Caixa MDF 30x20 cm
Embalada com saco celofane','','Foto tipo polaroid (adicional) — R$ 8,00 cada
Balão metalizado sem escrita (adicional) — R$ 25,00','["assets/img/chocolate-com-flores-1.webp"]',1,1,19,20);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (20,'Chocolate com Pelúcia','chocolate-com-pelucia','cestas-de-chocolate',290,0,'Pelúcia de coração 25 cm (frases)
Caixa Ferrero Rocher com 8 unidades
Nutella 140 g
Barras de chocolate
Bombons sortidos
Caixa de Bis
Cartão para recado
Caixa MDF 30x20 cm
Embalada com saco celofane','','Foto tipo polaroid (adicional) — R$ 8,00 cada
Balão metalizado sem escrita (adicional) — R$ 25,00','["assets/img/chocolate-com-pelucia-1.webp"]',1,0,20,21);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (21,'Box Luxo com Orquídea','box-luxo-com-orquidea','cestas-de-chocolate',480,0,'Vaso de orquídea
Barra Lindt (2)
Trufas Lindt – caixa P (1)
Barra Cacau Show (2)
Caixa de trufas Cacau Show
Cartão para recado
Box redondo 25 cm
Finalizada com saco celofane','','Chandon Baby (adicional) — R$ 70,00
Foto tipo polaroid (adicional) — R$ 8,00 cada','["assets/img/box-luxo-com-orquidea-1.webp"]',1,0,21,22);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (22,'Mimo Cerveja','mimo-cerveja','cervejas-e-petiscos',159,0,'Cerveja long neck Heineken/Stella/Corona (4)
Caixa Ferrero Rocher com 8 unidades (1)
Foto tipo polaroid (1)
Cartão para recado
Caixa preta papel duro 20 cm
Finalizada com saco celofane','','Balão metalizado sem escrita (adicional) — R$ 25,00','["assets/img/mimo-cerveja-1.webp"]',1,0,22,24);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (23,'Box Cerveja e Petisco','box-cerveja-e-petisco','cervejas-e-petiscos',245,0,'Cerveja 600 ml (2)
Cerveja lata (3)
Batata Pringles
Salaminho italiano
Torradinhas
Azeitonas verdes
Amendoins japoneses
Cartão para recado
Box redondo 25 cm
Finalizada com saco celofane','','','["assets/img/box-cerveja-e-petisco-1.webp"]',1,0,23,24);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (24,'Combo Long Neck','combo-long-neck','cervejas-e-petiscos',310,0,'Cervejas long neck Heineken/Stella/Corona (6)
Petisqueira (salaminho, queijo e amendoim)
Snacks (2 tipos)
Caixa Ferrero Rocher com 8 unidades
Cartão para recado
Caixa MDF 30x20 cm
Finalizada com saco celofane','','Foto tipo polaroid (adicional) — R$ 8,00 cada
Mini pelúcia coração (frases, adicional) — R$ 20,00','["assets/img/combo-long-neck-1.webp", "assets/img/combo-long-neck-2.webp", "assets/img/combo-long-neck-3.webp"]',1,0,24,25);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (25,'Box Happy Hour','box-happy-hour','cervejas-e-petiscos',478,0,'Cervejas 600 ml (2)
Long neck Heineken/Stella (2)
Conserva de legumes
Palmito
Queijo Minas frescal
Goiabada cascão
Caixa Ferrero Rocher com 8 unidades
Salaminho italiano
Copa lombo
Batata Pringles
Azeitonas
Amendoim japonês
Geleia de pimenta
Cartão para recado
Caixa MDF 32x28 cm','','','["assets/img/box-happy-hour-1.webp", "assets/img/box-happy-hour-2.webp", "assets/img/box-happy-hour-3.webp"]',1,0,25,26);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (26,'Flor Vinho e Petisco','flor-vinho-e-petisco','vinhos-e-petiscos',225,0,'Vinho tinto ou rosé 750 ml
Arranjo de flor kalachoe
Amendoim japonês
Salaminho italiano
Barra de chocolate
Cartão para recado
Caixa MDF 30x20 cm
Finalizada com saco celofane','','','["assets/img/flor-vinho-e-petisco-1.webp"]',1,0,26,28);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (27,'Box Gratidão','box-gratidao','vinhos-e-petiscos',290,0,'Vaso mini orquídea
Vinho tinto ou rosé 750 ml
Foto tipo polaroid
Ferrero Rocher com 8 unidades
Cartão para recado
Box redonda 25 cm
Finalizada com saco celofane','','','["assets/img/box-gratidao-1.webp"]',1,0,27,28);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (28,'Bandeja Celebrar','bandeja-celebrar','vinhos-e-petiscos',249,1,'Queijo brie fracionado
Queijo gorgonzola
Torradas temperadas
Biscoito medalhão de queijo
Salame italiano
Peito de peru
Waffle
Espetinho caprese
Geleia de frutas 15 g sachê
Fruta da estação
Amendoins japoneses
Cartão para recado
Bandeja redonda 25 cm
Finalizada com saco celofane','Ideal para até 2 pessoas. Pedido com mínimo de 48 horas de antecedência.','Com vinho tinto — R$ 309,00
Com espumante nacional — R$ 329,00
Com cerveja 600 ml (1) — R$ 274,00
Com suco integral 300 ml — R$ 269,00
Sem bebida — R$ 249,00','["assets/img/bandeja-celebrar-1.webp"]',1,1,28,29);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (29,'Platter Compartilhar','platter-compartilhar','vinhos-e-petiscos',475,1,'Queijo brie fracionado
Queijo gouda
Queijo prato
Presunto de Parma
Pães de fermentação natural
Mini pão francês (opcional)
Biscoito medalhão de queijo
Flor de salame italiano
Flor de peito de peru
Espetinho caprese
Patê de azeitonas
Frutas da estação (3 tipos)
Cartão para recado
Bandeja MDF 32 cm
Finalizada com saco celofane','Ideal para até 4 pessoas. Pedido com mínimo de 48 horas de antecedência.','Com vinho chileno — R$ 535,00
Com espumante nacional — R$ 550,00
Com cerveja 600 ml (1) — R$ 500,00
Com suco de uva integral 900 ml — R$ 495,00
Sem bebida — R$ 475,00','["assets/img/platter-compartilhar-1.webp"]',1,0,29,30);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (30,'Cesta Premium','cesta-premium','vinhos-e-petiscos',659,0,'Espumante Chandon Brut 750 ml (1)
Vinho tinto chileno 750 ml (1)
Caixa Ferrero Rocher com 8 unidades (1)
Queijo Minas frescal (1)
Batata Pringles (1)
Amendoins japoneses
Geleia de pimenta
Mini tábua de frios
Salame italiano
Azeitonas verdes
Palmito em conserva
Goiabada cascão
Cartão para recado
Caixa MDF 32x28 cm
Finalizada com saco celofane','','Opção com espumante nacional Salton 750 ml — R$ 568,00','["assets/img/cesta-premium-1.webp"]',1,1,30,31);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (31,'Cesta Sublime','cesta-sublime','vinhos-e-petiscos',729,0,'Arranjo de orquídea
Garrafas de vinho rosé e tinto (2)
Caixa Ferrero Rocher com 8 unidades
Snacks (2 tipos)
Pão ciabatta recheado
Tábua de frios
Petisqueira de amendoins
Mix nuts (castanhas)
Azeitona recheada
Geleia de frutas
Queijo tipo gorgonzola fracionado
Queijo tipo brie fracionado
Cartão para recado
Caixa MDF 32x28 cm
Finalizada com saco celofane','','','["assets/img/cesta-sublime-1.webp", "assets/img/cesta-sublime-2.webp"]',1,0,31,32);
INSERT IGNORE INTO products (`id`,`name`,`slug`,`category`,`price`,`price_from`,`description`,`notes`,`options`,`images`,`active`,`featured`,`sort_order`,`source_page`) VALUES (32,'Cesta Requinte','cesta-requinte','vinhos-e-petiscos',760,0,'Espumante Chandon Brut 750 ml (1)
Vinho tinto chileno 750 ml (1)
Caixa Ferrero Rocher com 12 unidades (1)
Peti Brie – Ile de France (1)
Queijo gorgonzola (1)
Amendoins japoneses
Geleia de pimenta
Copa lombo
Salame italiano
Azeitonas recheadas
Palmito em conserva
Goiabada cascão
Cartão para recado
Caixa MDF 32x28 cm
Finalizada com saco celofane','','','["assets/img/cesta-requinte-1.webp"]',1,0,32,33);
INSERT IGNORE INTO extras (id,name,price) VALUES (1,'Vasinho de flores (tipo kalachoe)',45);
INSERT IGNORE INTO extras (id,name,price) VALUES (2,'Vaso de orquídea (cor pode variar)',130);
INSERT IGNORE INTO extras (id,name,price) VALUES (3,'Foto tipo polaroid (unidade)',8);
INSERT IGNORE INTO extras (id,name,price) VALUES (4,'Balão metalizado (sem escrita)',25);
INSERT IGNORE INTO extras (id,name,price) VALUES (5,'Mini pelúcia coração (frases)',20);
INSERT IGNORE INTO extras (id,name,price) VALUES (6,'Pelúcia coração 20 cm (frases)',60);
INSERT IGNORE INTO extras (id,name,price) VALUES (7,'Canequinha esmaltada',20);
INSERT IGNORE INTO extras (id,name,price) VALUES (8,'Caneca porcelana lisa',40);
INSERT IGNORE INTO extras (id,name,price) VALUES (9,'Vinho tinto / rosé (a partir de)',65);
INSERT IGNORE INTO extras (id,name,price) VALUES (10,'Cerveja tipo long neck',20);
INSERT IGNORE INTO extras (id,name,price) VALUES (11,'Cerveja artesanal 600 ml',35);
INSERT IGNORE INTO extras (id,name,price) VALUES (12,'Espumante nacional Salton 750 ml',89);
INSERT IGNORE INTO extras (id,name,price) VALUES (13,'Espumante Chandon 750 ml',190);
INSERT IGNORE INTO extras (id,name,price) VALUES (14,'Mini espumante nacional 187 ml',30);
INSERT IGNORE INTO extras (id,name,price) VALUES (15,'Nutella 140 g',25);
INSERT IGNORE INTO extras (id,name,price) VALUES (16,'Caixa Ferrero Rocher c/4 unid.',25);
INSERT IGNORE INTO extras (id,name,price) VALUES (17,'Caixa Ferrero Rocher c/8 unid.',25);
INSERT IGNORE INTO extras (id,name,price) VALUES (18,'Salaminho italiano',25);
COMMIT;
