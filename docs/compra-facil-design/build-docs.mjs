import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { createRequire } from 'node:module';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const require = createRequire(import.meta.url);
const { marked } = require(path.join(__dirname, 'vendor', 'marked.min.js'));

const DOCS = [
  {
    md: 'DESIGN-SYSTEM.md',
    html: 'DESIGN-SYSTEM.html',
    title: 'Design System',
    subtitle: 'Tokens, componentes e padrões',
    other: { href: './TECNOLOGIAS.html', label: 'Tecnologias' },
  },
  {
    md: 'TECNOLOGIAS.md',
    html: 'TECNOLOGIAS.html',
    title: 'Tecnologias',
    subtitle: 'Stack, arquitetura e convenções',
    other: { href: './DESIGN-SYSTEM.html', label: 'Design System' },
  },
];

function decodeEntities(text) {
  return text
    .replace(/&amp;/g, '&')
    .replace(/&lt;/g, '<')
    .replace(/&gt;/g, '>')
    .replace(/&quot;/g, '"')
    .replace(/&#39;/g, "'")
    .replace(/&nbsp;/g, ' ');
}

function slugify(text) {
  return decodeEntities(text)
    .replace(/<[^>]*>/g, '')
    .toLowerCase()
    .replace(/[^\p{L}\p{N}\s-]/gu, '')
    .trim()
    .replace(/\s/g, '-');
}

function addHeadingIds(html) {
  const used = new Set();
  return html.replace(/<h([1-6])>([\s\S]*?)<\/h\1>/g, (match, level, inner) => {
    let id = slugify(inner);
    if (!id) id = 'secao';
    let candidate = id;
    let n = 2;
    while (used.has(candidate)) candidate = `${id}-${n++}`;
    used.add(candidate);
    return `<h${level} id="${candidate}">${inner}</h${level}>`;
  });
}

function postProcess(html) {
  // IDs de heading para os links do Sumário
  html = addHeadingIds(html);

  // Fragmentos decodificados (marcado percent-encoda acentos: #8-padr%C3%A3o)
  html = html.replace(/href="#([^"]+)"/g, (match, fragment) => {
    let decoded = fragment;
    try { decoded = decodeURIComponent(fragment); } catch { /* mantém */ }
    return `href="#${decoded}"`;
  });

  // No HTML renderizado, o aviso "Versão renderizada" é um self-link redundante
  html = html.replace(/<p>[^\n]*?<strong>Versão renderizada deste documento:<\/strong>[^\n]*?<\/p>\n?/g, '');

  // Tabelas roláveis
  html = html.replace(/<table>/g, '<div class="md-table-wrap"><table>');
  html = html.replace(/<\/table>/g, '</table></div>');

  // Links entre documentos: .md -> .html
  html = html
    .replace(/href="\.\/DESIGN-SYSTEM\.md"/g, 'href="./DESIGN-SYSTEM.html"')
    .replace(/href="\.\/TECNOLOGIAS\.md"/g, 'href="./TECNOLOGIAS.html"');

  // Links externos abrem em nova aba
  html = html.replace(/<a href="(https?:[^"]+)"/g, '<a href="$1" target="_blank" rel="noopener noreferrer"');

  return html;
}

function page(doc, body) {
  return `<!DOCTYPE html>
<html lang="pt-BR" class="">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>${doc.title} — Compra Fácil</title>
<link rel="stylesheet" href="./fonts.css" />
<link rel="stylesheet" href="./apresentacao.css" />
<link rel="stylesheet" href="./doc.css" />
</head>
<body>
<header class="doc-topbar">
  <div class="doc-topbar-inner">
    <a class="doc-brand" href="./apresentacao.html">
      <span class="doc-logo">CF</span>
      <span class="doc-brand-text">
        <strong>Compra Fácil</strong>
        <span>${doc.title}</span>
      </span>
    </a>
    <div class="doc-actions">
      <a class="doc-link" href="./apresentacao.html">← Apresentação</a>
      <a class="doc-link" href="${doc.other.href}">${doc.other.label}</a>
      <button class="doc-icon-btn" id="themeToggle" aria-label="Alternar tema" title="Alternar tema">
        <svg id="iconSun" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="12" cy="12" r="4"/><path d="M12 2v2M12 20v2M4.93 4.93l1.41 1.41M17.66 17.66l1.41 1.41M2 12h2M20 12h2M6.34 17.66l-1.41 1.41M19.07 4.93l-1.41 1.41"/></svg>
        <svg id="iconMoon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="display:none"><path d="M12 3a6 6 0 0 0 9 9 9 9 0 1 1-9-9Z"/></svg>
      </button>
    </div>
  </div>
</header>

<main class="doc-wrap">
  <article class="doc-article">
${body}
  </article>
  <footer class="doc-footer">
    <a href="./apresentacao.html">← Voltar à apresentação</a>
    <span>Gerado a partir de <a href="./${doc.md}"><code>${doc.md}</code></a></span>
  </footer>
</main>

<script>
  const root = document.documentElement;
  const sun = document.getElementById('iconSun');
  const moon = document.getElementById('iconMoon');
  const btn = document.getElementById('themeToggle');

  function applyTheme(theme) {
    root.classList.toggle('dark', theme === 'dark');
    sun.style.display = theme === 'dark' ? 'none' : '';
    moon.style.display = theme === 'dark' ? '' : 'none';
    btn.setAttribute('aria-label', theme === 'dark' ? 'Mudar para tema claro' : 'Mudar para tema escuro');
  }

  (function initTheme() {
    let stored = null;
    try { stored = localStorage.getItem('ds-theme'); } catch (e) {}
    const prefersDark = window.matchMedia('(prefers-color-scheme: dark)').matches;
    applyTheme(stored === 'dark' || (!stored && prefersDark) ? 'dark' : 'light');
  })();

  btn.addEventListener('click', () => {
    const next = root.classList.contains('dark') ? 'light' : 'dark';
    applyTheme(next);
    try { localStorage.setItem('ds-theme', next); } catch (e) {}
  });
</script>
</body>
</html>
`;
}

for (const doc of DOCS) {
  const mdPath = path.join(__dirname, doc.md);
  const md = fs.readFileSync(mdPath, 'utf8');
  const rendered = postProcess(marked.parse(md, { gfm: true, breaks: false }));
  fs.writeFileSync(path.join(__dirname, doc.html), page(doc, rendered), 'utf8');
  console.log(`gerado: ${doc.html} (${fs.statSync(path.join(__dirname, doc.html)).size} bytes)`);
}
