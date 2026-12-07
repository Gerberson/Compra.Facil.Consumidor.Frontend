---
id: PROTOCOL-DECISION-041
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-041
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### PROTOCOL-DECISION-041 — Separacao entre ecossistema do PUA e artefatos do projeto

**Protocolo:** estrutura do vault `.ai/`, `scripts/check-*.ps1`, `.ai/INDEX.md`, `.ai/DASHBOARD.md`.

**Problema:** O vault `.ai/` misturava o **ecossistema do framework** (protocolo, agentes, Skills, templates) com os **artefatos de cada demanda** (planos, handoffs, analises, eventos, conhecimento). Consequencia: copiar o `.ai/` para outro projeto levava junto ~24.000 linhas de artefatos de um projeto anterior (REQ-001, KNW-001..011, 22 handoffs, eventos, coberturas), contaminando o novo projeto e impedindo versionar o framework de forma independente.

**Evidencia:** O vault tinha 210 arquivos / 63.394 linhas, dos quais 55 mencionavam demandas do projeto (24.142 linhas de artefato). Um teste de copia do vault inteiro para um projeto vazio revelava REQ-001, HANDOFF-*, KNW-* e mencoes a "Compra Facil"/"consumidor".

**Nova regra:**
1. O vault possui **duas raizes**:
   - `.ai/pua/` — **ecossistema portavel**: `protocol/`, `agents/`, `skills/`, `framework/`, `templates/`. Copiavel integralmente para outro projeto.
   - `.ai/docs/` — **artefatos do projeto**: `plans/`, `handoffs/`, `artifacts/`, `runtime/`, `contratos/`, `ignore/`. Especificos de cada projeto.
2. O caminho **normativo** (o que o agente le para decidir) fica em `pua/`; o caminho **de artefato** (o que a demanda produz) fica em `docs/`.
3. Os gates parametrizam o layout (`$layoutPlans`, `$layoutArtifacts`, `$layoutHandoffs`, `$layoutRuntime`, `$layoutPua`) em vez de hardcodar caminhos.
4. As referencias normativas nos documentos do `pua/` apontam para `.ai/docs/...` (caminho do artefato).
5. A **memoria do projeto** (`KNW-*`, `artifacts/projeto/`) fica em `docs/` — cada projeto acumula a sua. O `pua/` nao contem nenhum KNW.
6. O transporte do PUA para outro projeto e feito **copiando a pasta `pua/`** (escolha do usuario, D2-a). Submodulo git e pacote sao evolucoes futuras.
7. Documentacao historica do framework (`framework/decisoes/`, `framework/evolucao.md`) **mantem** as mencoes a REQ-001 — sao registros de por que cada decisao foi tomada, nao artefatos do projeto.

**Custo do transporte:** copiar `.ai/pua/` = 142 arquivos / 39.076 linhas, **0 contagem de projeto** (0 arquivos REQ-*, 0 HANDOFF-*, 0 KNW-*, 0 mencoes a "Compra Facil"/"consumidor").

**Compatibilidade:** A estrutura antiga (tudo em `.ai/<pasta>`) deixa de existir. Todos os gates foram ajustados e passam em 11/11 na estrutura nova. O conteudo dos documentos nao mudou (apenas caminhos).

**Impacto:** estrutura do vault; `scripts/check-all.ps1`, `check-vault.ps1`, `check-demand-complete.ps1`, `check-runtime.ps1`, `check-derived-origin.ps1`, `check-derived-globals.ps1`, `check-handoff-completeness.ps1`, `check-pattern-ids.ps1`, `check-template-refs.ps1`, `check-contract.ps1`, `check-coverage.ps1`; `.ai/INDEX.md`; `.ai/DASHBOARD.md`; 177 arquivos com wikilinks atualizados.

**Validacao (secao 7):**
- caso que originou: copia do `pua/` para pasta vazia => 0 contaminacao de projeto. ✅
- caso semelhante: vault completo na estrutura nova => `check-vault.ps1` PASS (200 arquivos, 0 links quebrados). ✅
- caso nao relacionado: `check-all.ps1` => PASS (11/11). ✅

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
