---
id: SKILL-DECISION-015
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/skill-015
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### SKILL-DECISION-015 — Corpos de request sempre como DTO nomeado

**Problema:** Um parâmetro `List<Guid>` como corpo de operações em lote gerou binding ambíguo (array cru), divergindo do contrato e dos exemplos.

**Evidência:** `/openapi/v1.json` de REQ-001 mostrou `body=array` enquanto os exemplos exibiam `{ ids: [...] }`.

**Mudança:** Regra adicionada às skills API e CQRS: corpo sempre DTO/envelope nomeado (`LoteRequest { ids }`), nunca coleção crua.

**Impacto:** `.ai/pua/skills/especialista-api/SKILL.md`, `.ai/pua/skills/especialista-cqrs/SKILL.md`.

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





