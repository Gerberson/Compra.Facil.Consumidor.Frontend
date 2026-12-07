---
id: SKILL-DECISION-009
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/skill-009
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### SKILL-DECISION-009 — Unificação de TEST + TESTINT em especialista-testes

**Problema:** As skills `SKL-TEST` (Testes) e `SKL-TESTINT` (Testes de Integração) eram separadas — TEST era agnóstica (estratégia) e TESTINT específica .NET 10 (mecânica). TESTINT não seguia o padrão tecnologia-adaptativa. Nenhuma possuía `SKILL.md`.

**Mudança:** Skills unificadas em `SKL-TEST` (`especialista-testes`) tecnologia-adaptativa: estratégia, testes unitários, testes de integração, regras específicas por stack. Prefixo `TESTINT-` removido.

**Impacto:** SKILL.md criado; catálogo, mapa, regras, roteamento, orquestração e README atualizados.

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





