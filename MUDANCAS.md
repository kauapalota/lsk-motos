# Registro de mudanças

A mais recente fica no topo.

## 05/12/2026, vitormatheusrt
- Página mais rápida, principalmente no celular, sem mudar textos nem seções.
- Celular: a logo aparece na hora, com um pulso curto (a entrada completa continua no computador). Textos e fotos da primeira tela não "surgem" mais, no celular e no computador.
- Imagens com versões menores para o celular (`assets/`), ícone da aba mais leve e prioridade de carregamento só na foto do topo.
- O CSS agora vai dentro do `index.html`. Depois de mudar `css/estilo.css`, rode `ferramentas/montar-css.ps1`; depois de trocar uma foto, rode `ferramentas/gerar-imagens.py` (explicado no `AGENTS.md`).
- Rolagem suave (Lenis) carregada só no computador; passos apagados de "Três passos" mais legíveis; halo do botão de estoque e círculos dos passos refeitos para não pesar.
- Também em `js/app.js`, `js/entrada-logo.js`, `css/estilo.css` e `ferramentas/gerar-css.ps1`.

## 05/12/2026, kauapalota
- Faixa do topo com o mesmo texto, agora em azul-escuro combinando com o site.
- Primeira tela ajustada à altura da janela, no computador e no celular (`index.html` e `css/estilo.css`).
- Removidos o botão flutuante do Instagram e o botão "Ver clientes no Instagram". O link do Instagram fica no rodapé.
- Rodapé refeito. Endereço, horário, formas de pagamento, razão social e CNPJ ainda estão com `XXX`, para a loja confirmar.
- Os blocos da primeira tela surgem mesmo encostados na borda de baixo (`js/app.js`).

## 05/12/2026, kauapalota
- Botão flutuante do Instagram ao lado do botão do WhatsApp, no canto inferior direito (`index.html` e `css/estilo.css`).

## 04/12/2026, vitormatheusrt
- As gotas da logo agora caem com gravidade ao descer a página e não "voltam" mais ao subir, como antes faziam (em `js/app.js`).
- Entrada da logo do topo ao abrir o site: as letras chegam, a tinta se espalha de trás delas com respingos e depois escorre. Arquivos novos `js/entrada-logo.js`, `assets/logo-hero-letras.webp` e `logo-hero-tinta.webp` (também em `css/estilo.css`, `index.html` e `js/app.js`). Desligado para quem prefere menos movimento.

## 04/12/2026, vitormatheusrt
- Otimização de velocidade e LCP no celular (`index.html` e `assets/*.webp`):
  - Imagens do topo e ofertas convertidas para `.webp` leve (`carenagem.webp` 63 KB, `frente-cg-2025.webp` 31 KB, `paralama.webp` 30 KB, `aba-tanque.webp` 33 KB, `bananinha.webp` 27 KB, `pesinho.webp` 21 KB).
  - Adicionado `preload` das imagens principais do topo (`logo-hero.webp` e `carenagem.webp`) e carregamento não bloqueante da fonte `Archivo`.

## 04/12/2026, vitormatheusrt
- Organização dos arquivos em estrutura de árvore: estilos personalizados separados em `css/estilo.css`, Tailwind compilado movido para `css/tailwind.css`, scripts movidos para `js/app.js` e pasta `assets/` mantida apenas para imagens.
- Atualizados os caminhos em `index.html`, `ferramentas/gerar-css.ps1`, `tailwind.config.js` e `AGENTS.md`.

## 02/12/2026, kauapalota
- Primeira tela otimizada (estava travando):
  - O Tailwind não roda mais no navegador: o CSS pronto fica em `assets/tailwind.css`, gerado a partir do `index.html` e do `tailwind.config.js`. Para gerar de novo, veja o `AGENTS.md`.
  - As logos agora são imagens WebP leves, com o mesmo desenho: `logo-hero.webp` no topo, `logo-marca.webp` no menu e `logo.webp` no rodapé.
  - As gotas animadas ficam em camada própria, e o brilho do pingo não usa mais filtro de desfoque.
  - Os blocos continuam surgindo ao rolar, mas sem o desfoque animado.
## 02/12/2026, kauapalota
- Gotas da logo do topo animadas: escorrem, pingam e caem conforme a página desce, e voltam ao subir. A logo do topo agora é `assets/logo-hero.svg` (sem as gotas, que são desenhadas pelo script "Gotas da logo" no `index.html`). Desligado para quem prefere menos movimento.

## 02/12/2026, vitormatheusrt
- Ajuste de escala visual e responsividade no celular (`360px`–`430px`), mantendo o layout do desktop intacto.
- Partes ajustadas em `index.html`: barra e cabeçalho mais compactos, logo/título/fotos da primeira dobra proporcionais, grade de ofertas em 2 colunas no celular com exibição inicial dos 4 primeiros produtos e botão "Ver mais", espaçamentos entre seções e linha do tempo reduzidos no mobile, e botões/ícone flutuante redimensionados.
- Conflitos resolvidos mantendo a nova logo em vetor (`assets/logo.svg` e `assets/logo-marca.svg`) e as fotos em alta resolução do `kauapalota`.

## 02/12/2026, kauapalota
- Logo mais nítida, com as mesmas cores: relevo nas bordas das letras e textura de metal desenhada em vetor.

## 02/12/2026, kauapalota
- Cores da logo (`assets/logo.svg` e `assets/logo-marca.svg`) refeitas a partir dos pixels da foto do perfil no Instagram: metal cinza das letras, degradê azul de MOTOS, contorno e respingos.

## 02/12/2026, kauapalota
- Logo redesenhada em vetor (`assets/logo.svg` e `assets/logo-marca.svg`), com partículas e tinta sem borda circular. Trocada no topo, no menu, no rodapé e no ícone da aba.
- Fotos do topo e das ofertas (`carenagem.jpg` e `frente-cg-2025.jpg`) trocadas por versões em alta resolução.

## 02/12/2026, vitormatheusrt (juntado na main por kauapalota)
- Pull request #1: filtro por categoria na seção de ofertas.
- Pull request #2: menu e ajustes no celular, nova chamada final com escolha de modelo e peça, selos em dois produtos, mensagens do WhatsApp pedindo o tipo de freio e dados para busca e compartilhamento.
- Conflito resolvido mantendo as duas mudanças e as animações atuais.

## 02/12/2026, kauapalota
- Regras de trabalho (`AGENTS.md`): os dois colaboradores agora fazem commit direto na `main`, sem Pull Request.

## 02/12/2026, kauapalota
- Removida a vitrine "Role e gire as peças" (seção `#cubo`).
- Novas animações: rolagem suave (biblioteca Lenis), blocos que surgem ao rolar e profundidade nas fotos do topo.

## 02/12/2026, kauapalota
- Criado o `AGENTS.md`, com as regras de trabalho em conjunto, e este registro.

## 02/12/2026, kauapalota
- Nova vitrine "Role e gire as peças" (seção `#cubo`).
- Quatro produtos novos nas ofertas, com imagens recortadas em `assets/`.
- Linha do tempo animada nos três passos (seção `#como-comprar`).
