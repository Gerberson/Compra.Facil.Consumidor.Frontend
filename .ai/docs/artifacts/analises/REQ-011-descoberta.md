---
id: REQ-011-descoberta
tipo: analise
status: ATIVO
req: REQ-011
tags:
  - req/011
  - tipo/analise
  - status/ativo
---

# Descoberta — REQ-011

> Demanda: [[docs/plans/REQ-011|REQ-011]]

## 1. Objetivo da descoberta

Levantar o que é necessário para aplicar o mesmo design system do app do estabelecimento no app do consumidor.

## 2. Conhecimento aplicado

KNW_USADOS: NENHUM

O vault do consumidor não possui índice de conhecimento populado para frontend; por isso a descoberta foi feita diretamente sobre os repositórios.

## 3. Fontes inspecionadas

| Fonte | Caminho | Evidência |
| --- | --- | --- |
| App do estabelecimento — design system | `Compra.Facil.Estabelecimento.Frontend/src/app/globals.css` | 29 tokens `--ds-*`, light e dark |
| App do estabelecimento — mapeamento Tailwind | `.../tailwind.config.ts` | cores `ds-*`, sombras `ds-card/float/modal/glow`, raios `ds-sm/md/lg/xl`, keyframes |
| App do estabelecimento — primitivos | `.../src/components/ui/` | 15 componentes |
| App do estabelecimento — shell | `.../src/components/{AppShell,TopBar,PageShell}.tsx` | sidebar + drawer + topbar |
| App do estabelecimento — HTTP | `.../src/services/api/client.ts` | `apiFetch`, `ApiException`, `Notificacao[]` |
| Protótipo | `.../prototipo/apresentacao-cliente.html` | 21 telas do consumidor, 4 com versão desktop |
| Backend do consumidor | `http://localhost:5116/openapi/v1.json` | 51 operações em `/api/v1` |
| Contrato canônico | `.ai/pua` e `contratos/` | README do framework e OpenAPI |

## 4. Achados

1. O design system portado usa âmbar (`#d97706`); o protótipo do consumidor usa emerald (`#059669`) em cerca de 9 trechos hardcoded.
2. O app do estabelecimento possui uma única `apiFetch` baseada em `Notificacao[]`; o consumidor expõe `ProblemDetails` com `errors` e `notificacoes`.
3. O contrato do consumidor exige `X-User-Id` em 40 rotas e aceita `X-Correlation-Id`.
4. O consumidor expõe 51 operações em 13 grupos; a busca global é `GET /api/v1/catalogo/produtos`.
5. O contrato do consumidor não expõe nota nem distância de mercado.
6. O vault do consumidor não possui skills de frontend; apenas skills de backend.
7. O protótipo tem 17 telas apenas na versão mobile; 4 telas têm versão desktop.

## 5. Conclusão da descoberta

A fundação necessária é: tokens emerald, 15 primitivos, shell próprio (sidebar e bottom nav), camada HTTP adaptada, MSW e uma tela piloto que prove a integração. As demais telas são demandas subsequentes.

## 6. Navegação

- [[docs/plans/REQ-011|REQ-011]]
- [[docs/artifacts/decisoes/REQ-011-decisoes|Decisões]]
