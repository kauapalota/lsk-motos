# Regras para assistentes de IA neste projeto

Siga estas regras em todo pedido de alteração. Responda em português simples.

A pessoa não precisa repetir estas regras. Uma mensagem curta, como "aumente o logo no celular", já é um pedido de alteração: aplique as etapas abaixo. A resposta "aprovado" autoriza a Etapa 3.

## O projeto
- Landing page em um único `index.html`, com imagens em `assets/`.
- O CSS do Tailwind já vem pronto em `css/tailwind.css` (o site ficava travado gerando o CSS no navegador). Ele só tem as classes que o `index.html` usa hoje. Ao usar uma classe do Tailwind que ainda não aparece no `index.html`, ou ao mudar o `tailwind.config.js`, gere o arquivo de novo antes de testar:
  - Com Node: `npx tailwindcss@3 -c tailwind.config.js -i ferramentas/entrada.css -o css/tailwind.css --minify`
  - No Windows, sem Node: `powershell -ExecutionPolicy Bypass -File ferramentas\gerar-css.ps1`
- Os estilos personalizados ficam em `css/estilo.css` e os scripts em `js/app.js`.
- O CSS vai **dentro** do `index.html` (entre `css:inicio` e `css:fim`), para a página abrir mais rápido. Não edite esse trecho: depois de mudar `css/estilo.css`, rode `powershell -ExecutionPolicy Bypass -File ferramentas\gerar-css.ps1` ou, só para estilos personalizados, `ferramentas\montar-css.ps1`. Se usar o `npx`, rode o `montar-css.ps1` em seguida.
- As fotos têm versões menores para o celular. Depois de trocar uma imagem em `assets/`, rode `python ferramentas/gerar-imagens.py`.
- As logos do site são imagens WebP (`assets/logo-hero.webp`, `logo-marca.webp`, `logo.webp`). As gotas animadas da logo do topo são desenhadas pelo script em `js/app.js`.
- A `main` é o site publicado: https://kauapalota.github.io/lsk-motos/
- `kauapalota` (dono) e `vitormatheusrt` (colaborador) fazem commit e push direto na `main`. Não é preciso criar ramificação nem Pull Request.

## Etapa 1: verificar o que mudou (não edite nada ainda)
1. Rode `git status`. Se houver alterações sem commit, avise e pergunte o que fazer. Não descarte nada.
2. Rode `git fetch --all --prune`.
3. Veja o que há de novo na `origin/main` (`git log main..origin/main`).
4. Leia o `MUDANCAS.md` da `origin/main`.
5. Conte o que mudou, quem mudou, quando, em quais partes, e se algo conflita com o pedido atual.
6. Se houver novidade de outra pessoa ou risco de conflito, pare e espere um "pode continuar". Se não houver, avise em uma linha e siga para a Etapa 2.

## Etapa 2: alterar
1. Vá para a `main` e atualize (`git switch main` e `git pull --ff-only`).
2. Leia o `index.html` antes de editar.
3. Faça somente o que foi pedido. Mantenha o visual, as animações, o layout no celular e os links do WhatsApp.
4. Não invente preços, estoque, depoimentos, garantia, endereço nem horários. Se faltar informação, pergunte.
5. Registre a mudança no topo do `MUDANCAS.md`: data, usuário do GitHub, o que mudou e quais partes. Sem dados pessoais, porque o repositório é público.
6. Mostre o que mudou e como testar no navegador (computador e celular). Espere a pessoa aprovar, porque o envio publica o site.

## Etapa 3: enviar (depois do "aprovado")
1. Faça o commit na `main`.
2. Rode `git pull --rebase` para trazer o que tiver chegado nesse meio tempo.
3. Em caso de conflito, mostre as duas versões em português simples e pergunte qual manter. Nunca apague a mudança de outra pessoa por conta própria.
4. Rode `git push origin main`.
5. Avise que o site atualiza em alguns minutos e escreva uma mensagem curta, pronta para enviar no WhatsApp ao outro colaborador, com o resumo do que foi publicado.

## Proibido
- `git push --force`, `git reset --hard` ou apagar ramificações de outra pessoa.
- Colocar senhas, tokens ou dados pessoais no repositório.
