---
id: SKILL-DECISION-004
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/skill-004
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### SKILL-DECISION-004 — Substituição de SKL-CQRS por especialista-cqrs

**Problema:**
A skill CQRS existente (`SKL-CQRS`) estava definida no catálogo com tecnologia implícita (.NET), referenciando caminho `.ai/pua/skills/cqrs/SKILL.md` que nunca foi criado. O padrão CQRS é inerentemente independente de tecnologia, mas a skill não explicitava essa característica.

**Mudança:**
A skill `SKL-CQRS` foi substituída pela nova skill `especialista-cqrs`, explicitamente independente de linguagem ou tecnologia. O prefixo `CQRS-` permanece como canônico para decisões da skill.

A nova skill define:
- Commands (operações de escrita);
- Queries (operações de leitura);
- Command Handlers e Query Handlers;
- Separação entre leitura e escrita (CQRS);
- Fluxo de aplicação e casos de uso;
- Contratos de entrada e saída da aplicação;
- Transações e idempotência quando aplicáveis.

**Evidência:**
Solicitação do usuário do framework: criar skills especialistas do zero, substituindo as catalogadas. A segunda skill solicitada foi "especialista-cqrs", com o requisito explícito de ser independente de linguagem ou tecnologia.

**Impacto:**
- `.ai/pua/skills/especialista-cqrs/SKILL.md`: criado com a definição completa da skill
- `.ai/pua/agents/catalogo-agentes.md`: SKL-CQRS atualizada para `especialista-cqrs`; identidade, responsabilidade e alimenta atualizados; seção detalhada substituída
- `.ai/pua/agents/mapa-especialidades.md`: seção #6 atualizada para `especialista-cqrs`; alimenta atualizado para `especialista-api`; seção detalhada CQRS substituída
- `.ai/pua/agents/regras-selecao-especialistas.md`: regra específica CQRS atualizada para `especialista-cqrs`; combinações atualizadas
- `.ai/pua/agents/roteamento-especialistas.md`: matriz de roteamento atualizada para refletir novo nome
- `.ai/pua/agents/orquestracao-skills.md`: seção APPLICATION renomeada para `especialista-cqrs`; seção 14 API+CQRS atualizada
- `.ai/pua/framework/README-framework.md`: lista de skills e descrições atualizadas

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





