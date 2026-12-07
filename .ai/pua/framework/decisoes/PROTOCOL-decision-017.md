---
id: PROTOCOL-DECISION-017
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-017
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### PROTOCOL-DECISION-017 — Gate de cobertura automatizado

**Protocolo:** `agents/validador.md` (checklist), `protocol/execucao-final.md` (Fase 18 e Fase 26.5).

**Problema:** As metas de cobertura declaradas como bloqueantes no `PLANO-EXECUCAO.md` e no Handoff de Testes nunca foram medidas na REQ-001; a aprovação ocorreu sem evidência de cobertura.

**Campo/regra atual:** a estratégia de testes declarava metas (Domain 90/85, Application 80/70, WebAPI 70), mas o Validador não tinha gate nem script para medi-las; a regra "não considerar cobertura numérica isoladamente" não exigia medição.

**Nova regra:** quando a estratégia de testes declarar metas, o Validador DEVE executar a medição e registrar o artefato. Meta bloqueante não atingida impede `APROVADO`, salvo decisão registrada do Orquestrador (regra anti-inflação TEST-R017). O gate é o script `scripts/check-coverage.ps1`, que recebe `-Path` do relatório Cobertura e as metas `-MinLineDomain`, `-MinBranchDomain`, `-MinLineApplication`, `-MinBranchApplication`, `-MinLineWebAPI` e `-MinGlobalLine` (defaults 90/85/80/70/70/75), imprime PASS/FAIL por escopo e retorna exit code.

**Compatibilidade:** aditivo; o script apenas mede — a decisão de bloquear continua sendo do Validador. Demandas sem meta declarada não são afetadas.

**Impacto:** `scripts/check-coverage.ps1` (novo), `agents/validador.md` (checklist da seção 31), `protocol/execucao-final.md` (Fase 18 e Fase 26.5).

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





