# Regras para assistentes de IA neste projeto

Siga estas regras em todo pedido de alteração. Responda em português simples.

A pessoa não precisa repetir estas regras. Uma mensagem curta, como "aumente o logo no celular", já é um pedido de alteração: aplique as etapas abaixo. A resposta "aprovado" autoriza a Etapa 3.

## O projeto
- Landing page em um único `index.html`, com Tailwind via CDN e imagens em `assets/`. Não há etapa de build.
- A `main` é o site publicado: https://kauapalota.github.io/lsk-motos/
- Mais de uma pessoa edita o projeto. O dono do repositório é `kauapalota`.

## Etapa 1: verificar o que mudou (não edite nada ainda)
1. Rode `git status`. Se houver alterações sem commit, avise e pergunte o que fazer. Não descarte nada.
2. Rode `git fetch --all --prune`.
3. Veja o que há de novo na `origin/main` (`git log main..origin/main`).
4. Veja ramificações ainda não incorporadas (`git branch -r --no-merged origin/main`) e os pull requests abertos: https://github.com/kauapalota/lsk-motos/pulls
5. Leia o `MUDANCAS.md` da `origin/main`.
6. Conte o que mudou, quem mudou, quando, em quais partes, e se algo conflita com o pedido atual.
7. Se houver novidade de outra pessoa ou risco de conflito, pare e espere um "pode continuar". Se não houver, avise em uma linha e siga para a Etapa 2.

## Etapa 2: alterar
1. Atualize a `main` (`git switch main` e `git pull --ff-only`) e crie uma ramificação nova para a mudança. Se for continuação de uma ramificação ainda não incorporada, pergunte antes.
2. Leia o `index.html` antes de editar.
3. Faça somente o que foi pedido. Mantenha o visual, as animações, o layout no celular e os links do WhatsApp.
4. Não invente preços, estoque, depoimentos, garantia, endereço nem horários. Se faltar informação, pergunte.
5. Registre a mudança no topo do `MUDANCAS.md`: data, usuário do GitHub, o que mudou e quais partes. Sem dados pessoais, porque o repositório é público.
6. Mostre o que mudou e como testar no navegador (computador e celular). Espere a aprovação.

## Etapa 3: enviar (só depois da aprovação)
1. Rode `git fetch` de novo. Se a `origin/main` mudou, traga para a ramificação com `git merge origin/main`.
2. Em caso de conflito, mostre as duas versões em português simples e pergunte qual manter. Nunca apague a mudança de outra pessoa por conta própria.
3. Faça commit, envie a ramificação e passe o link para abrir o Pull Request.
4. Escreva uma mensagem curta, pronta para enviar no WhatsApp ao outro colaborador, com o resumo e o link.

## Proibido
- Push direto na `main` por colaboradores. Só `kauapalota` publica direto, quando pedir.
- `git push --force`, `git reset --hard` ou apagar ramificações de outra pessoa.
- Colocar senhas, tokens ou dados pessoais no repositório.
