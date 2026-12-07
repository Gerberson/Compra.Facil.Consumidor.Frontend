---
id: mapa-especialidades
tipo: agente
status: ATIVO
versao: "1.1.0"
area: especialidades
tags:
  - tipo/agente
  - escopo/framework
derivado_de: agents/catalogo-agentes.md
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

> **DOCUMENTO DERIVADO** (canonicidade: [[pua/protocol/canonicidade|Canonicidade]]).
> A definicao de cada Skill (autoridade, entrada, saida, permissoes) vive em
> `.ai/pua/skills/<skill>/SKILL.md` e no catalogo
> [[pua/skills/INDEX|skills/INDEX]] + [[pua/agents/catalogo-agentes|catalogo-agentes]] (canonicos).
> Este arquivo guarda apenas o **mapa por especialidade**: o que cada uma
> resolve, o que ela alimenta e os limites praticos.
> Nenhuma linha aqui cria regra nova. Conversao em delta: PROTOCOL-DECISION-045.

# Mapa de Especialidades

## Como usar

1. Para **decidir quem acionar**: [[pua/agents/regras-selecao-especialistas|regras-selecao-especialistas]].
2. Para **montar o grafo**: [[pua/agents/roteamento-especialistas|roteamento-especialistas]].
3. Para **conhecer o escopo** de cada especialidade: a tabela abaixo.
4. Para **os limites de papel** (quem pode fazer o que):
   [[pua/agents/matriz-responsabilidades|matriz-responsabilidades]].
5. Para **o contrato completo** de cada Skill: `SKILL.md` canônica em
   `.ai/pua/skills/<skill>/SKILL.md` (fonte de autoridade, entrada, saída e
   permissões — este mapa não a duplica).

## Resumo por especialidade

| Skill | Prefixo | Resolve | Nao resolve | Alimenta |
|---|---|---|---|---|
| especialista-ddd | `DDD` | Dominio, entidades, VOs, invariantes, Domain Notifications | HTTP, Commands, persistencia | CQRS, INFRA, TEST |
| especialista-cqrs | `CQRS` | Commands, Queries, Handlers, fluxo de aplicacao | Regras de dominio, HTTP, persistencia | API, INFRA, TEST |
| especialista-api | `API` | Contrato HTTP + ASP.NET Core .NET 10 | Dominio, aplicacao, persistencia | Implementador, TEST |
| especialista-arquitetura-modular | `ARQ` | Arquitetura, modulos, coesao, acoplamento | Dominio, aplicacao, HTTP | DDD, CQRS, API, INFRA |
| especialista-infraestrutura | `INFRA` | Persistencia, banco, ORM, migrations, integracoes | Dominio, aplicacao, HTTP | Implementador, TEST |
| especialista-testes | `TEST` | Estrategia, cenarios, cobertura, mecanica | Regras de dominio, HTTP, persistencia | Implementador, Validador |
| especialista-clean-code | `CLEAN` | Naming, DRY, KISS, duplicacao, complexidade | Dominio, HTTP, arquitetura | Implementador, Validador |
| especialista-solid | `SOLID` | Estrutura de classes (SRP, OCP, LSP, ISP, DIP) | Dominio, HTTP, persistencia | Implementador, Validador |
| especialista-design-patterns | `DESIGN` | Padroes GoF, trade-offs, Pattern Soup | Dominio, HTTP, arquitetura | Implementador, Validador |
| especialista-arquiteto-frontend | `ARQFE` | Especificacao de feature frontend (arquitetura da feature, componentes, UI/UX, estados, responsividade, acessibilidade, testes) | Regras de negocio, backend, implementacao | IMPFE |
| especialista-implementador-frontend | `IMPFE` | Plano de implementacao frontend (arquivos, props, hooks, servicos, API→UI) | Arquitetura frontend (ARQFE), validacao adversarial (VALFE), codigo | IMPLEMENTADOR |
| especialista-validador-frontend | `VALFE` | Validacao adversarial frontend (relatorio estruturado, severidades) | Aprovacao final (VALIDADOR), correcao de codigo | VALIDADOR |

## Tabela de responsabilidades por especialidade

> Autoridade, entradas, saídas, permissões e critérios de conclusão são os da
> `SKILL.md` canônica (coluna final). Os limites práticos abaixo resumem o que a
> SKILL declara — não os substituem.

| Especialidade | Decide | Nunca decide | Entrega ao próximo | Canônico |
|---|---|---|---|---|
| DDD | Entidades, VOs, invariantes, notificações de domínio | HTTP, Commands, persistência | Decisões `DDD-XXX` → CQRS | [[pua/skills/especialista-ddd/SKILL|SKILL DDD]] |
| CQRS | Commands, Queries, Handlers, fluxo de aplicação | Regra de domínio, contrato HTTP | Decisões `CQRS-XXX` → API | [[pua/skills/especialista-cqrs/SKILL|SKILL CQRS]] |
| API | Contrato HTTP + implementação ASP.NET Core | Domínio, aplicação, persistência | Decisões `API-XXX` → Implementador | [[pua/skills/especialista-api/SKILL|SKILL API]] |
| ARQ | Arquitetura, módulos, fronteiras, coesão/acoplamento | Domínio, aplicação, HTTP | Decisões `ARQ-XXX` → especialistas afetados | [[pua/skills/especialista-arquitetura-modular/SKILL|SKILL ARQ]] |
| INFRA | Persistência, banco, ORM, migrations, integrações | Domínio, aplicação, HTTP | Decisões `INFRA-XXX` → Implementador | [[pua/skills/especialista-infraestrutura/SKILL|SKILL INFRA]] |
| TEST | Estratégia, cenários, cobertura, mecânica de testes | Regra de domínio, HTTP | Decisões `TEST-XXX` → Implementador | [[pua/skills/especialista-testes/SKILL|SKILL TEST]] |
| CLEAN | Naming, DRY, KISS, duplicação, complexidade | Domínio, HTTP, arquitetura | Decisões `CLEAN-XXX` → Implementador | [[pua/skills/especialista-clean-code/SKILL|SKILL CLEAN]] |
| SOLID | Estrutura de classes (SRP, OCP, LSP, ISP, DIP) | Domínio, HTTP, persistência | Decisões `SOLID-XXX` → Implementador | [[pua/skills/especialista-solid/SKILL|SKILL SOLID]] |
| DESIGN | Padrões GoF, trade-offs, Pattern Soup | Domínio, HTTP, arquitetura | Decisões `DESIGN-XXX` → Implementador | [[pua/skills/especialista-design-patterns/SKILL|SKILL DESIGN]] |
| ARQFE | Arquitetura de feature frontend, componentes, UI/UX, estados, responsividade, acessibilidade, formulários, navegação, testes de frontend | Regras de negócio/domínio, Design Patterns | Especificação (`ARQFE-XXX`) → IMPFE | [[pua/skills/especialista-arquiteto-frontend/SKILL|SKILL ARQFE]] |
| IMPFE | Arquivos a criar/alterar, props, estado, hooks, serviços, API→UI, sequência | Arquitetura (ARQFE), validação adversarial (VALFE), código | Plano (`IMPFE-XXX`) → IMPLEMENTADOR | [[pua/skills/especialista-implementador-frontend/SKILL|SKILL IMPFE]] |
| VALFE | Análise adversarial, severidades, recomendações | Aprovação final (VALIDADOR), correções | Relatório (`VALFE-XXX`) → VALIDADOR | [[pua/skills/especialista-validador-frontend/SKILL|SKILL VALFE]] |

## Navegação

- [[pua/skills/INDEX|Catálogo único de Skills]]
- [[pua/agents/catalogo-agentes|Catálogo de agentes]]
- [[pua/agents/roteamento-especialistas|Roteamento e grafos]]
