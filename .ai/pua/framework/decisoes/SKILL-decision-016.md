---
id: SKILL-DECISION-016
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/skill-016
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### SKILL-DECISION-016 — Smoke test de integração como critério de conclusão

**Problema:** Testes de integração foram planejados (WebApplicationFactory + TestContainers) mas nunca implementados; a validação de runtime recaiu sobre o usuário.

**Evidência:** REQ-001 concluída com apenas testes unitários; problemas só surgiram ao executar a aplicação.

**Mudança:** A skill de testes passa a exigir, no mínimo, teste de startup, `/openapi/v1.json` → 200 (quando houver API), fluxo CRUD por agregado e persistência com banco em container. Ausência ⇒ pendência bloqueante, salvo exceção aprovada.

**Impacto:** `.ai/pua/skills/especialista-testes/SKILL.md`.

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





