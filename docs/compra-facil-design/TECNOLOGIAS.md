# Tecnologias e Arquitetura — Compra Fácil (Estabelecimento)

> Documento de referência da **stack, arquitetura e convenções** do frontend **Compra Fácil — Gestão de Estabelecimentos**.
> Objetivo: servir de base para que outros projetos adotem as mesmas tecnologias, padrões e organização.
>
> Complementa o [`DESIGN-SYSTEM.md`](./DESIGN-SYSTEM.md), que descreve os tokens e componentes visuais.
>
> 🖥️ **Apresentação visual:** abra [`apresentacao.html`](./apresentacao.html) para uma visão navegável da stack e dos componentes.
>
> 📄 **Versão renderizada deste documento:** [`TECNOLOGIAS.html`](./TECNOLOGIAS.html).

---

## Sumário

1. [Visão geral da stack](#1-visão-geral-da-stack)
2. [Pré-requisitos e scripts](#2-pré-requisitos-e-scripts)
3. [Arquitetura em camadas](#3-arquitetura-em-camadas)
4. [Estrutura de pastas](#4-estrutura-de-pastas)
5. [Next.js 15 + App Router](#5-nextjs-15--app-router)
6. [Estado e dados (TanStack Query + Contextos)](#6-estado-e-dados-tanstack-query--contextos)
7. [Camada de serviços (API)](#7-camada-de-serviços-api)
8. [Formulários (React Hook Form + Zod)](#8-formulários-react-hook-form--zod)
9. [Mock com MSW](#9-mock-com-msw)
10. [Testes E2E com Playwright](#10-testes-e2e-com-playwright)
11. [Estilo e tema](#11-estilo-e-tema)
12. [Ambiente e configuração](#12-ambiente-e-configuração)
13. [Segurança](#13-segurança)
14. [Convenções e regras de ouro](#14-convenções-e-regras-de-ouro)
15. [Qualidade e ferramentas](#15-qualidade-e-ferramentas)
16. [Anexos](#16-anexos)

---

## 1. Visão geral da stack

| Camada | Tecnologia | Versão | Papel |
|---|---|---|---|
| Framework | **Next.js** | `15.0.3` (fixo) | App Router, SSR, proxy de dev |
| UI | **React / React DOM** | `^18.3.1` | Componentes |
| Linguagem | **TypeScript** | `^5.6.3` | Tipagem estática (`strict`) |
| Estilo | **Tailwind CSS** | `^3.4.14` | Utilitários + design tokens |
| Pós-processamento | **PostCSS + Autoprefixer** | `^8.4.47` / `^10.4.20` | Build do CSS |
| Ícones | **lucide-react** | `^0.453.0` | Ícones SVG |
| Dados/estado servidor | **@tanstack/react-query** | `^5.59.0` | Cache, fetching, mutations |
| Devtools | **@tanstack/react-query-devtools** | `^5.59.0` | Inspeção de cache (dev) |
| Formulários | **react-hook-form** | `^7.53.1` | Estado e validação |
| Resolver | **@hookform/resolvers** | `^3.9.1` | Integração Zod ↔ RHF |
| Validação | **zod** | `^3.23.8` | Schemas de formulário/domínio |
| Mock de API | **msw** | `^2.6.4` | Service Worker de mock |
| Testes E2E | **@playwright/test** | `^1.63.0` | Testes de ponta a ponta |
| Lint | **ESLint + eslint-config-next** | `^9.12.0` / `15.0.3` | Regras Next/Core Web Vitals |
| Tipos Node | **@types/node** | `^22.7.5` | Tipos de runtime |

**Decisões notáveis**

- **React 18** (não 19) — compatível com Next 15.0.3.
- **Next.js com versão fixa** (sem `^`) para builds reprodutíveis.
- **`fetch` nativo** — sem Axios.
- **Zod só em formulários/regras de UI** — respostas de API são tipadas, não validadas em runtime.
- **MSW ligado por padrão em dev** — permite rodar o app sem backend.
- **Testes E2E contra a API real** — MSW desligado no `.env.local` de teste.

---

## 2. Pré-requisitos e scripts

```bash
node >= 20        # recomendado (Next 15)
npm >= 10
```

| Script | Comando | Uso |
|---|---|---|
| `dev` | `next dev` | Desenvolvimento (porta 3000) |
| `build` | `next build` | Build de produção |
| `start` | `next start` | Servir o build |
| `lint` | `next lint` | ESLint |
| `typecheck` | `tsc --noEmit` | Checagem de tipos |
| `msw:init` | `msw init public/ --save` | Regera o `mockServiceWorker.js` |
| `e2e` | `playwright test` | Todos os testes E2E |
| `e2e:smoke` | `playwright test e2e/smoke.spec.ts` | Smoke tests |
| `e2e:fluxos` | `playwright test e2e/fluxos.spec.ts` | Fluxos principais |
| `e2e:report` | `playwright show-report` | Abre relatório HTML |

---

## 3. Arquitetura em camadas

```
┌──────────────────────────────────────────────────────────────┐
│ src/app/                 Rotas (Server Components finos)     │
│   page.tsx → metadata + composição de shells + *Client        │
└───────────────────────────┬──────────────────────────────────┘
                            │
┌───────────────────────────▼──────────────────────────────────┐
│ src/components/          UI (ui/ + domínio + shells)         │
│   ui/ (primitivos) · estabelecimentos/ · produtos/ · estoque/ │
│   conta/ · auth/ · providers/                                 │
└───────────────────────────┬──────────────────────────────────┘
                            │ hooks
┌───────────────────────────▼──────────────────────────────────┐
│ src/hooks/               Estado cliente + React Query        │
│   useProdutos · useEstoque · useEstabelecimentos · useToast   │
└───────────────────────────┬──────────────────────────────────┘
                            │ chamadas
┌───────────────────────────▼──────────────────────────────────┐
│ src/services/api/        I/O HTTP (funções puras)            │
│   client.ts (apiFetch) · <recurso>.ts · tipos.ts             │
└───────────────────────────┬──────────────────────────────────┘
                            │ HTTP (ou MSW)
                          API / MSW
```

**Regras estruturais**

- Componentes **não** chamam `apiFetch` diretamente: sempre via hook/service.
- Services **não** conhecem React: são funções puras que delegam a `apiFetch<T>`.
- Hooks encapsulam `useQuery`/`useMutation` e expõem a API tipada.
- Páginas são **finas**: metadata + guards/shells + um componente cliente.
- Tipos de contrato ficam **centralizados** em `src/services/tipos.ts`.

---

## 4. Estrutura de pastas

```
.
├─ src/
│  ├─ app/                      # App Router
│  │  ├─ layout.tsx             # Fonte, metadata, anti-FOUC, Providers
│  │  ├─ providers.tsx          # QueryClient + Toast + Usuário + Estabelecimento + MSW
│  │  ├─ globals.css            # Tokens do design system (light/dark/tema por tipo)
│  │  ├─ page.tsx               # Landing (client)
│  │  ├─ entrar/                # Login
│  │  ├─ conta/nova/            # Cadastro
│  │  ├─ conta/estabelecimentos/ # Minha conta
│  │  ├─ estabelecimentos/      # Lista, novo, [id]
│  │  ├─ produtos/              # Catálogo
│  │  └─ estoque/               # Estoque
│  ├─ components/
│  │  ├─ ui/                    # 15 primitivos (design system)
│  │  ├─ auth/                  # AuthGuard
│  │  ├─ providers/             # Usuario, Estabelecimento, Sidebar
│  │  ├─ estabelecimentos/      # Domínio
│  │  ├─ produtos/              # Domínio
│  │  ├─ estoque/               # Domínio
│  │  ├─ conta/                 # LoginForm, NovaContaForm, UsuarioMenu
│  │  ├─ AppShell.tsx           # Shell autenticado (sidebar + topbar)
│  │  ├─ TopBar.tsx
│  │  └─ PageShell.tsx          # Largura/limites de conteúdo
│  ├─ hooks/                    # React Query + estado + toast + tema
│  ├─ lib/                      # utils, regras puras, MSW
│  │  ├─ utils.ts
│  │  ├─ estabelecimento-mercado.ts
│  │  └─ msw/{browser,handlers,data/seed}.ts
│  └─ services/
│     ├─ tipos.ts               # Fonte única dos tipos da API
│     └─ api/{client,index,<recurso>}.ts
├─ e2e/                         # Playwright (specs + helpers)
├─ public/mockServiceWorker.js
├─ docs/                        # Esta documentação
├─ next.config.ts
├─ tailwind.config.ts
├─ postcss.config.mjs
├─ playwright.config.ts
└─ tsconfig.json
```

---

## 5. Next.js 15 + App Router

### 5.1 Rotas

| Rota | Tipo | Conteúdo |
|---|---|---|
| `/` | Client | Landing/apresentação |
| `/entrar` | Server (`async`) | Login; lê `searchParams` (Promise) para `?redirect=` |
| `/conta/nova` | Server | Cadastro |
| `/conta/estabelecimentos` | Server | Minha conta |
| `/estabelecimentos` | Server | Lista |
| `/estabelecimentos/novo` | Server | Criação |
| `/estabelecimentos/[id]` | Client | Detalhe/edição |
| `/produtos` | Server | Catálogo |
| `/estoque` | Server | Estoque |

> Não há `middleware.ts`, `loading.tsx`, `error.tsx`, `not-found.tsx` nem route handlers. O tratamento de carregamento/erro é feito nos componentes clientes.

### 5.2 Padrão “página fina” (Server Component + cliente)

```tsx
// src/app/produtos/page.tsx  (Server Component)
import type { Metadata } from 'next';
import { AuthGuard } from '@/components/auth/AuthGuard';
import { AppShell } from '@/components/AppShell';
import { PageShell } from '@/components/PageShell';
import { ProdutoCatalogoClient } from '@/components/produtos/ProdutoCatalogoClient';

export const metadata: Metadata = { title: 'Catálogo — Compra Fácil' };

export default function ProdutosPage() {
  return (
    <AuthGuard>
      <AppShell>
        <PageShell variant="list">
          <ProdutoCatalogoClient />
        </PageShell>
      </AppShell>
    </AuthGuard>
  );
}
```

- Toda a interatividade fica no componente `*Client` (`'use client'`).
- Páginas protegidas seguem exatamente a composição `AuthGuard → AppShell → PageShell → *Client`.
- Em Next 15, `searchParams` é uma **Promise**:

```tsx
export default async function EntrarPage({
  searchParams,
}: {
  searchParams: Promise<{ redirect?: string }>;
}) {
  const { redirect } = await searchParams;
  return <LoginForm redirect={redirect} />;
}
```

### 5.3 `layout.tsx`

- Server Component.
- Fonte **Inter** via `next/font/google`, `subsets: ['latin']`, `display: 'swap'`, `variable: '--font-inter'`.
- `metadata` (título/descrição) e `viewport` (`maximumScale: 5`).
- `<html lang="pt-BR" suppressHydrationWarning className={inter.variable}>`.
- **Script inline anti-FOUC** no `<head>`: lê `localStorage['ds-theme']` e aplica `.dark` antes da hidratação, com fallback para `prefers-color-scheme`.
- `<Providers>{children}</Providers>` no `<body>`.

### 5.4 `providers.tsx`

Ordem de composição:

```
QueryClientProvider
└─ ToastProvider
   └─ UsuarioProvider
      └─ EstabelecimentoProvider
         └─ children
+ ReactQueryDevtools (apenas NODE_ENV === 'development')
```

- `QueryClient` **SSR-safe**: instância nova no servidor; singleton no browser.
- Gate do MSW: a árvore só renderiza após `worker.start()` (evita flash de mock). Enquanto isso, mostra `MswLoading` (`role="status"`, `aria-live`).
- `NEXT_PUBLIC_ENABLE_MSW !== 'false'` liga o mock.

### 5.5 `next.config.ts`

```ts
const API_PROXY_TARGET =
  process.env.API_PROXY_TARGET?.replace(/\/$/, '') ?? 'http://localhost:5115';

const nextConfig: NextConfig = {
  reactStrictMode: true,
  experimental: { typedRoutes: false },
  async rewrites() {
    return [
      { source: '/api/:path*',     destination: `${API_PROXY_TARGET}/api/:path*` },
      { source: '/uploads/:path*', destination: `${API_PROXY_TARGET}/uploads/:path*` },
      { source: '/icones/:path*',  destination: `${API_PROXY_TARGET}/icones/:path*` },
      { source: '/health',         destination: `${API_PROXY_TARGET}/health` },
    ];
  },
  async headers() {
    return [{
      source: '/(.*)',
      headers: [
        { key: 'X-Content-Type-Options', value: 'nosniff' },
        { key: 'X-Frame-Options', value: 'DENY' },
      ],
    }];
  },
};
```

- **Proxy de dev**: o browser chama a mesma origem (`/api`, `/uploads`, `/icones`) e o Next encaminha para a API real — evita CORS (backend *fail-closed*) e serve mídias.
- `API_PROXY_TARGET` é **server-side** (não `NEXT_PUBLIC_*`).
- Headers de segurança globais: `nosniff` e `DENY`.
- Não usa `images`, `transpilePackages` nem `output`.

### 5.6 `tsconfig.json`

| Opção | Valor |
|---|---|
| `target` | `ES2022` |
| `module` / `moduleResolution` | `esnext` / `bundler` |
| `strict` | `true` |
| `noUncheckedIndexedAccess` | `true` |
| `noImplicitOverride` | `true` |
| `forceConsistentCasingInFileNames` | `true` |
| `jsx` | `preserve` |
| `noEmit` | `true` |
| Path alias | `"@/*": ["./src/*"]` |
| Plugin | `next` |
| `exclude` | `node_modules`, `.next`, `out`, `public/mockServiceWorker.js` |

> `noUncheckedIndexedAccess` força a lidar com índices possivelmente indefinidos (o código usa `!`/`??` pontualmente). Mantenha isso em projetos novos.

---

## 6. Estado e dados (TanStack Query + Contextos)

### 6.1 Configuração do React Query

```ts
new QueryClient({
  defaultOptions: {
    queries: {
      staleTime: 30_000,        // 30s
      gcTime: 5 * 60_000,       // 5min
      refetchOnWindowFocus: false,
      retry: 1,
    },
    mutations: { retry: 0 },
  },
});
```

- Padrão SSR-safe: `getQueryClient()` cria nova instância no servidor e reutiliza um singleton `browserQueryClient` no cliente.

### 6.2 Padrão de hooks

Cada recurso tem seu arquivo `src/hooks/use<Recurso>.ts` com:

1. **Factory de keys** exportada (`<recurso>Keys`) com chaves hierárquicas.
2. **Queries** (`useX`) com `enabled` baseado no `estabelecimentoId`.
3. **Mutations** (`useCriarX`, `useAtualizarX`, `useExcluirX`…) com invalidação no `onSuccess`.

```ts
export const produtosKeys = {
  all: (estabelecimentoId: string) => ['produtos', estabelecimentoId] as const,
  list: (estabelecimentoId: string, params: ListarProdutosParams) =>
    ['produtos', estabelecimentoId, 'list', params] as const,
  detail: (estabelecimentoId: string, id: string) =>
    ['produtos', estabelecimentoId, 'detail', id] as const,
};

export function useProdutos(estabelecimentoId: string | null, params: ListarProdutosParams) {
  return useQuery({
    queryKey: produtosKeys.list(estabelecimentoId ?? '__none__', params),
    queryFn: () => produtosApi.listarProdutos(estabelecimentoId as string, params),
    enabled: Boolean(estabelecimentoId),
    placeholderData: keepPreviousData, // paginação sem “piscar”
  });
}
```

**Convenções**

- `estabelecimentoId` é sempre o **primeiro parâmetro** dos hooks de domínio.
- Use `enabled: Boolean(estabelecimentoId)` para evitar requests sem tenant.
- Paginação usa `placeholderData: keepPreviousData`.
- `staleTime` específico quando o dado muda pouco (categorias: 5min; emojis: 10min).
- Invalidação **granular** (`produtosKeys.all(estabelecimentoId)`) e helpers cross-recurso:
  - `invalidarEstoque(...)` (resumo + produtos + movimentações)
  - `invalidarTenant(...)` (exclusões/restaurações)

### 6.3 Hooks disponíveis

| Hook | Responsabilidade |
|---|---|
| `useUsuario` | Fachada do `UsuarioProvider` (sessão) |
| `useEstabelecimento` | Fachada do `EstabelecimentoProvider` (tenant ativo) |
| `useEstabelecimentos` | Lista/detalhe + CRUD + ativar/desativar |
| `useProdutos` | Lista/detalhe + CRUD + lote + export/import/template |
| `useEstoque` | Resumo, alertas, movimentações, ajuste, NF, inventário |
| `useCategorias` | CRUD/ativar/desativar categorias |
| `useEmojis` | Catálogo (100 itens, 10min) |
| `useExclusao` | Exclusão/restauração lógica (tenant e produtos em lote) |
| `useUploadFoto` | Upload de foto (multipart) |
| `useProdutoFiltros` | Filtros + debounce de busca (300ms) + reset de página |
| `useProdutosSelecionados` | `Set<string>` de seleção em lote |
| `useTema` | Tema light/dark (localStorage `ds-theme`) |
| `useToast` | Toasts (success/error/warning/info) |

### 6.4 Contextos e persistência

| Contexto | Arquivo | Expõe | Persistência |
|---|---|---|---|
| `UsuarioProvider` | `components/providers/UsuarioProvider.tsx` | `usuario`, `autenticado`, `carregando`, `entrar`, `criarConta`, `definirUsuario`, `sair` | `localStorage['cf-usuario-atual']` |
| `EstabelecimentoProvider` | `components/providers/EstabelecimentoProvider.tsx` | `ativo`, `lista`, `listaCompleta`, `carregando`, `semEstabelecimentos`, `erro`, `definir`, `recarregar` | `localStorage['cf-estabelecimento-ativo']` + `data-tipo` no `<html>` |
| `SidebarProvider` | `components/providers/SidebarProvider.tsx` | `collapsed`, `toggleCollapsed`, `mobileOpen`, `openMobile`, `closeMobile` | `localStorage['cf-sidebar-collapsed:v1']` |

**Comportamentos importantes**

- `UsuarioProvider` hidrata no `useEffect`, sincroniza entre abas via evento `storage` e faz **auto-login** após criar conta.
- `EstabelecimentoProvider` busca até 100 estabelecimentos ativos, auto-seleciona o primeiro, reseta ao trocar de usuário, sincroniza entre abas e aplica `data-tipo`.
- Os hooks de contexto **lançam erro** quando usados fora do provider.
- `SidebarProvider` é montado **dentro** do `AppShell` (escopo do shell autenticado).

---

## 7. Camada de serviços (API)

### 7.1 `client.ts` — `apiFetch`

- `BASE_URL = NEXT_PUBLIC_API_URL` (sem barra final) ou `/api` (proxy mesma origem).
- `apiFetch<T>(path, options)`:
  - monta query string (omite `''`, `null`, `undefined`);
  - `Accept: application/json`; `Content-Type: application/json` apenas quando há body e **não** é `FormData`;
  - **timeout padrão de 20s** via `AbortController` (`timeoutMs` customizável);
  - `responseType: 'json' | 'text' | 'blob'` (downloads usam `blob`, export/import têm timeouts maiores — 60s/120s);
  - `204` → `undefined`.
- **Sem header de autenticação global.** A sessão é local; o único header de identidade é `X-Usuario-Id`, enviado pontualmente em exclusões.

### 7.2 Erros padronizados

A API (real e mock) responde erros como `Notificacao[]`:

```ts
interface Notificacao {
  codigo: string;
  mensagem: string;
  campo: string | null;
}
```

`client.ts` normaliza:

- array direto de notificações;
- envelope `{ notificacoes: [...] }`;
- envelope `LoteResponse` (`{ erros: [{ id, mensagem }] }`);
- fallback `ERRO_DESCONHECIDO`.

`ApiException` carrega `status` + `notificacoes`. Casos especiais:

- timeout → `status 0`, `codigo: 'TIMEOUT'`;
- falha de rede → `status 0`, `codigo: 'ERRO_REDE'`.

Helper para UI:

```ts
const api = toApiError(err);         // { status, notificacoes }
toast.erro('Falha', api.notificacoes[0]?.mensagem);
form.setError(n.campo as keyof Values, { message: n.mensagem });
```

### 7.3 Padrão de um service

Um arquivo por recurso; funções puras; `BASE` local; tipos de `../tipos`.

```ts
// src/services/api/estabelecimentos.ts
import { apiFetch } from './client';
import type { Estabelecimento, Paginacao, ListarEstabelecimentosParams } from '../tipos';

const BASE = '/estabelecimentos';

export function listarEstabelecimentos(params: ListarEstabelecimentosParams = {}) {
  return apiFetch<Paginacao<Estabelecimento>>(BASE, {
    query: params as unknown as Record<string, string | number | undefined | null>,
  });
}

export function criarEstabelecimento(payload: CriarEstabelecimentoCommand) {
  return apiFetch<Estabelecimento>(BASE, { method: 'POST', body: JSON.stringify(payload) });
}
```

`src/services/api/index.ts` reexporta namespaced:

```ts
export * as produtosApi from './produtos';
export * as estabelecimentosApi from './estabelecimentos';
// ...
export { ApiException, toApiError, apiFetch } from './client';
```

| Service | Escopo |
|---|---|
| `estabelecimentos.ts` | CRUD + ativar/desativar |
| `produtos.ts` | Rotas aninhadas `/estabelecimentos/:id/produtos`, lote, export/import/template |
| `estoque.ts` | Ajuste, movimentações, resumo, alerta, notas fiscais, inventários |
| `categorias.ts` / `emojis.ts` | Catálogos |
| `usuarios.ts` | Login/cadastro |
| `fotos.ts` | Upload multipart |
| `exclusao.ts` | Exclusão/restauração lógica (header `X-Usuario-Id`) |

### 7.4 `tipos.ts` — fonte única de tipos

- ~435 linhas com enums/unions, entidades, commands, params, envelopes (`Paginacao<T>`, `LoteResponse`, `ImportacaoResponse`) e erros.
- Cabeçalho documenta a **sincronia com os contratos OpenAPI** (`.ai/artifacts/contratos/...`, REQ-001…REQ-014, `swagger.json`).
- Respostas são tipadas com `as T` (sem validação runtime). **Padrão:** ao mudar o contrato, atualize `tipos.ts` e mantenha o mock em sincronia.

---

## 8. Formulários (React Hook Form + Zod)

**Padrão:** schema **local no topo do componente** (não há pasta de schemas).

```tsx
'use client';

import { useForm } from 'react-hook-form';
import { zodResolver } from '@hookform/resolvers/zod';
import { z } from 'zod';
import { Input } from '@/components/ui/Input';
import { Button } from '@/components/ui/Button';

const schema = z.object({
  nome: z.string().min(3, 'Nome deve ter no mínimo 3 caracteres.'),
  preco: z.coerce.number().positive('Preço deve ser maior que zero.'),
});

type Values = z.infer<typeof schema>;

export function MeuForm() {
  const form = useForm<Values>({
    resolver: zodResolver(schema),
    defaultValues: { nome: '', preco: 0 },
    mode: 'onBlur',
  });

  const onSubmit = form.handleSubmit(async (values) => {
    try {
      await salvar(values);
    } catch (err) {
      const api = toApiError(err);
      for (const n of api.notificacoes) {
        if (n.campo) form.setError(n.campo as keyof Values, { type: 'server', message: n.mensagem });
      }
    }
  });

  return (
    <form noValidate onSubmit={onSubmit}>
      <Input label="Nome" {...form.register('nome')} erro={form.formState.errors.nome?.message} />
      <Input label="Preço" type="number" {...form.register('preco')} erro={form.formState.errors.preco?.message} />
      <Button type="submit" loading={form.formState.isSubmitting}>Salvar</Button>
    </form>
  );
}
```

**Convenções**

- `mode: 'onBlur'`; `<form noValidate>`.
- Mensagens **em português** e inline no schema.
- Erros de UI vão para `erro` dos campos `ui/Input|Select|Textarea`.
- Erros de servidor viram erros de campo (`form.setError(campo)`) ou `form.setError('root', ...)`.
- Regras compartilhadas/complexas vão para `src/lib` como módulo puro — referência: `src/lib/estabelecimento-mercado.ts` (schema Zod, mensagens, máscaras e mapeamento UI↔API, sem React).
- Uso de `z.coerce.number()` para inputs numéricos; `.refine`/`.superRefine` para regras cruzadas.

**Onde há formulários:** `LoginForm`, `NovaContaForm`, `ProdutoFormModal`, `EstabelecimentoFormModal`, `DadosMercadoFields`, `EstoqueAjusteModal`, `EstoqueAlertaModal`, `NotaFiscalModal`.

---

## 9. Mock com MSW

- `msw` em `devDependencies`; worker em `public/mockServiceWorker.js`.
- `package.json` declara `"msw": { "workerDirectory": ["public"] }`; `npm run msw:init` regenera o worker.
- **Ativação:** `NEXT_PUBLIC_ENABLE_MSW !== 'false'` (ligado por padrão).
- `providers.tsx` importa dinamicamente `@/lib/msw/browser` e chama:

```ts
await worker.start({
  onUnhandledRequest: 'bypass',
  serviceWorker: { url: '/mockServiceWorker.js' },
});
```

- `src/lib/msw/handlers.ts` (~70 KB, **47 handlers**) espelha o contrato:
  - `/health`, usuários (login 401/403/409), estabelecimentos (incl. dados de mercado), categorias, emojis, fotos (multipart);
  - produtos (paginação/filtros/busca, CRUD, lotes, export CSV/XLSX/PDF, import/template);
  - estoque (ajuste, movimentações, resumo, alerta, NF, inventário);
  - exclusão/restauração lógica.
- Estado **in-memory** (`Set` de excluídos), validações retornando `Notificacao[]` e `delay(...)` para simular latência.
- `src/lib/msw/data/seed.ts` (~18 KB): usuários (`maria@exemplo.com` / `Senha@123`), estabelecimentos, categorias, 100 emojis, produtos, movimentações e alertas.

**Regras**

- Mock e backend devem falar **o mesmo contrato** (incluindo envelopes de erro e regras de negócio).
- Nunca devolver senha em respostas (`usuarioPublico`).
- Ao criar um endpoint real, crie o handler correspondente.

---

## 10. Testes E2E com Playwright

**`playwright.config.ts`**

| Config | Valor |
|---|---|
| `testDir` | `./e2e` |
| `timeout` / `expect` | 30s / 7s |
| `fullyParallel` / `workers` / `retries` | `false` / `1` / `0` |
| `baseURL` | `http://localhost:3200` |
| `trace` / `screenshot` / `video` | `retain-on-failure` / `only-on-failure` / `off` |
| Project | `chromium` (Desktop Chrome) |
| `webServer` | `npm run dev -- -p 3200` (reuseExistingServer, 90s) |

> Os testes rodam **contra a API real** (`:5115`), com `NEXT_PUBLIC_ENABLE_MSW=false` no `.env.local`.

**Specs** (`e2e/`)

| Spec | Cobre |
|---|---|
| `smoke.spec.ts` | Rotas públicas/protegidas renderizam; redirect de rota protegida |
| `auth.spec.ts` | Cadastro, login 401/válido, logout, `?redirect=`, isolamento de tenant |
| `fluxos.spec.ts` | Catálogo, busca, filtros, criação, upload, emoji, lote, export, troca de tenant |
| `estoque.spec.ts` | KPIs, ajuste rápido, NF, alerta, inventário, movimentações |
| `estabelecimentos-mercado.spec.ts` | Regras dos dados de mercado, wizard, validações, responsividade, a11y |
| `exclusao.spec.ts` | Exclusão lógica em lote, rollback tudo-ou-nada, cascata |
| `menu-lateral.spec.ts` | Sidebar desktop, collapse persistido, drawer mobile |
| `console-clean.spec.ts` | Zero `console.error` real nas rotas |

**Helpers** (`e2e/helpers.ts`)

- Provisionamento via API: `criarUsuarioViaApi`, `criarEstabelecimentoViaApi`, `provisionarTenantComProdutos`.
- UI: `autenticar`, `sair`, `aguardarTenant`, `aguardarCatalogo`.
- Diagnóstico: `coletarErros`/`coletarErrosRigoroso` (whitelist mínima de ruído de dev).
- Dados únicos: `usuarioUnico`, `skuUnico`.

**Artefatos:** `test-results/` e `playwright-report/` (ambos no `.gitignore`).

---

## 11. Estilo e tema

- **Tailwind CSS v3** (`darkMode: 'class'`), PostCSS + Autoprefixer, sem plugins.
- Tokens `ds-*` via CSS Variables em `src/app/globals.css` (light `.dark` e `[data-tipo]`).
- Tema: classe `dark` no `<html>`, persistida em `ds-theme`, com script anti-FOUC.
- `useTema` + `ThemeToggle` alternam o tema.
- Detalhes completos de tokens, componentes e acessibilidade: **[`DESIGN-SYSTEM.md`](./DESIGN-SYSTEM.md)**.

---

## 12. Ambiente e configuração

`.env.local.example`:

| Variável | Padrão | Escopo | Descrição |
|---|---|---|---|
| `NEXT_PUBLIC_API_URL` | `/api` | Browser | Base da API. Modo **(A)** proxy relativo (recomendado) ou **(B)** direto (`http://localhost:5115/api` + CORS no backend) |
| `API_PROXY_TARGET` | `http://localhost:5115` | Server | Alvo dos rewrites do Next. **Não** é `NEXT_PUBLIC_*` |
| `NEXT_PUBLIC_ENABLE_MSW` | `true` | Browser | `false` desliga o mock (API real; usado no E2E) |
| `NEXT_PUBLIC_ESTABELECIMENTO_ID_PADRAO` | vazio | Browser | Documentada, mas não usada no código atual (auto-seleção é feita pelo provider) |

- `.env*` no `.gitignore` (exceto o `.example`).
- O `.env.local` de desenvolvimento/E2E usa `NEXT_PUBLIC_ENABLE_MSW=false` para bater na API real.

---

## 13. Segurança

**O que já existe**

- Proxy de dev evita CORS e mantém a API *fail-closed*.
- Headers globais `X-Content-Type-Options: nosniff` e `X-Frame-Options: DENY`.
- Sanitização de redirect no login (`destinoSeguro`): aceita apenas paths internos e bloqueia `//`.
- Exclusões enviam `X-Usuario-Id` explicitamente.
- Nenhuma credencial é embutida no bundle (apenas `NEXT_PUBLIC_*` não sensível).

**Modelo de autenticação atual (importante)**

- Sessão **client-side**: `LoginResponse` no `localStorage` (`cf-usuario-atual`).
- **Não há** JWT, cookies `HttpOnly`, `middleware.ts` nem validação server-side por request.
- `AuthGuard` protege a UI (redireciona para `/entrar`), mas não é uma barreira de segurança de servidor.

> **Recomendação para novos projetos com requisitos reais de segurança:** evoluir para sessão em cookie `HttpOnly`/`Secure`, validação no servidor (middleware/route handlers) e autorização por tenant no backend. O padrão atual é adequado para o estágio do produto, mas não substitui autenticação de servidor.

---

## 14. Convenções e regras de ouro

### Nomenclatura

- **Arquivos de componentes:** `PascalCase.tsx` (`ProdutoTabela.tsx`).
- **Hooks:** `use<Recurso>.ts` (`useProdutos.ts`).
- **Services:** `<recurso>.ts` (`estabelecimentos.ts`).
- **Props e tipos de domínio em português:** `variante`, `tamanho`, `erro`, `iconeEsquerda`, `onFechar`, `fecharComEsc`.
- **Constantes:** `UPPER_SNAKE_CASE` (`BASE`, `SIDEBAR_ITEMS`, `DEFAULT_TIMEOUT_MS`).
- **Booleanos:** prefixos `is`/`tem`/`sem`/`carregando`/`ativo` (`isPending`, `semEstabelecimentos`).

### Estrutura

- Um componente por arquivo; named exports; sem `index.ts` de barril em `components/ui`.
- `'use client'` na primeira linha de todo componente/hook interativo.
- Páginas = Server Components finos; lógica em `*Client`.
- Tipos de API **somente** em `src/services/tipos.ts`.
- Regras puras compartilhadas em `src/lib`.

### Dados

- Não chame `apiFetch` em componentes — use hooks/services.
- Services não importam React.
- Todo hook de domínio recebe `estabelecimentoId` e usa `enabled`.
- Invalide cache no `onSuccess` das mutations.
- Erros sempre via `ApiException` → `toApiError` → `toast`/`form.setError`.

### UI

- Use tokens `ds-*`; nunca hex solto (exceto metadados por tipo em `utils.ts`).
- Use os primitivos de `components/ui` antes de reimplementar.
- Acessibilidade obrigatória (ver checklist no `DESIGN-SYSTEM.md`).
- Feedback de ação: toast de sucesso/erro; estados de carregamento com skeleton/spinner.

### O que **evitar**

- ❌ `dark:` do Tailwind (use `.dark` + variáveis).
- ❌ Estilos duplicados de tabela/card/modal (extraia/use os padrões).
- ❌ Dropdowns reimplementados à mão.
- ❌ Validar resposta da API com Zod sem atualizar `tipos.ts`.
- ❌ Sessão/token em `localStorage` em produtos com requisitos de segurança elevados (ver §13).

---

## 15. Qualidade e ferramentas

- **ESLint:** `next/core-web-vitals`; única regra custom `react/no-unescaped-entities: off`.
- **TypeScript:** `strict` + `noUncheckedIndexedAccess` + `noImplicitOverride`.
- **Scripts de verificação recomendados antes de PR:**
  ```bash
  npm run lint
  npm run typecheck
  npm run build
  npm run e2e
  ```
- **Devtools:** React Query Devtools em desenvolvimento.
- **Gitignore:** `.next`, `node_modules`, `.env*` (exceto example), `test-results/`, `playwright-report/`, `playwright/.cache/`, `blob-report/`.

---

## 16. Anexos

### 16.1 Pasta `.ai/` — framework de agentes

O repositório adota um framework de desenvolvimento orientado por agentes de IA (documentação densa, em pt-BR):

| Pasta | Conteúdo |
|---|---|
| `.ai/agents/` | 21 arquivos: orquestrador, implementador, validador, catálogo, política de modelos, permissões, pipeline |
| `.ai/protocol/` | 18 arquivos: protocolo, workflow, handoff, permissões, regras, falhas, retry |
| `.ai/framework/` | README, runbook, evolução |
| `.ai/artifacts/` | Contratos OpenAPI por REQ, implementação, memória do projeto, decisões |
| `.ai/plans/` | Planos/relatórios por demanda (REQ-001…REQ-010) |
| `.ai/runtime/` | Eventos, handoffs e fila por REQ |
| `.ai/skills/` | Skills de arquiteto, implementador e validador frontend |
| `.ai/templates/` | 30 templates |

> `src/services/tipos.ts` referencia `.ai/artifacts/contratos/...` como fonte canônica dos contratos. Projetos que adotarem o framework devem manter essa rastreabilidade.

### 16.2 `prototipo/`

- `prototipo/apresentacao-cliente.html` (~497 KB): apresentação estática do produto para o cliente, fora do build do Next.

### 16.3 `public/`

- `public/mockServiceWorker.js`: worker do MSW (não versionar edições manuais; regenere com `msw:init`).

---

## Resumo executivo

| Pergunta | Resposta |
|---|---|
| Framework? | Next.js 15.0.3 (App Router) + React 18.3 |
| Linguagem? | TypeScript `strict` |
| Estilo? | Tailwind 3 + CSS Variables (`ds-*`) |
| Dados? | TanStack Query 5 + contextos (usuário/tenant/sidebar) |
| Formulários? | React Hook Form + Zod |
| Mock? | MSW 2 (ligado por padrão) |
| Testes? | Playwright E2E contra API real |
| HTTP? | `fetch` nativo com timeout, `ApiException`/`Notificacao[]` |
| Tipos de API? | `src/services/tipos.ts` (fonte única, sincronizada com OpenAPI) |
| Auth? | Sessão client-side em `localStorage` + `AuthGuard` (evoluir para cookie/servidor em projetos com requisitos de segurança) |
