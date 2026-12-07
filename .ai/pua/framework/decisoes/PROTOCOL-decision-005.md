---
id: PROTOCOL-DECISION-005
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-005
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### PROTOCOL-DECISION-005 — Handoff com PADRÕES APLICADOS e metadados da SKILL.md

**Protocolo:** `protocol/handoff.md` (seção 29 formato padrão, seção 30.1).

**Problema:** o Handoff não tinha como sinalizar quais padrões da SKILL.md orientaram a etapa; o Orquestrador não tinha base para detectar omissões.

**Campo/regra atual:** o formato padrão listava decisões, contratos, regras, restrições, dependências, evidências, riscos, dúvidas, bloqueios, conflitos, próxima ação e próximo agente.

**Nova regra:** o formato padrão passa a incluir as seções `# SKILL.md DE ORIGEM` (`SKILL_MD_PATH`, `SKILL_MD_VERSAO`, `SKILL_MD_REVISADA`) e `# PADRÕES APLICADOS DA SKILL.md` (tabela `ID do padrão | Descrição | Decisão relacionada`). Handoff de Skill sem esses campos é estruturalmente incompleto.

**Compatibilidade:** aditivo; campos `N/A` para agentes não-Skill.

**Impacto:** `protocol/handoff.md`, `templates/handoff.md`.

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





