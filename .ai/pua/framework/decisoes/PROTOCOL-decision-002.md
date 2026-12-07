---
id: PROTOCOL-DECISION-002
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-002
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### PROTOCOL-DECISION-002 — Gate de sincronização de contratos

**Protocolo:** `execucao-final.md` (Fase 26.5), `agents/validador.md`.

**Problema:** Contratos documentados divergiram da implementação (ProblemDetails vs notificações, nomes de DTO, corpo de lote array vs objeto, export com GUID onde import esperava nome). A divergência não era detectada.

**Campo/regra atual:** seção 26.5 verificava OpenAPI de forma genérica, sem comparar com um artefato canônico.

**Nova regra:** Toda demanda com API produz o artefato canônico `.ai/docs/artifacts/contratos/REQ-XXX-contratos-api.md` (novo template `templates/contrato-api.md`). Na Fase 26.5, o documento OpenAPI gerado é comparado ao artefato; divergência ⇒ `VAL-XXX` ALTO. `CONTRATOS_SINCRONIZADOS` entra no critério de conclusão.

**Compatibilidade:** Aditivo; exige o novo artefato apenas em demandas com API.

**Impacto:** `protocol/execucao-final.md` (seção 26.5, seção 31), `agents/validador.md` (seção 8.5, seção 20.2, seção 31), `templates/contrato-api.md` (novo), `templates/README-templates.md`.

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





