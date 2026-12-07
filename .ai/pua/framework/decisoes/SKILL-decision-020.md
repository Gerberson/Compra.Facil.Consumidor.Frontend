---
id: SKILL-DECISION-020
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/skill-020
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### SKILL-DECISION-020 — Padrões de implementação da especialista-infraestrutura

**Problema:** Faltava o fluxo concreto de persistência (VO com estado, repository, mapping, migrations, arquivos, DI), fonte das maiores dores de retrabalho da REQ-001.

**Evidência:** REQ-001 (4 iterações de VO; `42703`; configuração de DI/mappings).

**Mudança:** Adicionados 6 padrões: VO com estado → coluna bruta + VO computado; ciclo de migration; repository; mapping Fluent API; serviço de arquivo; DI.

**Impacto:** `.ai/pua/skills/especialista-infraestrutura/SKILL.md`.

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





