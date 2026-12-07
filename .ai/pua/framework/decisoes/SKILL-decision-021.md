---
id: SKILL-DECISION-021
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/skill-021
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### SKILL-DECISION-021 — Padrões de implementação da especialista-testes

**Problema:** Faltava o fluxo concreto de testes (unitários de domínio/handler, integração com TestContainers, smoke test de API), o que contribuiu para concluir a REQ-001 sem testes de integração.

**Evidência:** REQ-001 (26 testes unitários de domínio; integração ausente).

**Mudança:** Adicionados 5 padrões: smoke test com `WebApplicationFactory`; testes unitários de domínio; testes unitários de handler; integração com TestContainers; fluxo CRUD ponta a ponta.

**Impacto:** `.ai/pua/skills/especialista-testes/SKILL.md`.

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





