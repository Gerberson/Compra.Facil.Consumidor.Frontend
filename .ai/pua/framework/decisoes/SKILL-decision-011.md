---
id: SKILL-DECISION-011
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/skill-011
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### SKILL-DECISION-011 — Recriação de SOLID como especialista-solid

**Problema:**
A skill `SKL-SOLID` foi removida em SKILL-DECISION-010 por não possuir `SKILL.md` físico e por considerar seus princípios absorvidos por outras skills. No entanto, identificou-se que SOLID atua em um nível diferente das skills existentes: Clean Code cobre método/função (naming, DRY, KISS), Arquitetura Modular cobre módulo/sistema, e SOLID preenche o gap no **nível classe/componente** (SRP, OCP, LSP, ISP, DIP). Sem SOLID, o framework não tinha uma skill dedicada a análise estrutural no nível de classes.

**Mudança:**
A skill `especialista-solid` foi criada como skill independente de linguagem ou tecnologia, com foco nos 5 princípios SOLID:
- **SRP**: classes com responsabilidade única
- **OCP**: extensibilidade sem modificação
- **LSP**: substituição correta de tipos
- **ISP**: interfaces segregadas e coesas
- **DIP**: inversão de dependência, abstrações, injeção

ID: `SKL-SOLID`, prefixo: `SOLID-`, versão: 1.0.0.

**Evidência:**
Solicitação do usuário: criar skill especialista-solid para aplicar boas práticas SOLID, analisar demandas e código identificando melhorias.

**Impacto:**
- `.ai/pua/skills/especialista-solid/SKILL.md`: criado
- `.ai/pua/agents/catalogo-agentes.md`: SKL-SOLID adicionado na tabela, prefixo `SOLID-`, autoridades, modelo e seção detalhada
- `.ai/pua/agents/mapa-especialidades.md`: seção adicionada, matriz atualizada
- `.ai/pua/agents/regras-selecao-especialistas.md`: regra SOLID adicionada
- `.ai/pua/agents/roteamento-especialistas.md`: nó adicionado
- `.ai/pua/agents/orquestracao-skills.md`: seção de seleção adicionada
- `.ai/pua/framework/README-framework.md`, `runbook.md`: listas atualizadas
- `.ai/pua/skills/especialista-clean-code/SKILL.md`: combinação com SOLID adicionada

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





