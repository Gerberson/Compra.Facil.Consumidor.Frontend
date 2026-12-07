---
id: REQ-011-decisoes
tipo: decisao
status: ATIVO
req: REQ-011
tags:
  - req/011
  - tipo/decisao
  - status/ativo
---

# Decisões — REQ-011

> Demanda: [[docs/plans/REQ-011|REQ-011]]

## ORCH-011-01

Título: Escopo da REQ-011 é a fundação

Decisão: entregar bootstrap, design system, primitivos, shell, camada HTTP, MSW, rotas stub e a tela piloto de busca. Demais telas em REQs seguintes.

Motivo: o requisito pede paridade do padrão visual; 21 telas numa demanda impedem validação confiável.

Impacto: roadmap de telas subsequentes.

Status: APROVADA

## ORCH-011-02

Título: Cor de marca emerald

Decisão: `--ds-brand` é `#059669` no tema claro e `#10b981` no tema escuro; o âmbar permanece apenas como `--ds-accent`.

Motivo: decisão do usuário em 2026-12-06.

Impacto: divergência intencional em relação ao app do estabelecimento.

Status: APROVADA

## ORCH-011-03

Título: Shell com bottom nav no mobile e sidebar no desktop

Decisão: bottom nav com 5 itens abaixo de `md` e sidebar acima de `md`.

Motivo: decisão do usuário em 2026-12-06, alinhada ao protótipo.

Impacto: `AppShell` próprio do consumidor.

Status: APROVADA

## ORCH-011-04

Título: Skills de frontend vindas do ecossistema do estabelecimento

Decisão: usar as skills canônicas de frontend do app do estabelecimento como dependência externa, sem alterar o framework do consumidor.

Motivo: adicionar skills ao vault exigiria evolução de framework com gate de canonicidade.

Impacto: dependência registrada e risco RISK-011-01.

Status: APROVADA

## Navegação

- [[docs/plans/REQ-011|REQ-011]]
- [[docs/artifacts/analises/REQ-011-descoberta|Descoberta]]
