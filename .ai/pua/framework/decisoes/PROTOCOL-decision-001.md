---
id: PROTOCOL-DECISION-001
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-001
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### PROTOCOL-DECISION-001 — Smoke test de runtime obrigatório

**Protocolo:** `execucao-final.md` (Fase 15 / HANDOFF_CHECK), `runbook.md`.

**Problema:** Bugs de runtime (erros de OpenAPI, materialização EF Core, coluna inexistente) só foram descobertos pelo usuário ao executar a aplicação, após a demanda ter sido declarada concluída. Build e testes unitários não detectaram as falhas.

**Campo/regra atual:** Fase 15 exigia apenas testes e build; o seção 26.5 (OpenAPI) existia mas não era aplicado como gate.

**Nova regra:** Antes de declarar `IMPLEMENTADO`, o Implementador executa um smoke test (startup, `/openapi/v1.json` → 200 com exemplos quando houver API, ≥1 leitura + ≥1 escrita por grupo, migrations aplicadas) e registra evidências no Handoff/evento. Sem evidências, o `HANDOFF_CHECK` retorna `REQUEST_CORRECTION`. `SMOKE_TEST_OK` entra no critério de conclusão.

**Compatibilidade:** Retrocompatível; apenas torna obrigatória uma verificação já recomendada.

**Impacto:** `protocol/execucao-final.md` (seção 19.1, seção 20, seção 31), `framework/runbook.md` (seção 10, seção 11, seção 12), `agents/implementador.md` (seção 17.1, seção 18), `agents/validador.md` (seção 8.6, seção 31).

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





