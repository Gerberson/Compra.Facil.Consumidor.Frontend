---
id: PROTOCOL-DECISION-044
tipo: decisao
status: ATIVO
req: REQ-004
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-044
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].
> Demanda: [[docs/plans/REQ-004|REQ-004]].

# PROTOCOL-DECISION-044 - Grafos padrao do pipeline frontend no roteamento

**Protocolo:** roteamento de especialistas, grafos de execucao.

**Problema:** o encadeamento das Skills de frontend
(`especialista-arquiteto-frontend → especialista-implementador-frontend → IMPLEMENTADOR →
especialista-validador-frontend → VALIDADOR`) existia apenas dentro das SKILLs do
projeto. O PUA nao modelava a etapa de **planejamento de implementacao** (IMPFE) e o
orquestrador nao tinha grafo padrao para demandas de frontend.

**Evidencia:** secoes "Alimenta" e "Pode executar em paralelo" das 3 SKILLs de
frontend; `roteamento-especialistas.md` sem grafo para feature frontend.

**Nova regra:**
1. `agents/roteamento-especialistas.md` registra o **Grafo padrao para feature
   frontend**, com dependencias e encaixe nas fases canonicas (ARQFE/IMPFE na Fase 9,
   IMPLEMENTADOR na Fase 15, VALFE/VALIDADOR na Fase 17).
2. ARQFE nunca executa em paralelo com IMPFE; VALFE nunca com a implementacao.
3. Fast-path SIMPLES (execucao-final.md secao 9.1) dispensa ARQFE/IMPFE/VALFE.

**Impacto:** selecao de Skills deterministica para demandas de frontend.

**Validacao:** exemplo worked 6 de `agents/orquestracao-skills.md`; caso similar:
feature frontend com API nova ⇒ `especialista-api` em paralelo com ARQFE (REQ-004, Ciclo 1).

**Status:** APROVADA (2026-12-07).
