---
id: SKILL-DECISION-012
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/skill-012
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### SKILL-DECISION-012 — Recriação de Design Patterns como especialista-design-patterns

**Problema:**
A skill `SKL-PAT` foi removida em SKILL-DECISION-010. No entanto, identificou-se que Design Patterns opera em um nível diferente das demais skills: Clean Code cobre método/função, SOLID cobre classe/componente, e Design Patterns cobre **soluções reutilizáveis para problemas recorrentes de design** (GoF). Sem ela, o framework não tinha uma skill dedicada a avaliar patterns como Strategy, Factory, Adapter, Decorator, etc.

**Mudança:**
A skill `especialista-design-patterns` foi criada (ID: `SKL-DESIGN`, prefixo: `DESIGN-`, versão: 1.0.0), com foco em:
- Identificar problemas concretos de design no código ou demanda;
- Avaliar GoF (Creational, Structural, Behavioral) quando justificados;
- Priorizar solução simples antes do pattern;
- Documentar motivação, trade-offs e alternativas;
- Identificar patterns inadequados ou excessivos (Pattern Soup).

**Impacto:**
- `.ai/pua/skills/especialista-design-patterns/SKILL.md`: criado
- `.ai/pua/agents/catalogo-agentes.md`: SKL-DESIGN na tabela, prefixo `DESIGN-`, autoridades, modelo e seção detalhada
- `.ai/pua/agents/mapa-especialidades.md`: seção adicionada, matriz atualizada
- `.ai/pua/agents/regras-selecao-especialistas.md`: regra adicionada
- `.ai/pua/agents/roteamento-especialistas.md`: nó adicionado
- `.ai/pua/agents/orquestracao-skills.md`: seção de seleção adicionada
- `.ai/pua/framework/README-framework.md`, `runbook.md`: listas atualizadas
- 7 SKILL.md físicos: referências a `especialista-design-patterns` readicionadas em "Não responsabilidade"

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





