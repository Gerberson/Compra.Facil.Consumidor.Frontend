# Design System — Compra Fácil (Estabelecimento)

> Documento de referência do design system do frontend **Compra Fácil — Gestão de Estabelecimentos**.
> Objetivo: permitir que **outros projetos** repliquem fielmente os tokens, componentes e padrões visuais daqui.
>
> - **Stack visual:** Tailwind CSS v3 + CSS Variables + TypeScript
> - **Biblioteca de ícones:** [`lucide-react`](https://lucide.dev/)
> - **Fonte:** Inter (via `next/font/google`)
> - **Idioma da interface e das props:** português (Brasil)
>
> 🖥️ **Apresentação visual:** abra [`apresentacao.html`](./apresentacao.html) para navegar pelos componentes com demonstrações ao vivo e alternância de tema.
>
> 📄 **Versão renderizada deste documento:** [`DESIGN-SYSTEM.html`](./DESIGN-SYSTEM.html).

---

## Sumário

1. [Princípios](#1-princípios)
2. [Fundamentos](#2-fundamentos)
   - [2.1 Hierarquia de fundos](#21-hierarquia-de-fundos)
   - [2.2 Tokens de cor](#22-tokens-de-cor)
   - [2.3 Tipografia](#23-tipografia)
   - [2.4 Raios, espaçamento e elevação](#24-raios-espaçamento-e-elevação)
   - [2.5 Movimento](#25-movimento)
   - [2.6 Foco e acessibilidade global](#26-foco-e-acessibilidade-global)
3. [Tema e dark mode](#3-tema-e-dark-mode)
4. [Como consumir](#4-como-consumir)
5. [Componentes](#5-componentes)
6. [Receitas de composição](#6-receitas-de-composição)
7. [Acessibilidade — checklist](#7-acessibilidade--checklist)
8. [Padrão oficial × divergências conhecidas](#8-padrão-oficial--divergências-conhecidas)
9. [Aplicando em um novo projeto](#9-aplicando-em-um-novo-projeto)

---

## 1. Princípios

O design system foi desenhado com inspiração em **Linear, Stripe, Vercel e Raycast**, com estes princípios:

| Princípio | Na prática |
|---|---|
| **Superfícies em camadas** | Fundos evoluem de `bg-base` → `surface` → `elevated` → `card` → `float` → `popup` → `field`, criando profundidade sem depender de bordas pesadas. |
| **Cor com significado** | `brand` (âmbar) é a cor de identidade e ação primária; `danger` para destruição/erro; `info` para informação. Nada de cor decorativa aleatória. |
| **Tokens, nunca hex** | Componentes usam exclusivamente classes `ds-*`. Trocar o tema = trocar variáveis, não componentes. |
| **Discreto por padrão** | Bordas de 1px em `border-subtle`/`border-default`, sombras suaves, animações curtas (150–200 ms). |
| **Acessível por construção** | Foco visível global, `aria-*` sistemático, contraste, `prefers-reduced-motion`, foco preso em overlays. |
| **Densidade controlada** | Tabelas e cards compactos (`p-3`/`p-4`), tipografia pequena (`text-xs`/`text-sm`) para telas operacionais. |

**Regra de ouro:** se você precisar de uma cor, espaçamento ou sombra, use um token existente. Se não existir, **crie um token** — não escreva um valor solto no componente.

---

## 2. Fundamentos

### 2.1 Hierarquia de fundos

A profundidade é expressa por uma escada de superfícies. Escolha o nível de acordo com a proximidade do conteúdo em relação ao usuário:

```
Base  →  Surface  →  Elevated  →  Card  →  Float  →  Popup  →  Field
fundo    faixas      hover /      cartões   menus    modais    inputs /
da app   internas    chips        e painéis flutuantes popups   selects
```

| Token | Uso típico |
|---|---|
| `bg-ds-bg-base` | Fundo da aplicação (`body`, `AppShell`) |
| `bg-ds-bg-surface` | Faixas internas: `thead` de tabela, rodapé de modal |
| `bg-ds-bg-elevated` | Hover de itens, chips, círculos de ícone, skeletons |
| `bg-ds-bg-card` | Cartões, painéis, modais, dropdowns |
| `bg-ds-bg-float` | Elementos flutuantes (reservado) |
| `bg-ds-bg-popup` | Popups (reservado) |
| `bg-ds-bg-field` | Campos de formulário (`input`, `select`, `textarea`) |

### 2.2 Tokens de cor

Os tokens vivem em `src/app/globals.css` como CSS Variables e são expostos ao Tailwind no namespace `ds` (`tailwind.config.ts`).

#### Cores — Light (padrão)

| Token | Variável | Valor |
|---|---|---|
| `bg-base` | `--ds-bg-base` | `#ffffff` |
| `bg-surface` | `--ds-bg-surface` | `#f8fafc` |
| `bg-elevated` | `--ds-bg-elevated` | `#f1f5f9` |
| `bg-card` | `--ds-bg-card` | `#ffffff` |
| `bg-float` | `--ds-bg-float` | `#ffffff` |
| `bg-popup` | `--ds-bg-popup` | `#ffffff` |
| `bg-field` | `--ds-bg-field` | `#f8fafc` |
| `border-subtle` | `--ds-border-subtle` | `#f1f5f9` |
| `border-default` | `--ds-border-default` | `#e2e8f0` |
| `border-strong` | `--ds-border-strong` | `#cbd5e1` |
| `text-primary` | `--ds-text-primary` | `#0f172a` |
| `text-secondary` | `--ds-text-secondary` | `#475569` |
| `text-tertiary` | `--ds-text-tertiary` | `#94a3b8` |
| `text-disabled` | `--ds-text-disabled` | `#cbd5e1` |
| `brand` | `--ds-brand` | `#d97706` (âmbar) |
| `brand-bg` | `--ds-brand-bg` | `#fffbeb` |
| `brand-border` | `--ds-brand-border` | `#fde68a` |
| `accent` | `--ds-accent` | `#d97706` |
| `accent-bg` | `--ds-accent-bg` | `#fffbeb` |
| `accent-border` | `--ds-accent-border` | `#fde68a` |
| `info` | `--ds-info` | `#2563eb` |
| `info-bg` | `--ds-info-bg` | `#eff6ff` |
| `danger` | `--ds-danger` | `#dc2626` |
| `danger-bg` | `--ds-danger-bg` | `#fef2f2` |

#### Cores — Dark (`.dark`)

| Token | Variável | Valor |
|---|---|---|
| `bg-base` | `--ds-bg-base` | `#09090b` |
| `bg-surface` | `--ds-bg-surface` | `#0c1220` |
| `bg-elevated` | `--ds-bg-elevated` | `#111927` |
| `bg-card` | `--ds-bg-card` | `#161f2e` |
| `bg-float` | `--ds-bg-float` | `#1b2638` |
| `bg-popup` | `--ds-bg-popup` | `#222f44` |
| `bg-field` | `--ds-bg-field` | `#151d2b` |
| `border-subtle` | `--ds-border-subtle` | `rgba(255,255,255,0.05)` |
| `border-default` | `--ds-border-default` | `rgba(255,255,255,0.08)` |
| `border-strong` | `--ds-border-strong` | `rgba(255,255,255,0.12)` |
| `text-primary` | `--ds-text-primary` | `#f3f4f6` |
| `text-secondary` | `--ds-text-secondary` | `#a1a1aa` |
| `text-tertiary` | `--ds-text-tertiary` | `#71717a` |
| `text-disabled` | `--ds-text-disabled` | `#52525b` |
| `brand` | `--ds-brand` | `#f59e0b` |
| `brand-bg` | `--ds-brand-bg` | `rgba(245,158,11,0.08)` |
| `brand-border` | `--ds-brand-border` | `rgba(245,158,11,0.15)` |
| `accent` | `--ds-accent` | `#f59e0b` |
| `accent-bg` | `--ds-accent-bg` | `rgba(245,158,11,0.08)` |
| `accent-border` | `--ds-accent-border` | `rgba(245,158,11,0.15)` |
| `info` | `--ds-info` | `#3b82f6` |
| `info-bg` | `--ds-info-bg` | `rgba(59,130,246,0.08)` |
| `danger` | `--ds-danger` | `#ef4444` |
| `danger-bg` | `--ds-danger-bg` | `rgba(239,68,68,0.08)` |

#### Semântica das cores

| Papel | Token base | Onde usar |
|---|---|---|
| Identidade / ação primária | `brand` + `brand-bg` + `brand-border` | Botão `primary`, item ativo de menu, foco. |
| Sucesso / positivo | `success` *(ver §8)* | Status "Ativo", nível "Disponível". Hoje usa `brand`. |
| Atenção / aviso | `accent` / `warning` | Nível "Baixo", alertas não destrutivos. |
| Perigo / destrutivo | `danger` + `danger-bg` | Excluir, erros, nível "Esgotado". |
| Informação | `info` + `info-bg` | Avisos neutros, dicas. |
| Neutro / inativo | `text-secondary` + `bg-elevated` | Status "Inativo", metadados. |

> Bordas de estados coloridos usam a cor com opacidade: `border-ds-danger/30`, `border-ds-info/30`.

### 2.3 Tipografia

- **Família:** Inter, carregada em `src/app/layout.tsx` com `next/font/google` e exposta como `--font-inter`.
  ```ts
  const inter = Inter({ subsets: ['latin'], display: 'swap', variable: '--font-inter' });
  // <html className={inter.variable}>
  ```
- `fontFamily.sans` no Tailwind aponta para `var(--font-inter)`; o `body` também define o fallback `system-ui`.

| Papel | Classes | Exemplo |
|---|---|---|
| Título de modal | `text-lg font-bold text-ds-text-primary` | Cabeçalho do `Modal` |
| Título de seção / card | `text-base font-bold text-ds-text-primary` | `EmptyState`, `ConfirmDialogLayout` |
| Título de card compacto | `text-sm font-bold` | `SidebarBrand`, cards de domínio |
| Texto padrão | `text-sm text-ds-text-primary` | Corpo, tabelas, botões `md` |
| Texto secundário | `text-sm text-ds-text-secondary` | Descrições, metadados |
| Rótulo de campo | `text-xs font-semibold text-ds-text-secondary` | `label` de `Input`/`Select` |
| Erro de campo | `text-xs font-medium text-ds-danger` | `erro` de formulários |
| Micro-rótulo / seção | `text-[10px] font-bold uppercase tracking-wide text-ds-text-tertiary` | "Aplicativo" na sidebar |
| Código / SKU | `font-mono text-[10px] text-ds-text-tertiary` | SKU nas tabelas |

**Regras:** títulos com `font-bold`; rótulos com `font-semibold`; nunca usar mais de 3 níveis de cinza no mesmo bloco.

### 2.4 Raios, espaçamento e elevação

**Raios** (`tailwind.config.ts` → `borderRadius`):

| Classe | Valor | Uso |
|---|---|---|
| `rounded-ds-sm` | `6px` | Itens de menu, botões-ícone, tags pequenas |
| `rounded-ds-md` | `10px` | **Padrão**: botões, inputs, badges, chips de ícone |
| `rounded-ds-lg` | `14px` | Cards, tabelas, banners, toasts |
| `rounded-ds-xl` | `20px` | Modais |
| `rounded-full` | — | Chips de filtro, avatares, botões circulares |

**Espaçamento:** escala padrão do Tailwind (4px). Convenções:
- Padding de card: `p-3` (compacto) ou `p-4` (KPI/estabelecimento).
- Padding de modal: header/corpo/footer usam `px-6` e `py-4`/`py-5`/`py-3`.
- Gap de formulário: `gap-1.5` entre label, campo e erro; `gap-2` entre botões.
- Conteúdo de página: `px-4 py-6 sm:px-6` (`PageShell`).

**Elevação** (`boxShadow.ds-*`):

| Classe | Light | Dark |
|---|---|---|
| `shadow-ds-card` | `0 1px 3px rgba(0,0,0,.04), 0 1px 2px rgba(0,0,0,.06)` | `0 8px 30px rgba(0,0,0,.18)` |
| `shadow-ds-float` | `0 4px 16px rgba(0,0,0,.08)` | `0 12px 40px rgba(0,0,0,.30)` |
| `shadow-ds-modal` | `0 20px 60px rgba(0,0,0,.15)` | `0 40px 120px rgba(0,0,0,.45)` |
| `shadow-ds-glow` | `0 0 30px rgba(217,119,6,.12)` | `0 0 40px rgba(245,158,11,.08)` |

**Uso:** cards → `shadow-ds-card`; dropdowns/toasts → `shadow-ds-float`; modais → `shadow-ds-modal`; botão primário e logo → `shadow-ds-glow`.

### 2.5 Movimento

| Classe | Keyframe | Duração |
|---|---|---|
| `animate-fade-in` | opacity 0→1 | 150 ms ease-out |
| `animate-fade-out` | opacity 1→0 | 150 ms ease-out |
| `animate-slide-up` | translateY(8px)→0 + fade | 200 ms ease-out |
| `animate-slide-in-left` | translateX(-100%)→0 + fade | 200 ms ease-out |
| `animate-slide-out-left` | translateX(0)→-100% + fade | 150 ms ease-in |

- Overlays/modais: `fade-in` no backdrop + `slide-up` no painel.
- Drawers: `slide-in-left`.
- Toasts: `slide-up`.
- Transições de cor: `transition-colors`; ícones/botões: `transition-all duration-150`.

**Reduced motion** é tratado globalmente em `globals.css`:

```css
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
  }
}
```

### 2.6 Foco e acessibilidade global

```css
*:focus-visible {
  outline: 2px solid var(--ds-brand);
  outline-offset: 2px;
  border-radius: 4px;
}
```

Além disso, os componentes interativos usam anel explícito:

- `Button`/`Checkbox`: `focus-visible:ring-2 focus-visible:ring-ds-brand focus-visible:ring-offset-2 focus-visible:ring-offset-ds-bg-base`
- `Input`/`Select`/`Textarea`: `focus:ring-2 focus:ring-ds-brand/30` (anel mais suave, pois o foco já é indicado pela borda `focus:border-ds-brand`)

---

## 3. Tema e dark mode

### 3.1 Mecânica

- `tailwind.config.ts` usa `darkMode: 'class'`.
- A classe `dark` é aplicada no `<html>`.
- **Nenhum componente usa variantes `dark:` do Tailwind.** Toda a adaptação é feita por CSS Variables em `globals.css` (bloco `.dark { ... }`).
- A preferência é persistida em `localStorage` na chave **`ds-theme`** (`'light' | 'dark'`).

Fluxo anti-FOUC:

1. **Script inline no `<head>`** (`src/app/layout.tsx`) lê `ds-theme` e aplica `dark` antes da hidratação, com fallback para `prefers-color-scheme`.
2. **`useTema()`** (`src/hooks/useTema.ts`) lê, aplica a classe e persiste.
3. **`<ThemeToggle />`** consome `useTema()` e exibe `Sun`/`Moon`.

### 3.2 Tema por tipo de estabelecimento

O `EstabelecimentoProvider` aplica `data-tipo` no `<html>` com o tipo do estabelecimento ativo (`Supermercado`, `Acougue`, `Padaria`, `Hortifruti`, `Mercearia`, `Outro`).

```css
:root[data-tipo='Supermercado'] { --ds-brand: #d97706; /* ... */ }
.dark[data-tipo='Supermercado'] { --ds-brand: #f59e0b; /* ... */ }
```

> No estado atual, **todos os tipos compartilham a mesma paleta âmbar**. A estrutura já está pronta para diferenciação futura por tipo — basta alterar as variáveis de cada seletor. Os metadados visuais por tipo (label, cor, emoji) ficam em `ESTABELECIMENTO_TIPO_META` (`src/lib/utils.ts`).

### 3.3 Boas práticas

- Use tokens, nunca `dark:` no componente.
- Para transparências, use a cor do token com `/opacidade` (`bg-ds-bg-elevated/50`, `border-ds-danger/30`).
- Ao criar um novo token, defina-o **nos dois blocos** (`:root` e `.dark`).

---

## 4. Como consumir

### 4.1 Tailwind — namespace `ds`

```ts
// tailwind.config.ts (trecho essencial)
const config: Config = {
  darkMode: 'class',
  content: [
    './src/app/**/*.{ts,tsx}',
    './src/components/**/*.{ts,tsx}',
    './src/hooks/**/*.{ts,tsx}',
    './src/services/**/*.{ts,tsx}',
    './src/lib/**/*.{ts,tsx}',
  ],
  theme: {
    extend: {
      colors: {
        ds: {
          'bg-base': 'var(--ds-bg-base)',
          'bg-surface': 'var(--ds-bg-surface)',
          'bg-elevated': 'var(--ds-bg-elevated)',
          'bg-card': 'var(--ds-bg-card)',
          'bg-float': 'var(--ds-bg-float)',
          'bg-popup': 'var(--ds-bg-popup)',
          'bg-field': 'var(--ds-bg-field)',
          'border-subtle': 'var(--ds-border-subtle)',
          'border-default': 'var(--ds-border-default)',
          'border-strong': 'var(--ds-border-strong)',
          'text-primary': 'var(--ds-text-primary)',
          'text-secondary': 'var(--ds-text-secondary)',
          'text-tertiary': 'var(--ds-text-tertiary)',
          'text-disabled': 'var(--ds-text-disabled)',
          brand: 'var(--ds-brand)',
          'brand-bg': 'var(--ds-brand-bg)',
          'brand-border': 'var(--ds-brand-border)',
          accent: 'var(--ds-accent)',
          'accent-bg': 'var(--ds-accent-bg)',
          'accent-border': 'var(--ds-accent-border)',
          info: 'var(--ds-info)',
          'info-bg': 'var(--ds-info-bg)',
          danger: 'var(--ds-danger)',
          'danger-bg': 'var(--ds-danger-bg)',
        },
      },
      fontFamily: { sans: ['var(--font-inter)', 'system-ui', 'sans-serif'] },
      boxShadow: {
        'ds-card': 'var(--ds-shadow-card)',
        'ds-float': 'var(--ds-shadow-float)',
        'ds-modal': 'var(--ds-shadow-modal)',
        'ds-glow': 'var(--ds-shadow-glow)',
      },
      borderRadius: {
        'ds-sm': '6px',
        'ds-md': '10px',
        'ds-lg': '14px',
        'ds-xl': '20px',
      },
      keyframes: {
        'fade-in': { from: { opacity: '0' }, to: { opacity: '1' } },
        'fade-out': { from: { opacity: '1' }, to: { opacity: '0' } },
        'slide-up': {
          from: { opacity: '0', transform: 'translateY(8px)' },
          to: { opacity: '1', transform: 'translateY(0)' },
        },
        'slide-in-left': {
          from: { opacity: '0', transform: 'translateX(-100%)' },
          to: { opacity: '1', transform: 'translateX(0)' },
        },
        'slide-out-left': {
          from: { opacity: '1', transform: 'translateX(0)' },
          to: { opacity: '0', transform: 'translateX(-100%)' },
        },
      },
      animation: {
        'fade-in': 'fade-in 150ms ease-out',
        'fade-out': 'fade-out 150ms ease-out',
        'slide-up': 'slide-up 200ms ease-out',
        'slide-in-left': 'slide-in-left 200ms ease-out',
        'slide-out-left': 'slide-out-left 150ms ease-in',
      },
    },
  },
  plugins: [],
};
```

> ⚠️ **Nota sobre opacidade em tokens:** os tokens são mapeados como `var(--ds-…)` contendo cores completas (hex/rgba). Com Tailwind v3, modificadores de opacidade em cores assim (ex.: `bg-ds-bg-elevated/50`, `border-ds-danger/30`) **podem não aplicar a transparência** como esperado. O código atual usa essas classes em alguns pontos, mas o padrão recomendado é:
> - usar os tokens `*-bg`/`*-border` já pensados para superfícies coloridas;
> - quando precisar de transparência, **criar um token dedicado** com o alfa embutido (ex.: `--ds-border-danger-soft`) em vez de usar `/opacidade`;
> - ou adotar `color-mix()`/`rgb(var(--x) / <alpha-value>)` com variáveis que guardem **canais** (`R G B`) e um mapeamento `<alpha-value>`.

### 4.2 Helper `cn`

`src/lib/utils.ts`:

```ts
export const cn = (
  ...classes: Array<string | false | null | undefined>
): string => classes.filter(Boolean).join(' ');
```

- Concatena classes e descarta valores falsos.
- ⚠️ **Não resolve conflitos** (não é `clsx` + `tailwind-merge`). Evite passar uma classe que conflite com a do componente (ex.: `px-2` em um `Button` que já define `px-4`). Para variantes, prefira props (`variante`, `tamanho`).

### 4.3 Ícones

- Biblioteca única: `lucide-react`.
- Tamanhos: `h-4 w-4` (padrão inline), `h-5 w-5` (ações de header/modal), `h-6 w-6` (ícone de confirmação).
- Ícones decorativos recebem `aria-hidden="true"`; botões-ícone recebem `aria-label`.

### 4.4 Formatação

Funções utilitárias centralizadas em `src/lib/utils.ts`:

| Função | Uso |
|---|---|
| `formatBRL(value)` | Moeda pt-BR/BRL |
| `formatNumero(value)` | Número pt-BR |
| `labelStatus(ativo)` | "Ativo"/"Inativo" |
| `calcularNivelEstoque`, `corNivelEstoque`, `labelNivelEstoque` | Nível de estoque e variante de `Badge` |
| `iniciais(nome)` | Avatar textual |
| `formatCNPJ`, `validarCNPJ` | CNPJ |
| `urlMidia`, `origemMidia`, `downloadBlob` | URLs de mídia e downloads |

---

## 5. Componentes

Todos os primitivos ficam em **`src/components/ui/`**, exportam **named exports**, declaram `'use client'` e usam `cn()`. Não há `index.ts` de barril — importe pelo caminho do arquivo:

```tsx
import { Button } from '@/components/ui/Button';
```

### Resumo

| Componente | Arquivo | Tipo | Props principais |
|---|---|---|---|
| `Badge` | `Badge.tsx` | Simples | `variante`, `icone`, `children`, `className` |
| `Button` | `Button.tsx` | `forwardRef` | `variante`, `tamanho`, `loading`, `iconeEsquerda`, `iconeDireita`, `fullWidth` |
| `Checkbox` | `Checkbox.tsx` | `forwardRef` | `label`, `indeterminate` + attrs nativos |
| `Chips<T>` | `Chips.tsx` | Genérico | `options`, `value`, `onChange`, `rotulo`, `ariaLabel` |
| `ConfirmDialogLayout` | `ConfirmDialog.tsx` | Layout | `icone`, `titulo`, `descricao`, `detalhes` |
| `DropdownMenu*` | `DropdownMenu.tsx` | Composto | Trigger/Content/Item/Separator |
| `EmptyState` | `EmptyState.tsx` | Simples | `icone`, `titulo`, `descricao`, `acao` |
| `Input` | `Input.tsx` | `forwardRef` | `label`, `erro`, `hint`, `iconeEsquerda`, `fullWidth` |
| `Modal` | `Modal.tsx` | Overlay | `aberto`, `onFechar`, `titulo`, `descricao`, `rodape`, `tamanho` |
| `Pagination` | `Pagination.tsx` | Simples | `pagina`, `totalPaginas`, `onChange` |
| `Select` | `Select.tsx` | `forwardRef` | `label`, `erro`, `hint`, `options`, `placeholder` |
| `SidebarNav` | `SidebarNav.tsx` | Navegação | `collapsed`, `onNavigate` |
| `Skeleton` | `Skeleton.tsx` | Simples | `className` |
| `Textarea` | `Textarea.tsx` | `forwardRef` | `label`, `erro`, `hint`, `fullWidth` |
| `ThemeToggle` | `ThemeToggle.tsx` | Simples | `className` |

> **Também fazem parte do padrão visual (fora de `ui/`):** `ToastProvider` + `useToast` (`src/hooks/useToast.tsx`) e os shells `AppShell`, `TopBar`, `PageShell` (`src/components/`).

---

### 5.1 Badge

```tsx
import { Badge } from '@/components/ui/Badge';

<Badge variante="success">Ativo</Badge>
<Badge variante="danger" icone={<Trash2 className="h-3 w-3" aria-hidden />}>Esgotado</Badge>
```

**Props**

| Prop | Tipo | Default | Descrição |
|---|---|---|---|
| `variante` | `'success' \| 'warning' \| 'danger' \| 'neutral' \| 'info' \| 'accent'` | `'neutral'` | Cor semântica |
| `icone` | `ReactNode` | — | Ícone à esquerda do texto |
| `children` | `ReactNode` | — (obrigatório) | Texto |
| `className` | `string` | — | Classes extras |

**Base:** `inline-flex items-center gap-1 rounded-ds-md border px-2 py-0.5 text-xs font-semibold`

| Variante | Classes |
|---|---|
| `success` | `bg-ds-brand-bg text-ds-brand border-ds-brand-border` |
| `warning` | `bg-ds-accent-bg text-ds-accent border-ds-accent-border` |
| `danger` | `bg-ds-danger-bg text-ds-danger border border-ds-danger/30` |
| `neutral` | `bg-ds-bg-elevated text-ds-text-secondary border border-ds-border-default` |
| `info` | `bg-ds-info-bg text-ds-info border border-ds-info/30` |
| `accent` | `bg-ds-accent-bg text-ds-accent border-ds-accent-border` |

> ⚠️ No código atual, `success` usa a cor `brand` (âmbar) e `warning` ≡ `accent`. Veja a correção recomendada em [§8](#8-padrão-oficial--divergências-conhecidas).

**Acessibilidade:** é um `span` decorativo; não adicione `role` nem `aria` próprios. Não use sozinho para transmitir informação essencial — o texto deve carregar o significado.

---

### 5.2 Button

```tsx
import { Button } from '@/components/ui/Button';
import { Plus, Trash2 } from 'lucide-react';

<Button variante="primary" iconeEsquerda={<Plus className="h-4 w-4" />}>
  Novo produto
</Button>

<Button variante="danger" loading={excluindo} iconeEsquerda={<Trash2 className="h-4 w-4" />}>
  Excluir
</Button>
```

**Props**

| Prop | Tipo | Default | Descrição |
|---|---|---|---|
| `variante` | `'primary' \| 'secondary' \| 'ghost' \| 'danger' \| 'outline'` | `'primary'` | Estilo |
| `tamanho` | `'sm' \| 'md' \| 'lg'` | `'md'` | Altura/padding |
| `loading` | `boolean` | `false` | Spinner + `aria-busy` + `disabled` |
| `iconeEsquerda` / `iconeDireita` | `ReactNode` | — | Ícones (somem no loading) |
| `fullWidth` | `boolean` | `false` | `w-full` |
| `type` | `'button' \| 'submit' \| 'reset'` | `'button'` | Evita submit acidental |

Aceita todos os `ButtonHTMLAttributes` e encaminha `ref` (`forwardRef<HTMLButtonElement>`).

**Base:** `inline-flex items-center justify-center gap-2 rounded-ds-md font-semibold transition-all duration-150 disabled:opacity-50 disabled:cursor-not-allowed focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ds-brand focus-visible:ring-offset-2 focus-visible:ring-offset-ds-bg-base`

| Variante | Classes |
|---|---|
| `primary` | `bg-ds-brand text-white hover:brightness-110 active:brightness-95 shadow-ds-glow` |
| `secondary` | `bg-ds-bg-elevated text-ds-text-primary border border-ds-border-default hover:bg-ds-bg-card` |
| `ghost` | `text-ds-text-secondary hover:bg-ds-bg-elevated hover:text-ds-text-primary` |
| `danger` | `bg-ds-danger text-white hover:brightness-110 active:brightness-95` |
| `outline` | `border border-ds-border-default text-ds-text-primary hover:bg-ds-bg-elevated` |

| Tamanho | Classes |
|---|---|
| `sm` | `h-8 px-3 text-xs` |
| `md` | `h-10 px-4 text-sm` |
| `lg` | `h-12 px-6 text-base` |

**Uso:** `primary` para a ação principal (uma por contexto); `outline`/`secondary` para cancelar/secundário; `ghost` para ações terciárias em barras; `danger` somente para destruição.

---

### 5.3 Checkbox

```tsx
import { Checkbox } from '@/components/ui/Checkbox';

<Checkbox
  label="Selecionar todos"
  checked={todos}
  indeterminate={alguns}
  onChange={(e) => onToggle(e.target.checked)}
/>
```

**Props:** todos os `InputHTMLAttributes` (exceto `type`) + `label?: string` + `indeterminate?: boolean`. `forwardRef<HTMLInputElement>`.

**Base:** `peer h-4 w-4 cursor-pointer appearance-none rounded border border-ds-border-strong bg-ds-bg-card transition-colors checked:bg-ds-brand checked:border-ds-brand focus-visible:ring-2 focus-visible:ring-ds-brand focus-visible:ring-offset-2 focus-visible:ring-offset-ds-bg-base disabled:cursor-not-allowed disabled:opacity-50`

- Check visual: ícone `Check` (`h-3 w-3 text-white`) revelado por `peer-checked:opacity-100`.
- Indeterminado: ícone `Minus` manual.
- Label associado por `htmlFor` (`id ?? name ?? useId()`).

**Acessibilidade:** use `aria-label` quando não houver `label` visível (ex.: checkbox do header da tabela).

---

### 5.4 Chips

Filtros em linha com seleção única e toggle (clicar no ativo limpa o filtro).

```tsx
import { Chips } from '@/components/ui/Chips';

type Status = 'ativo' | 'inativo';

<Chips<Status>
  rotulo="Status"
  ariaLabel="Filtrar por status"
  value={status}
  onChange={setStatus}
  options={[
    { value: 'ativo', label: 'Ativo' },
    { value: 'inativo', label: 'Inativo' },
  ]}
/>
```

**Props**

| Prop | Tipo | Default | Descrição |
|---|---|---|---|
| `options` | `{ value: T; label: string }[]` | — | Opções |
| `value` | `T \| undefined` | — | Selecionado |
| `onChange` | `(next: T \| undefined) => void` | — | Toggle |
| `rotulo` | `string` | — | Rótulo acima |
| `ariaLabel` | `string` | — | `aria-label` do grupo |
| `className` | `string` | — | Classes extras |

**Estilo:** ativo `border-ds-brand bg-ds-brand-bg text-ds-brand`; inativo `border-ds-border-default bg-ds-bg-card text-ds-text-secondary hover:bg-ds-bg-elevated hover:text-ds-text-primary`; base `rounded-full border px-3 py-1 text-xs font-semibold transition-colors`.

**Acessibilidade:** wrapper `role="group"`, cada botão com `aria-pressed`.

---

### 5.5 ConfirmDialogLayout

“Miolo” visual para diálogos de confirmação. **Não** é um modal completo: deve ser colocado dentro de um `<Modal>` com `rodape` contendo os botões.

```tsx
import { Modal } from '@/components/ui/Modal';
import { Button } from '@/components/ui/Button';
import { ConfirmDialogLayout } from '@/components/ui/ConfirmDialog';
import { Trash2 } from 'lucide-react';

<Modal
  aberto={aberto}
  onFechar={fechar}
  tamanho="sm"
  rodape={
    <>
      <Button variante="outline" onClick={fechar}>Cancelar</Button>
      <Button variante="danger" loading={excluindo} onClick={confirmar}>Excluir</Button>
    </>
  }
>
  <ConfirmDialogLayout
    icone={<Trash2 className="h-6 w-6" aria-hidden />}
    titulo="Excluir produto?"
    descricao="Esta ação não pode ser desfeita."
    detalhes={<p className="mt-2 text-sm font-semibold text-ds-text-primary">Arroz 5kg</p>}
  />
</Modal>
```

**Props**

| Prop | Tipo | Descrição |
|---|---|---|
| `icone` | `ReactNode` | Ícone em círculo `bg-ds-danger-bg text-ds-danger` |
| `titulo` | `string` | Título em `text-base font-bold` |
| `descricao` | `string?` | Texto de apoio |
| `detalhes` | `ReactNode?` | Conteúdo extra (ex.: nome do item) |

> O círculo do ícone é **sempre** `danger` no código atual. Se precisar de confirmação não destrutiva, envolva o modal com ícone em `brand`/`info` e reavalie esse componente (veja §8).

---

### 5.6 DropdownMenu (composto)

```tsx
import {
  DropdownMenu,
  DropdownMenuTrigger,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuSeparator,
} from '@/components/ui/DropdownMenu';
import { MoreHorizontal, Pencil, Trash2 } from 'lucide-react';

<DropdownMenu>
  <DropdownMenuTrigger asChild>
    <button
      type="button"
      aria-label="Ações"
      className="inline-flex h-8 w-8 items-center justify-center rounded-ds-md text-ds-text-tertiary transition-colors hover:bg-ds-bg-elevated hover:text-ds-text-primary"
    >
      <MoreHorizontal className="h-4 w-4" aria-hidden="true" />
    </button>
  </DropdownMenuTrigger>
  <DropdownMenuContent align="end">
    <DropdownMenuItem onSelect={editar}>
      <Pencil className="h-4 w-4" aria-hidden="true" /> Editar
    </DropdownMenuItem>
    <DropdownMenuSeparator />
    <DropdownMenuItem onSelect={excluir}>
      <Trash2 className="h-4 w-4" aria-hidden="true" /> Excluir
    </DropdownMenuItem>
  </DropdownMenuContent>
</DropdownMenu>
```

**Subcomponentes**

| Componente | Props | Comportamento |
|---|---|---|
| `DropdownMenu` | `children` | Provider + container `relative inline-block` |
| `DropdownMenuTrigger` | `asChild?`, `children` | Alterna o menu; `asChild` envolve em `<span>` |
| `DropdownMenuContent` | `align?: 'start' \| 'end'` (default `start`), `className` | Painel `absolute z-30` com `shadow-ds-float animate-fade-in` |
| `DropdownMenuItem` | `onSelect?`, `className` | `role="menuitem"`; fecha após selecionar |
| `DropdownMenuSeparator` | — | `role="separator"` |

**Comportamento:** fecha em `Escape` e em `mousedown` fora do container.

**Acessibilidade (recomendado):** o consumidor deve fornecer `aria-haspopup="menu"` e `aria-expanded` no botão do trigger (o primitivo não injeta). Navegação por setas e foco inicial no primeiro item ainda **não** estão implementados.

---

### 5.7 EmptyState

```tsx
import { EmptyState } from '@/components/ui/EmptyState';
import { Package } from 'lucide-react';

<EmptyState
  icone={<Package className="h-6 w-6" />}
  titulo="Nenhum produto encontrado"
  descricao="Ajuste os filtros ou cadastre seu primeiro produto."
  acao={<Button>Novo produto</Button>}
/>
```

**Props:** `icone?`, `titulo` (obrigatório), `descricao?`, `acao?`, `className?`.

**Estilo:** `rounded-ds-lg border border-ds-border-subtle bg-ds-bg-card px-6 py-12 text-center`, ícone em círculo `rounded-full bg-ds-bg-elevated p-4 text-ds-text-tertiary`.

---

### 5.8 Input

```tsx
import { Input } from '@/components/ui/Input';
import { Search } from 'lucide-react';

<Input
  label="Buscar"
  placeholder="Nome ou SKU…"
  iconeEsquerda={<Search className="h-4 w-4" />}
  erro={form.formState.errors.busca?.message}
  hint="Mínimo de 3 caracteres"
/>
```

**Props:** todos os `InputHTMLAttributes` + `label?`, `erro?`, `hint?`, `iconeEsquerda?`, `fullWidth?`. `forwardRef<HTMLInputElement>`.

**Base:** `h-10 w-full rounded-ds-md border bg-ds-bg-field px-3 text-sm text-ds-text-primary placeholder:text-ds-text-tertiary transition-colors focus:border-ds-brand focus:outline-none focus:ring-2 focus:ring-ds-brand/30`

- Estado de erro: `border-ds-danger focus:border-ds-danger focus:ring-ds-danger/30`.
- Ícone à esquerda: campo recebe `pl-9`; ícone em `absolute left-3 top-1/2 -translate-y-1/2 text-ds-text-tertiary pointer-events-none`.
- Erro: `text-xs font-medium text-ds-danger` com `role="alert"`.

**Acessibilidade:** `aria-invalid` automático; `aria-describedby` liga o erro (`<id>-erro`) ou o hint (`<id>-hint`).

---

### 5.9 Modal

```tsx
import { Modal } from '@/components/ui/Modal';
import { Button } from '@/components/ui/Button';

<Modal
  aberto={aberto}
  onFechar={fechar}
  titulo="Ajustar estoque"
  descricao="Informe a quantidade a somar ou subtrair."
  tamanho="md"
  rodape={
    <>
      <Button variante="outline" onClick={fechar}>Cancelar</Button>
      <Button loading={salvando} onClick={salvar}>Salvar</Button>
    </>
  }
>
  {/* conteúdo */}
</Modal>
```

**Props**

| Prop | Tipo | Default | Descrição |
|---|---|---|---|
| `aberto` | `boolean` | — | Controla exibição |
| `onFechar` | `() => void` | — | Fechar (X, Escape, clique fora) |
| `titulo` / `descricao` | `string?` | — | Cabeçalho |
| `children` | `ReactNode` | — | Corpo |
| `rodape` | `ReactNode?` | — | Barra de ações |
| `tamanho` | `'sm' \| 'md' \| 'lg' \| 'xl'` | `'md'` | `max-w-sm` / `lg` / `2xl` / `4xl` |
| `fecharComEsc` | `boolean` | `true` | Fecha no Escape |
| `fecharAoClicarFora` | `boolean` | `true` | Fecha no clique no overlay |

**Comportamento completo (referência de overlay):**

- Overlay `bg-black/50 backdrop-blur-sm animate-fade-in`; painel `bg-ds-bg-card shadow-ds-modal animate-slide-up`.
- Mobile: bottom-sheet (`items-end`, `rounded-t-ds-xl`); desktop: centralizado (`sm:items-center`, `sm:rounded-ds-xl`).
- `role="dialog"`, `aria-modal="true"`, `aria-labelledby`/`aria-describedby`.
- **Scroll lock:** `document.body.style.overflow = 'hidden'` enquanto aberto.
- **Foco:** foca o primeiro elemento focável; **focus trap** em `Tab`/`Shift+Tab`; restaura o foco ao elemento anterior ao fechar.
- **Escape:** fecha com `stopPropagation` (permite modais aninhados).
- Botão X: `aria-label="Fechar"`, ícone `aria-hidden`.

> ⚠️ Os ids `modal-titulo`/`modal-descricao` são fixos. Com dois modais abertos simultaneamente há colisão — veja §8.

---

### 5.10 Pagination

```tsx
import { Pagination } from '@/components/ui/Pagination';

<Pagination pagina={pagina} totalPaginas={total} onChange={setPagina} />
```

**Props:** `pagina: number`, `totalPaginas: number`, `onChange: (p) => void`, `className?`.
**Renderiza `null` quando `totalPaginas <= 1`.**
**Estilo:** `<nav aria-label="Paginação">` com botões `outline`/`sm` (“Anterior”/“Próxima”) e texto “Página **N** de M”.

---

### 5.11 Select

```tsx
import { Select } from '@/components/ui/Select';

<Select
  label="Categoria"
  placeholder="Selecione…"
  options={categorias.map((c) => ({ value: c.id, label: c.nome }))}
  erro={form.formState.errors.categoriaId?.message}
/>
```

**Props:** todos os `SelectHTMLAttributes` (exceto `children`) + `label?`, `erro?`, `hint?`, `options: { value; label }[]` (obrigatório), `placeholder?`, `fullWidth?`. `forwardRef<HTMLSelectElement>`.

**Base:** `h-10 w-full appearance-none rounded-ds-md border bg-ds-bg-field pl-3 pr-9 text-sm text-ds-text-primary transition-colors focus:border-ds-brand focus:outline-none focus:ring-2 focus:ring-ds-brand/30` + `ChevronDown` (`absolute right-3 top-1/2 -translate-y-1/2 h-4 w-4 text-ds-text-tertiary`).

> ⚠️ Diferente do `Input`, o `Select` ainda **não** liga `aria-describedby` ao erro/hint. Veja §8.

---

### 5.12 SidebarNav

```tsx
import { SidebarNav } from '@/components/ui/SidebarNav';

<SidebarNav collapsed={collapsed} onNavigate={fecharDrawer} />
```

**Props:** `collapsed?` (default `false`), `onNavigate?`.

Define o menu fixo (`SIDEBAR_ITEMS`):

| Rota | Label | Ícone |
|---|---|---|
| `/produtos` | Catálogo | `Package` |
| `/estoque` | Estoque | `Boxes` |
| `/estabelecimentos` | Estabelecimentos | `Store` |

**Estilo:** item ativo `bg-ds-brand-bg text-ds-brand` + `aria-current="page"`; inativo `text-ds-text-secondary hover:bg-ds-bg-elevated hover:text-ds-text-primary`; recolhido centraliza o ícone e esconde o texto com `sr-only` (mantém `title`).

> A prop está em inglês (`collapsed`) por herança; o padrão do projeto é português. Veja §8.

---

### 5.13 Skeleton

```tsx
import { Skeleton } from '@/components/ui/Skeleton';

<div className="flex items-center gap-3">
  <Skeleton className="h-10 w-10 rounded-ds-md" />
  <div className="flex-1 space-y-2">
    <Skeleton className="h-3 w-1/2" />
    <Skeleton className="h-3 w-1/3" />
  </div>
</div>
```

**Props:** `className?`.
**Base:** `animate-pulse rounded-ds-md bg-ds-bg-elevated` + `aria-hidden="true"`.
**Regra:** o skeleton deve **espelhar o layout real** (mesmas alturas/larguras/colunas) para evitar salto visual.

---

### 5.14 Textarea

```tsx
import { Textarea } from '@/components/ui/Textarea';

<Textarea label="Observações" hint="Opcional" rows={4} />
```

**Props:** todos os `TextareaHTMLAttributes` + `label?`, `erro?`, `hint?`, `fullWidth?`. `forwardRef<HTMLTextAreaElement>`.

**Base:** igual ao `Input`, com `min-h-[80px] px-3 py-2 resize-y`.

> ⚠️ Assim como o `Select`, ainda não liga `aria-describedby`. Veja §8.

---

### 5.15 ThemeToggle

```tsx
import { ThemeToggle } from '@/components/ui/ThemeToggle';

<ThemeToggle />
```

**Props:** `className?`.
**Estilo:** botão circular `h-9 w-9 rounded-full border border-ds-border-default bg-ds-bg-card text-ds-text-secondary hover:bg-ds-bg-elevated`.
**Ícones:** `Moon` (tema escuro) / `Sun` (tema claro).
**Acessibilidade:** `aria-label` dinâmico + `title`.

---

### 5.16 Toast (padrão de feedback)

Não é um componente de `ui/`, mas é parte obrigatória do padrão de feedback.

```tsx
import { useToast } from '@/hooks/useToast';

const toast = useToast();

toast.sucesso('Produto salvo', 'As alterações já estão disponíveis.');
toast.erro('Falha ao excluir', 'Tente novamente.');
toast.aviso('Estoque baixo', 'Restam 3 unidades.');
toast.info('Importação concluída', '12 itens processados.');
```

- Provider: `ToastProvider` (montado em `providers.tsx`, acima dos demais).
- Auto-dismiss: **4,5 s**; fecha manualmente pelo X.
- Posição: `fixed bottom-4 right-4 z-50`, empilhado.
- Container `role="region" aria-label="Notificações" aria-live="polite"`; cada toast `role="alert"`.
- Cores: success→`brand`, error→`danger`, warning→`accent`, info→`info`.

---

## 6. Receitas de composição

Padrões recorrentes extraídos dos componentes de domínio. Copie estas estruturas para manter consistência.

### 6.1 Shell de tabela

```tsx
<div className="overflow-hidden rounded-ds-lg border border-ds-border-subtle bg-ds-bg-card">
  <div className="overflow-x-auto">
    <table className="w-full text-sm" role="table">
      <thead className="sticky top-0 z-10 bg-ds-bg-surface text-xs uppercase tracking-wide text-ds-text-secondary">
        <tr>
          <th scope="col" className="px-3 py-3 text-left">Nome</th>
          <th scope="col" className="px-3 py-3 text-right">Preço</th>
        </tr>
      </thead>
      <tbody className="divide-y divide-ds-border-subtle">
        <tr className="hover:bg-ds-bg-elevated/50">
          <td className="px-3 py-2.5">…</td>
          <td className="px-3 py-2.5 text-right">…</td>
        </tr>
      </tbody>
    </table>
  </div>
</div>
```

- Linha selecionada: `bg-ds-brand-bg/40`.
- `thead` sempre `sticky top-0 z-10` + `bg-ds-bg-surface`.
- Alinhamento: texto à esquerda, números/ações à direita.

### 6.2 Card

```tsx
<article className="flex gap-3 rounded-ds-lg border border-ds-border-subtle bg-ds-bg-card p-3 shadow-ds-card">
  {/* conteúdo */}
</article>
```

- Hover interativo: `transition-shadow hover:shadow-ds-float`.
- Rodapé interno: `border-t border-ds-border-subtle pt-3`.
- KPI: `flex items-center gap-3 rounded-ds-lg border border-ds-border-subtle bg-ds-bg-card p-4 shadow-ds-card`.

### 6.3 KPI card (com chip de ícone)

```tsx
<div className="flex items-center gap-3 rounded-ds-lg border border-ds-border-subtle bg-ds-bg-card p-4 shadow-ds-card">
  <span className="flex h-10 w-10 flex-shrink-0 items-center justify-center rounded-ds-md bg-ds-brand-bg text-ds-brand" aria-hidden="true">
    <PackageCheck className="h-5 w-5" />
  </span>
  <div>
    <p className="text-xs text-ds-text-secondary">Disponíveis</p>
    <p className="text-lg font-bold text-ds-text-primary">128</p>
  </div>
</div>
```

Cores do chip: neutro `bg-ds-bg-elevated text-ds-text-secondary`, positivo `bg-ds-brand-bg text-ds-brand`, atenção `bg-ds-accent-bg text-ds-accent`, negativo `bg-ds-danger-bg text-ds-danger`.

### 6.4 Thumb de produto com emoji

```tsx
<div className="relative flex h-10 w-10 items-center justify-center overflow-hidden rounded-ds-md bg-ds-bg-elevated">
  {foto ? <img src={url} alt="" className="h-full w-full object-cover" /> : emoji}
  <span className="absolute bottom-0 right-0 rounded-tl-ds-sm bg-ds-bg-card/80 px-1 text-[10px]">
    {emoji}
  </span>
</div>
```

Tamanhos: `h-10 w-10` (tabela), `h-16 w-16` (estoque), `h-20 w-20` (catálogo).

### 6.5 Rodapé de modal

```tsx
rodape={
  <>
    <Button variante="outline" onClick={onFechar} disabled={salvando}>Cancelar</Button>
    <Button loading={salvando} onClick={salvar} disabled={salvando}>Salvar</Button>
  </>
}
```

- Destrutivo: `variante="danger"` + `iconeEsquerda={<Trash2 className="h-4 w-4" />}`.
- Ordem: **Cancelar** (outline) à esquerda, ação principal à direita.

### 6.6 Banner de erro

```tsx
<div
  className="rounded-ds-lg border border-ds-danger/30 bg-ds-danger-bg px-4 py-3 text-sm text-ds-danger"
  role="alert"
>
  Não foi possível carregar os dados.
</div>
```

- Página/estado: `rounded-ds-lg px-4 py-3 text-sm`.
- Modal/drawer: `rounded-ds-md px-4 py-3 text-sm` (com ícone `h-4 w-4` à esquerda quando houver).
- ⚠️ O código atual tem 3 variações de padding/tamanho; o **padrão oficial** é `rounded-ds-lg px-4 py-3 text-sm` para blocos de página e `rounded-ds-md px-3 py-2 text-xs` para banners compactos dentro de formulários.

### 6.7 Badge de status

```tsx
<Badge variante={ativo ? 'success' : 'neutral'}>{labelStatus(ativo)}</Badge>
<Badge variante={corNivelEstoque(nivel)} className="min-w-[5rem] justify-center">
  {labelNivelEstoque(nivel)}
</Badge>
```

- Padronize a largura mínima em **`min-w-[5rem]`** (o código tem `5rem` e `4.5rem`).

### 6.8 Skeleton de tabela/card

```tsx
<Skeleton className="h-3 w-1/3" />
<Skeleton className="h-10 w-10 rounded-ds-md" />
<Skeleton className="h-5 w-20 rounded-full" />
```

### 6.9 Empty state de página

Use `EmptyState` com ícone, título, descrição e CTA; sobreponha ao container real (card/tabela) para evitar salto de layout.

### 6.10 Shell de página

```tsx
<AuthGuard>
  <AppShell>
    <PageShell variant="list">{/* conteúdo */}</PageShell>
  </AppShell>
</AuthGuard>
```

- `PageShell` `list`: `w-full max-w-[96rem] mx-auto` (telas de lista).
- `PageShell` `form`: `mx-auto w-full max-w-3xl` (formulários/detalhe).
- Base: `px-4 py-6 sm:px-6`.

---

## 7. Acessibilidade — checklist

Antes de considerar um componente/fluxo pronto:

- [ ] **Foco visível** em todo elemento interativo (não remova `outline` sem substituto).
- [ ] **Overlays** (modal/drawer): `role="dialog"`, `aria-modal="true"`, rótulo (`aria-labelledby`/`aria-label`), scroll lock, focus trap, restauração de foco e fechamento por `Escape`.
- [ ] **Formulários**: `<label htmlFor>`, `aria-invalid`, `aria-describedby` ligando erro/hint, erro com `role="alert"`.
- [ ] **Botões-ícone**: `aria-label` descritivo.
- [ ] **Ícones decorativos**: `aria-hidden="true"`.
- [ ] **Estado**: use `aria-pressed` (toggle), `aria-current="page"` (navegação), `aria-expanded`/`aria-haspopup` (menus).
- [ ] **Feedback assíncrono**: `role="status"`/`aria-live` para carregamentos; toasts com `role="alert"`.
- [ ] **Contraste**: texto sobre `brand`/`danger` deve ser `text-white`; não use `text-tertiary` para conteúdo essencial.
- [ ] **Movimento**: respeite `prefers-reduced-motion` (já tratado globalmente).
- [ ] **Teclado**: toda ação acessível sem mouse; ordem de tabulação lógica.
- [ ] **Imagens**: `alt` significativo; `alt=""` quando decorativas.

---

## 8. Padrão oficial × divergências conhecidas

Esta seção define o **padrão a ser seguido por novos projetos** e registra o que existe hoje neste repositório e deve ser corrigido para atingi-lo.

### 8.1 Cores semânticas (recomendado)

| Papel | Padrão oficial | Estado atual no código |
|---|---|---|
| Sucesso | `--ds-success` (verde) + `--ds-success-bg` + `--ds-success-border` | `Badge.success` usa `brand` (âmbar) |
| Atenção | `--ds-warning` (âmbar) distinto de `accent` | `warning` ≡ `accent` |
| Marca | `brand` (âmbar) | OK |
| Perigo | `danger` (vermelho) | OK |
| Informação | `info` (azul) | OK |

**Evolução sugerida de tokens** (adicionar em `:root` e `.dark`):

```css
/* light */
--ds-success: #059669;
--ds-success-bg: #ecfdf5;
--ds-success-border: #a7f3d0;

/* dark */
--ds-success: #10b981;
--ds-success-bg: rgba(16, 185, 129, 0.08);
--ds-success-border: rgba(16, 185, 129, 0.15);
```

E mapear em `colors.ds` (`success`, `success-bg`, `success-border`), ajustando `Badge.success`, `corNivelEstoque('Disponivel')` e as variantes de toast.

### 8.2 Tabela de divergências e correções

| # | Divergência | Padrão oficial | Ação recomendada |
|---|---|---|---|
| 1 | `Badge.success` usa âmbar; `warning` ≡ `accent` | `success` verde, `warning` âmbar, `accent` marca | Criar tokens `success` e diferenciar variantes |
| 2 | `tamanho` com escalas diferentes (`Button` sm/md/lg; `Modal` sm/md/lg/xl) | `tamanho` = escala de controle (sm/md/lg); `Modal` usa `tamanho` como largura | Documentar a distinção ou renomear `Modal.tamanho` → `largura` |
| 3 | `aria-describedby` só no `Input` | Todos os campos ligam erro/hint | Replicar a lógica do `Input` em `Select` e `Textarea` |
| 4 | Ids fixos `modal-titulo`/`modal-descricao` | Ids únicos via `useId()` | Trocar por `useId()` no `Modal` |
| 5 | `DropdownMenu` sem `aria-haspopup`/`aria-expanded` e sem navegação por setas | Trigger acessível + foco no primeiro item + setas | Evoluir o primitivo e consumir em `UsuarioMenu`/`EstabelecimentoSelector` |
| 6 | Dropdown triplicado (`DropdownMenu`, `UsuarioMenu`, `EstabelecimentoSelector`) | Um único primitivo | Migrar os dois menus de domínio para `DropdownMenu` |
| 7 | Shell de drawer duplicado (`Modal` vs `MovimentacoesDrawer`) | Um `Drawer`/overlay base reutilizável | Extrair um primitivo de overlay |
| 8 | Sem `Card`, `Table`, `Alert`, `IconButton` | Primitivos reutilizáveis | Extrair os padrões das seções §6.1, §6.2, §6.6 e §6.5 |
| 9 | `SidebarNav.collapsed` e `Chips.ariaLabel` em inglês | Props em português | Renomear (`recolhida`, `rotuloAria`) — ou documentar exceções |
| 10 | Código morto (`Chips._hover`, `ThemeToggle.btnRef`), classe `dark` duplicada | Sem estado/classe redundante | Remover; centralizar a classe apenas em `useTema` |
| 11 | `EstabelecimentoTabela` sem `sticky top-0 z-10` e sem `role="table"` | Igual às demais tabelas | Alinhar ao shell §6.1 |
| 12 | Larguras de badge `min-w-[5rem]` vs `min-w-[4.5rem]` | `min-w-[5rem]` | Unificar |
| 13 | Checkbox manual em `ProdutoCard`/`InventarioModal`/`NotaFiscalModal` | Usar `Checkbox` | Migrar para o primitivo |
| 14 | `success` de toast usa `brand` | Verde (`success`) | Alinhar ao token `success` |

> **Nota:** enquanto as correções não forem aplicadas, novos projetos devem **adotar o padrão oficial** descrito neste documento, e não copiar as divergências.

---

## 9. Aplicando em um novo projeto

Checklist mínimo para reproduzir o design system:

1. **Instalar dependências**
   ```bash
   npm i lucide-react
   npm i -D tailwindcss postcss autoprefixer
   ```
2. **Copiar `tailwind.config.ts`** com `darkMode: 'class'`, o namespace `ds` (cores, sombras, raios, keyframes/animations) e `fontFamily.sans`.
3. **Criar `globals.css`** com:
   - os blocos `:root` e `.dark` (tokens de §2.2);
   - os seletores `[data-tipo='…']` se houver theming por tenant;
   - a base (`box-sizing`, `body`, scrollbar, `:focus-visible`, `prefers-reduced-motion`);
   - `@tailwind base/components/utilities`.
4. **Configurar a fonte Inter** em `layout.tsx` com `next/font/google` + `variable: '--font-inter'`.
5. **Adicionar o script anti-FOUC** de tema no `<head>` e o `useTema`.
6. **Copiar `cn()`** para `src/lib/utils.ts` (ou adotar `clsx` + `tailwind-merge` — mais robusto).
7. **Portar os primitivos** de `src/components/ui/` (Badge, Button, Checkbox, Chips, ConfirmDialog, DropdownMenu, EmptyState, Input, Modal, Pagination, Select, SidebarNav, Skeleton, Textarea, ThemeToggle).
8. **Portar `ToastProvider`/`useToast`** e montá-lo em `providers.tsx`.
9. **Criar os shells** `AuthGuard` → `AppShell` → `TopBar`/`SidebarNav` → `PageShell`.
10. **Validar acessibilidade** com o checklist da §7 e rodar um teste de teclado.

> Consulte também [`TECNOLOGIAS.md`](./TECNOLOGIAS.md) para as versões, configurações e convenções de arquitetura que acompanham este design system.
