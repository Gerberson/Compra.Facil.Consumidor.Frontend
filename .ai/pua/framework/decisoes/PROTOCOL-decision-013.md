---
id: PROTOCOL-DECISION-013
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-013
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### PROTOCOL-DECISION-013 — Gate estrutural de contrato de API

**Protocolo:** `protocol/execucao-final.md` (seção 20, seção 30.5), `agents/orquestrador.md` (seção 70), `agents/validador.md`, `framework/runbook.md` (seção 11, seção 12), `templates/contrato-api.md`.

**Problema:** O contrato canônico da API podia ser produzido incompleto (faltando schemas, `operationId`, formato de erro, sincronização), e o `HANDOFF_CHECK` não detectava a lacuna estruturalmente.

**Campo/regra atual:** seção 30.5 comparava o OpenAPI ao artefato de forma textual; o `HANDOFF_CHECK` verificava campos do Handoff, não a estrutura do contrato.

**Nova regra:** O artefato `.ai/docs/artifacts/contratos/REQ-XXX/contratos-api.md` deve conter as 8 seções obrigatórias e cada endpoint com `operationId`. O gate é executado por `scripts/check-contract.ps1`. No `HANDOFF_CHECK`, contrato ausente ou inválido ⇒ `REQUEST_CORRECTION`. Contratos de demandas anteriores ao patamar (REQ < 13) são tratados como LEGADO e não bloqueiam.

**Compatibilidade:** Aditivo; aplica-se a demandas novas (REQ ≥ 13). Contratos legados não são retro-migrados pelo gate global.

**Impacto:** `scripts/check-contract.ps1` (novo), `protocol/execucao-final.md` (seção 30.5), `agents/orquestrador.md` (seção 70), `agents/validador.md`, `framework/runbook.md`, `templates/contrato-api.md`.

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





