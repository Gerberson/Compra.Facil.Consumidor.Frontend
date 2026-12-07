---
id: PROTOCOL-DECISION-015
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-015
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### PROTOCOL-DECISION-015 — Gate "plano de execução × handoffs"

**Protocolo:** `protocol/execucao-final.md` (Fase 13 e HANDOFF_CHECK), `framework/runbook.md` (seção 11).

**Problema:** Na REQ-001 o módulo M2 (Catálogo) não foi executado e a lacuna só foi percebida no contract sync, após a consolidação. O plano de execução listava a etapa, mas nada verificava se cada etapa tinha handoff e implementação correspondentes.

**Campo/regra atual:** a Fase 13 verificava prontidão por flags genéricas (`REQUIREMENT_OK`, `CONTRACTS_OK`, `CONTEXT_OK`); o `HANDOFF_CHECK` verificava completude do Handoff entregue, sem confrontá-lo com o plano nem com a lista de contratos da demanda.

**Nova regra:** antes de `PACOTE_PRONTO` e antes de `APROVADA`, verificar que cada etapa do `PLANO-EXECUCAO.md` possui handoff correspondente e que todos os contratos da demanda têm implementação mapeada em `HANDOFF-NNN-IMP-map.md`. Lacuna ⇒ `REQUEST_CORRECTION`; lacuna que impeça a execução ⇒ `BLOQUEADA`.

**Compatibilidade:** aditivo; aplica-se a demandas novas. Não reescreve planos nem handoffs da REQ-001.

**Impacto:** `protocol/execucao-final.md` (Fase 13, HANDOFF_CHECK, Fase 18), `framework/runbook.md` (seção 11).

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





