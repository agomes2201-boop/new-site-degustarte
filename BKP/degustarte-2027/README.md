# Degustarte BH — Catálogo 2027 | v1.0

Projeto PHP 8.3+ / MySQL ou MariaDB, HTML semântico, CSS responsivo e JavaScript nativo. Não exige Node.js, Composer, VPS ou serviços pagos adicionais para o catálogo. As integrações externas dependem de contas/widgets próprios.

## Estrutura

- `public_html/`: arquivos a serem publicados (inclui `.htaccess` e subpastas ocultas de configuração do Apache/LiteSpeed).
- `database/catalogo.sql`: esquema e carga inicial de 32 produtos, 18 adicionais, tabelas administrativas e configurações.
- `public_html/assets/img/`: 55 fotos originais extraídas do PDF e convertidas para WebP, além do logotipo.
- `router.php`: somente para executar localmente; não publicar.

## Pré-visualizar localmente, sem banco

Instale PHP 8.3 ou superior. No terminal, entre na raiz do projeto e execute:

```sh
php -S 127.0.0.1:8080 -t public_html router.php
```

Abra `http://127.0.0.1:8080/`. O modo demonstração lê a carga JSON, é somente leitura, sinaliza noindex e desativa o CRUD. O painel ficará disponível após configurar MySQL. O servidor embutido não deve ser usado em produção.

## Instalação na Hostinger

1. Faça backup dos arquivos e do banco do site antigo. Recomenda-se testar em subdomínio antes de substituir a versão atual. Se o site antigo usa o Website Builder, configure uma hospedagem PHP convencional e valide a troca do domínio no hPanel; não é possível simplesmente inserir estes arquivos no editor do Builder.
2. Em **Sites > Gerenciar > Configuração PHP**, selecione PHP 8.4 (ou 8.3+ atualizado). Verifique extensões `pdo_mysql`, `fileinfo`, `iconv`, `session` e uploads. Habilite HTTPS/SSL.
3. Em **Bancos de dados MySQL**, crie um banco novo e usuário com senha forte. Não use o banco de pedidos antigo: este projeto possui schema independente.
4. Abra phpMyAdmin, selecione o banco recém-criado e importe `database/catalogo.sql`. O script não cria o banco automaticamente. A carga utiliza IDs explícitos e não deve ser reimportada após edições sem backup.
5. No Gerenciador de Arquivos, envie **o conteúdo de `public_html/`** (não a pasta externa inteira) para o diretório público do domínio/subdomínio. Inclua os arquivos `.htaccess`; se existirem arquivos antigos conflitantes, mova-os para um backup fora da pasta pública. Não publique `database/`, `README.md` ou `router.php`.
6. Dentro de `app/`, duplique `config.example.php` como `config.php`. Preencha `db_host`, `db_name`, `db_user`, `db_pass` com os valores do hPanel. Ajuste `site_url` com a URL HTTPS sem barra final. Substitua `setup_key` por uma chave aleatória privada de pelo menos 32 caracteres, por exemplo `php -r "echo bin2hex(random_bytes(32));"` (executado localmente). Garanta que a pasta `uploads/` seja gravável pelo PHP; não utilize permissão 777.
7. Verifique que `https://SEU-DOMINIO/app/seed.json` retorna 403/404. Não publique se a proteção da pasta `app` estiver desabilitada. O projeto usa regras Apache/LiteSpeed para proteger arquivos privados e rotas amigáveis. Confirme também que `uploads/.htaccess` foi enviado.
8. Acesse `https://SEU-DOMINIO/admin/`. Na primeira execução, informe sua chave de instalação, e-mail e senha de pelo menos 12 caracteres. Não existe usuário/senha padrão. A chave deixa de ser utilizada após criação do primeiro admin. Guarde-a em local seguro ou remova-a do config após concluir a instalação. Depois faça login.
9. Confira catálogo, páginas dos produtos, busca, filtros, WhatsApp, status de publicação e todas as rotas. No painel, crie um produto teste, edite, altere fotos, oculte e exclua. Faça logout e verifique a restrição de acesso. Teste em celular real. Confira também se a URL `/sitemap.xml` retorna XML e `/robots.txt` retorna texto.
10. Ao publicar no domínio definitivo, ajuste `site_url` para `https://degustartebh.com.br`, revise a política de privacidade e o endereço do ateliê, valide a propriedade no Google Search Console e envie `https://degustartebh.com.br/sitemap.xml`. Em ambiente de homologação, proteja o acesso com senha pelo painel da hospedagem ou adicione cabeçalho `X-Robots-Tag: noindex` temporário; não indexe a cópia de teste.

## Painel administrativo

- Listar e buscar produtos; criar, editar, excluir, publicar/ocultar, selecionar destaques, mudar ordem, preço e modalidade “a partir de”.
- Editar composição, observações e variações/adicionais (texto, um item por linha).
- Fotos: adicione até 10 por envio e 20 por produto. Escolha a capa entre as fotos existentes, remova fotos da galeria. JPG/PNG/WebP até 8 MB por arquivo. Ajuste `upload_max_filesize`, `post_max_size` e `max_file_uploads` conforme o plano; preferir WebP redimensionado a ~1200 px. Arquivos retirados permanecem no disco para evitar apagar fotos compartilhadas; faça limpeza manual com backup.
- Configurações: IDs dos widgets Google Reviews e Instagram Feed, e alteração da senha.
- Categorias e lista geral de adicionais são fixas nesta versão. Adicionais podem ser editados via tabela `extras` e categorias pelo código. Não inclui sistema de pedidos, estoque, pagamento online ou cálculo automático de entrega; o atendimento é via WhatsApp.
- Acesso único inicial; não há recuperação de senha por e-mail. Para recuperação administrativa, gere um novo hash com `password_hash()` em ambiente confiável e atualize `admins.password_hash` no phpMyAdmin; não grave senhas em texto puro.

## Elfsight

1. Crie/abra o widget Google Reviews na sua conta Elfsight e copie o código de instalação.
2. Exemplo: `<div class="elfsight-app-12345678-1234-1234-1234-123456789abc" data-elfsight-app-lazy></div>`.
3. Copie **apenas o UUID após `elfsight-app-`**, não o código inteiro. Em `/admin/?view=settings`, cole no campo Google Reviews. Repita para o widget Instagram Feed da conta @degustartebh. Salve.
4. O script oficial é carregado apenas após o visitante clicar em “Exibir conteúdo externo”. Até instalar os widgets, a home mostra link ao Google e uma seleção de imagens do catálogo identificada como tal, não um feed ao vivo ou depoimentos fictícios. Se o código antigo utilizar um identificador diferente de UUID, adapte a integração após conferir o snippet original.

## SEO e identidade visual

Paleta creme/marfim, vinho e dourado suave do catálogo, sem verde escuro. Hierarquia editorial, fontes nativas, fotos reais, layouts em grade, navegação móvel, imagens WebP e lazy loading nas seções secundárias. HTML renderizado pelo servidor; título e descrição, canonical, Open Graph, dados estruturados LocalBusiness e Product, sitemap dinâmico, robots.txt, erros 404 e noindex para busca/ordenação e painel. URLs de categorias do site anterior foram mantidas. Outras URLs antigas precisam de auditoria antes da publicação.

O catálogo 2027 é a fonte de preços, composição, notas e fotos; ortografia e unidades foram padronizadas para a web. Os 18 adicionais vêm da página 34. Variações e valores alternativos estão nos detalhes (inclusive Cesta Premium com opção Salton de R$ 568,00). Endereço do ateliê foi recuperado do site anterior; confirme antes de publicar. Os destaques foram escolhidos editorialmente, não são um ranking real de vendas. Algumas imagens do PDF já são montagens com várias fotos; imagens repetidas com a mesma referência foram deduplicadas. As bebidas alcoólicas têm observação de venda a maiores de 18 anos; as páginas diet/zero lactose têm aviso para confirmação de ingredientes. Revise todos os dados antes de comercializar.

## Verificação realizada e pendências

- PHP lint sem erros de sintaxe.
- Testes HTTP locais em modo demonstração: 47 rotas de sucesso (incluindo 32 produtos), 55 imagens, bloqueio do diretório privado pelo roteador local e página 404.
- Não foi possível testar CRUD conectado a MySQL neste ambiente, que não possui `pdo_mysql` ou servidor MySQL. Faça o teste de aceite da etapa 9 antes da publicação.
- Não foram fornecidos acessos à hospedagem ou IDs reais Elfsight. A publicação, integração ao vivo, auditoria Lighthouse/Core Web Vitals e validação no Google Search Console precisam ser feitas no ambiente final.
