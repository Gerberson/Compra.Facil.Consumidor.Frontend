---
id: SKILL-DECISION-007
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/skill-007
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### SKILL-DECISION-007 — Substituição de SKL-INFRA por especialista-infraestrutura com boas práticas de banco de dados

**Problema:**
A skill INFRA existente (`SKL-INFRA`) estava definida no catálogo sem `SKILL.md` físico e cobria apenas decisões de infraestrutura (qual tecnologia, qual adapter, qual connection string), mas **não cobria boas práticas de banco de dados** — modelagem de schema, índices, transações, N+1, performance de queries, estratégias de migration zero-downtime, soft delete, concorrência, multitenancy. A regra SOLID explicitamente exclui duplicação como gatilho, mas boas práticas de BD não pertenciam a nenhuma skill.

**Mudança:**
A skill `SKL-INFRA` foi substituída pela nova skill `especialista-infraestrutura`, com duas frentes:

1. **Decisões de infraestrutura técnica** — persistência, ORM, migrations, integrações, mensageria, cache, storage, adapters, resiliência, configuração técnica.
2. **Boas práticas de banco de dados (tecnologia-adaptativo)** — regras específicas por banco (PostgreSQL, SQL Server, MySQL, MongoDB, Redis, DynamoDB) e por ORM (EF Core, Hibernate, Prisma, SQLAlchemy), cobrindo modelagem, índices, transações, concorrência, migrations, performance, connection pooling.

**Evidência:**
Solicitação do usuário do framework: criar uma skill especialista-infraestrutura focada em boas práticas de banco de dados, adaptativa à linguagem, framework, tecnologia e banco de dados escolhidos.

**Impacto:**
- `.ai/pua/skills/especialista-infraestrutura/SKILL.md`: criado
- `.ai/pua/agents/catalogo-agentes.md`: SKL-INFRA atualizada para `especialista-infraestrutura`; versão 2.0.0; seção INFRA — Infraestrutura renomeada
- `.ai/pua/agents/mapa-especialidades.md`: seção #10 atualizada; seção INFRA — Infraestrutura no rodapé atualizada
- `.ai/pua/agents/regras-selecao-especialistas.md`: regra INFRA atualizada para `especialista-infraestrutura`; combinações atualizadas; critérios de seleção expandidos com boas práticas de BD
- `.ai/pua/agents/roteamento-especialistas.md`: matriz de roteamento atualizada para `especialista-infraestrutura`
- `.ai/pua/agents/orquestracao-skills.md`: seção INFRASTRUCTURE atualizada
- `.ai/pua/framework/README-framework.md`: lista de skills e descrições atualizadas
- `.ai/pua/framework/runbook.md`: tabela de skills atualizada

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





