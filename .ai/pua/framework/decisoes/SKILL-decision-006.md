---
id: SKILL-DECISION-006
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/skill-006
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### SKILL-DECISION-006 — Criação da Skill especialista-clean-code

**Problema:**
O framework não possuía uma skill dedicada a Clean Code. As skills existentes (SOLID, Design Patterns, DOTNET) cobriam aspectos estruturais, padrões e idiomas específicos de C#, mas não cobriam princípios transversais de qualidade de código como DRY, KISS, YAGNI, Boy Scout Rule, naming, tamanho de funções, eliminação de duplicação, tratamento de erro limpo e comentários. A regra SOLID em `regras-selecao-especialistas.md` explicitamente exclui "código duplicado" como gatilho, deixando uma lacuna funcional.

**Mudança:**
Criada a nova skill `especialista-clean-code` (ID: SKL-CLEAN, prefixo: CLEAN-), com as seguintes características:

- **Universais:** naming, funções pequenas, DRY, KISS, YAGNI, Boy Scout Rule, comentários com "por que", tratamento de erro limpo, eliminação de magic numbers, complexidade limitada;
- **Tecnologia-adaptativa:** produz regras específicas para C#/.NET, Java, TypeScript, JavaScript, Python, SQL — e para qualquer linguagem/framework do projeto com base em convenções amplamente aceitas;
- **Transversal:** pode executar em paralelo com todas as skills, não substitui nenhuma existente.

**Evidência:**
Solicitação do usuário do framework: criar uma skill especialista-clean-code que instrua em como aplicar boas práticas de código em toda a implementação com base na linguagem, framework ou tecnologia escolhida.

**Impacto:**
- `.ai/pua/skills/especialista-clean-code/SKILL.md`: criado
- `.ai/pua/agents/catalogo-agentes.md`: SKL-CLEAN adicionado na tabela principal, prefixo `CLEAN-`, seção detalhada SKL-CLEAN, tabelas de autoridade e modelo atualizadas
- `.ai/pua/agents/mapa-especialidades.md`: seção #8.5 adicionada; matriz de dependências atualizada
- `.ai/pua/agents/regras-selecao-especialistas.md`: regra Clean Code, combinações e matriz adicionadas
- `.ai/pua/agents/roteamento-especialistas.md`: nó `especialista-clean-code` adicionado
- `.ai/pua/agents/orquestracao-skills.md`: seção de seleção adicionada
- `.ai/pua/framework/README-framework.md`: lista de skills, descrições e não-invasão atualizados
- `.ai/pua/framework/runbook.md`: tabela de skills e roteamento atualizados

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





