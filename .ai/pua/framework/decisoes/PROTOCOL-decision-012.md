---
id: PROTOCOL-DECISION-012
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-012
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### PROTOCOL-DECISION-012 — Endurecimento do gate do fast-path SIMPLES

**Protocolo:** `protocol/execucao-final.md` (seção 9.1).

**Problema:** o gate do fast-path SIMPLES (8 critérios) não bloqueava explicitamente demandas que criam ou alteram regras de negócio, permitindo classificar como SIMPLES algo que exige análise de domínio — falso positivo que pula os especialistas.

**Campo/regra atual:** seção 9.1 exigia 8 critérios, incluindo "sem novo comportamento de domínio" (ambíguo).

**Nova regra:** adicionado o 9º critério objetivo: "a demanda **não** cria nem altera regras de negócio (entidades, agregados, value objects, invariantes, Domain Notifications, contratos de domínio)". Se criar/alterar qualquer desses elementos, o fast-path é proibido e o pipeline completo é obrigatório, mesmo sendo classificada SIMPLES.

**Compatibilidade:** retrocompatível; endurece o gate (menos demandas elegíveis ao fast-path).

**Impacto:** `protocol/execucao-final.md` (seção 9.1).

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





