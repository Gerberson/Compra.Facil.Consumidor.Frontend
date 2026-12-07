---
id: PROTOCOL-DECISION-047
tipo: decisao
status: ATIVO
req: REQ-004
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-047
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].
> Demanda: [[docs/plans/REQ-004|REQ-004]].

# PROTOCOL-DECISION-047 - Versao unica declarada e frontmatter em todas as SKILLs

**Protocolo:** versao do protocolo, convencao do vault.

**Problema:** `protocolo.md` declarava `versao: 1.0.0` e "Versão: 1.0.0" enquanto o
changelog registrava 1.0.1; as 3 SKILLs de frontend nao possuiam frontmatter do
vault, o que reprova `check-vault.ps1` e derrubava o gate de integridade do
`check-all.ps1` inteiro (baseline: 147 PASS / 3 FAIL).

**Evidencia:** baseline `check-all.ps1` → "FAIL Integridade do vault (.ai/)"; linhas
5 e 15 de `protocolo.md`; SKILLs de frontend iniciando em `# Skill:`.

**Nova regra:**
1. `protocolo.md` declara `versao: 1.0.1` (cabecalho e corpo coerentes com o changelog).
2. Toda `SKILL.md` possui frontmatter do vault (`id`, `tipo: skill`, `prefixo`,
   `versao`, `estado`, `tags`) conforme `framework/vault-obsidian.md`.
3. `check-vault.ps1` deve retornar `PASS` como condicao de conclusao de demanda.

**Impacto:** gate do vault confiavel; registro de versao auditavel.

**Validacao:** `check-vault.ps1` PASS; caso similar: nova Skill sem frontmatter ⇒
FAIL imediato (REQ-004, Ciclo 1).

**Status:** APROVADA (2026-12-07).
