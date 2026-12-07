---
id: PROTOCOL-DECISION-042
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-042
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

# PROTOCOL-DECISION-042 - Scripts, home e templates no ecossistema; gates tolerantes

**Protocolo:** estrutura de `.ai/`, `scripts/`, `.ai/docs/INDEX.md`, gates.

**Problema:** A separacao inicial (PROTOCOL-DECISION-041) deixou **fora** de `pua/` tres
elementos que pertencem ao framework: os 12 gates (`scripts/`), a home do vault
(`INDEX.md`) e o dashboard (`DASHBOARD.md`). Copiar `pua/` para outro projeto perdia
o motor (gates) e a porta de entrada. Alem disso, os dois templates de plano viviam em
`docs/plans/` (que e do projeto), embora sejam modelos do framework.

**Evidencia:** Teste de copia de `pua/` para projeto vazio: os gates nao vinham junto,
porque estavam em `scripts/` na raiz do repo.

**Nova regra:**
1. `scripts/` -> `.ai/pua/scripts/`. Os scripts localizam a raiz do repositorio subindo
   a partir de `$PSScriptRoot` ate encontrar `.ai` — funciona em qualquer profundidade.
2. `INDEX.md` e `DASHBOARD.md` -> `.ai/docs/` (sao do **projeto**: listam REQ-001 e os
   artefatos desta demanda). O `pua/` ganha `README.md` generico: o que e o framework,
   como usar e como transportar.
3. `_template.md` e `_template-fast.md` -> `.ai/pua/templates/plano-demanda.md` e
   `plano-demanda-fast.md` (sao templates, portanto framework).
4. Gates tolerantes a projeto vazio (recem-copiado):
   - `check-type-file-match`: sem `src/` => PASS (nada a validar).
   - `check-handoff-completeness`: sem `docs/handoffs/` => PASS (nada a validar).
   - `check-vault`: nao valida wikilinks de `pua/templates/` (sao modelos; os links so
     existem quando o artefato e instanciado em `docs/`).
5. `.githooks/pre-commit` e `.github/workflows/ci.yml` apontam para `.ai/pua/scripts/check-all.ps1`.

**Evidencia de portabilidade:** copiar `.ai/pua/` para um projeto com `.ai/docs/` vazio
e rodar `check-all.ps1` => **9 PASS + 2 N/A** (contrato e cobertura nao se aplicam sem
artefatos). Nenhum erro de caminho.

**Compatibilidade:** O caminho de execucao muda: `scripts/check-all.ps1` ->
`.ai/pua/scripts/check-all.ps1`.

**Impacto:** `scripts/` (12 arquivos movidos), `.ai/docs/INDEX.md`, `.ai/docs/DASHBOARD.md`,
`.ai/pua/README.md` (novo), `.ai/pua/templates/plano-demanda.md`,
`plano-demanda-fast.md`, `.githooks/pre-commit`, `.github/workflows/ci.yml`,
`check-vault.ps1`, `check-type-file-match.ps1`, `check-handoff-completeness.ps1`,
`check-template-refs.ps1`.

**Validacao (secao 7):**
- caso que originou: `pua/` copiado para projeto vazio => 9 PASS + 2 N/A, sem erro de caminho. OK
- caso semelhante: repo atual => 11/11 PASS. OK
- caso nao relacionado: vault completo => 0 links quebrados. OK
