---
id: SKILL-DECISION-014
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/skill-014
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### SKILL-DECISION-014 — Persistência de Value Objects com estado de validação

**Problema:** VOs que herdam base de notificações não eram persistíveis diretamente; foram necessárias 4 iterações (OwnsOne → ValueConverter → lambda → solução final) até concluir que apenas a abordagem "coluna bruta + VO computado" funciona.

**Evidência:** `InvalidCastException` e falhas de materialização do EF Core durante REQ-001.

**Mudança:** Adicionada orientação explícita na skill DDD ("Value Objects e persistência") e árvore de decisão na skill de infraestrutura (EF Core): VO com estado ⇒ coluna bruta + VO computado; VO imutável puro ⇒ converter/owned type; sempre `Ignore()` de notificações/computados; consultas pela coluna bruta; ciclo de migration explícito.

**Impacto:** `.ai/pua/skills/especialista-ddd/SKILL.md`, `.ai/pua/skills/especialista-infraestrutura/SKILL.md`.

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





