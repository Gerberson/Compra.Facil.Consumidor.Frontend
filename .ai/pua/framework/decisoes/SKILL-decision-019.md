---
id: SKILL-DECISION-019
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/skill-019
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### SKILL-DECISION-019 — Padrões de implementação da especialista-cqrs

**Problema:** Faltava o fluxo ponta a ponta de Commands/Queries/Handlers e a separação clara da validação em duas camadas.

**Evidência:** REQ-001 (Command/Query/Handler reais; `ValidationBehavior` MediatR; envelope de lote).

**Mudança:** Adicionados 5 padrões: DTO envelope para lote; Command + Handler; Query + Handler; validação com FluentValidation; pipeline de validação em duas camadas.

**Impacto:** `.ai/pua/skills/especialista-cqrs/SKILL.md`.

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





