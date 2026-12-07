---
id: SKILL-DECISION-010
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/skill-010
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### SKILL-DECISION-010 — Remoção de SOLID, Design Patterns e DOTNET do framework

**Problema:**
As skills `SKL-SOLID` (SOLID), `SKL-PAT` (Design Patterns) e `SKL-DOTNET` (C# .NET Backend) eram as únicas skills restantes do catálogo original que ainda não haviam sido substituídas. Nenhuma possuía `SKILL.md` físico. As responsabilidades de SOLID e Design Patterns (princípios, padrões) foram consideradas conceitos transversais absorvidos por outras skills (Clean Code, Arquitetura). DOTNET era específica C#/.NET e não seguia o padrão tecnologia-adaptativa.

**Mudança:**
As três skills foram removidas do framework. Seus prefixos (`SOLID-`, `PAT-`, `DOTNET-`) foram removidos. Suas seções de definição, regras, combinações, entradas em tabelas e nós em grafos foram removidos.

**Impacto:**
- `catalogo-agentes.md`: entradas e seções detalhadas removidas
- `mapa-especialidades.md`: seções #7, #8 e detalhadas removidas
- `regras-selecao-especialistas.md`: blocos SOLID e Design Patterns removidos
- `roteamento-especialistas.md`: nós SOLID e Patterns removidos
- `orquestracao-skills.md`: seções SOLID e DESIGN-PATTERNS removidas
- 7 SKILL.md físicos: referências em "Não responsabilidade" e "Pode executar em paralelo" removidas
- `orquestrador.md`, `validador.md`, `implementador.md`, `pipeline-orquestrador.md`, `governanca-decisoes.md`, `controle-contexto.md`: referências removidas
- `framework/README-framework.md`, `runbook.md`: listas atualizadas
- `runtime/queue/README-queue.md`, `artifacts/README-artifacts.md`, `pua/templates/plano-demanda.md`: referências removidas
- `protocol/protocolo.md`, `decisoes.md`: tipos de decisão removidos

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]






