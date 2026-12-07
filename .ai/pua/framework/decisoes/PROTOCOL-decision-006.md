---
id: PROTOCOL-DECISION-006
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-006
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### PROTOCOL-DECISION-006 — HANDOFF_CHECK_SKILL_MD automático do Orquestrador

**Protocolo:** `agents/orquestrador.md` (seção 70).

**Problema:** o `HANDOFF_CHECK` era apenas estrutural (campos presentes). Não havia verificação semântica contra a SKILL.md, permitindo aceitar Handoffs que violavam "Você NÃO deve"/"Autoridade".

**Campo/regra atual:** `HANDOFF_CHECK` verificava completude de campos e evidências mínimas.

**Nova regra:** o Orquestrador executa **automaticamente** `HANDOFF_CHECK_SKILL_MD` antes de aceitar Handoff de Skill: lê a SKILL.md, confere `SKILL_MD_REVISADA`/`PADROES_APLICADOS`, valida "Você NÃO deve", "Quando utilizar" e "Autoridade", e confere os IDs de padrão. Resultado `PASSOU | FALHOU`; em `FALHOU`, emite `REQUEST_CORRECTION` e não consolida.

**Compatibilidade:** aditivo e obrigatório para demandas novas; não altera REQ-001.

**Impacto:** `agents/orquestrador.md` (seção 70).

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





