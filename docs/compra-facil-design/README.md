# Documentação — Compra Fácil (Estabelecimento)

| Arquivo | Descrição |
|---|---|
| [`apresentacao.html`](./apresentacao.html) | Apresentação visual interativa (componentes + tecnologias). **Abra este.** |
| [`DESIGN-SYSTEM.html`](./DESIGN-SYSTEM.html) | Design System renderizado a partir do Markdown. |
| [`TECNOLOGIAS.html`](./TECNOLOGIAS.html) | Tecnologias renderizado a partir do Markdown. |
| [`DESIGN-SYSTEM.md`](./DESIGN-SYSTEM.md) | Fonte Markdown do design system. |
| [`TECNOLOGIAS.md`](./TECNOLOGIAS.md) | Fonte Markdown das tecnologias. |

## Abrir

```powershell
start docs\apresentacao.html
```

Na apresentação, os links **Design System.md** e **Tecnologias.md** (topo e rodapé) abrem as versões renderizadas: `DESIGN-SYSTEM.html` e `TECNOLOGIAS.html`.

> Mantenha os arquivos juntos na pasta `docs/`. Para compartilhar tudo, copie a pasta inteira.

## Estrutura

```
docs/
├─ apresentacao.html                 apresentação interativa
├─ apresentacao.css                  gerado pelo Tailwind do projeto
├─ DESIGN-SYSTEM.md / .html          fonte + versão renderizada
├─ TECNOLOGIAS.md / .html            fonte + versão renderizada
├─ doc.css                           estilos das páginas renderizadas
├─ build-docs.mjs                    gerador Markdown → HTML
├─ fonts.css + fonts/*.woff2         Inter real (extraída do next/font)
├─ tailwind.presentation.config.ts   config da geração do CSS
└─ vendor/marked.min.js              parser Markdown (MIT)
```

## Renderizar os documentos

Sempre que editar `DESIGN-SYSTEM.md` ou `TECNOLOGIAS.md`:

```powershell
node docs\build-docs.mjs
```

O gerador:

- converte os `.md` em `DESIGN-SYSTEM.html` e `TECNOLOGIAS.html`;
- adiciona `id` nos headings (para os links do Sumário);
- decodifica acentos nos fragmentos (`#8-padrão-…`);
- transforma links entre documentos (`.md` → `.html`);
- envolve tabelas em um container com scroll horizontal;
- aplica o mesmo visual (tokens, Inter, dark mode) via `doc.css`.

O parser é o [`marked`](https://github.com/markedjs/marked), vendorizado em `docs/vendor/marked.min.js` (licença MIT no cabeçalho).

## Regenerar o CSS da apresentação

Sempre que alterar `apresentacao.html` ou os tokens do app:

```powershell
npx tailwindcss -c docs\tailwind.presentation.config.ts -i src\app\globals.css -o docs\apresentacao.css --minify
```

O CSS gerado inclui os tokens de `src/app/globals.css` (`:root`, `.dark`, `[data-tipo]`), o preflight e apenas as utilities usadas em `docs/apresentacao.html`.

## Regenerar as fontes

As fontes foram extraídas do CSS de produção do Next (`.next/static/css/*.css`) e dos arquivos em `.next/static/media/*.woff2`. Se o build mudar, repita a extração: copie os `@font-face` e os `.woff2` para `docs/fonts.css` e `docs/fonts/`, ajustando as URLs para `./fonts/…`.

## Observações

- As páginas funcionam offline, abertas via `file://`.
- O tema claro/escuro usa a mesma chave do app: `localStorage['ds-theme']`.
- A seção **Divergências** do Design System documenta o que **não** copiar do código atual.
