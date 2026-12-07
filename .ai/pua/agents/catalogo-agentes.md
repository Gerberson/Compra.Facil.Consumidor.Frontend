---
id: catalogo-agentes
tipo: agente
status: ATIVO
versao: "1.0.0"
area: catalogo
tags:
  - tipo/agente
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Catálogo de Agentes e Skills

## 1. Objetivo

Este arquivo é o registro central dos agentes e Skills disponíveis no sistema.

O catálogo permite ao Orquestrador descobrir:

- agentes disponíveis;
- Skills disponíveis;
- responsabilidades;
- limites;
- entradas;
- saídas;
- dependências;
- autoridade;
- prefixos de decisão;
- nível de modelo recomendado;
- situações de acionamento.

O catálogo não substitui as definições individuais dos agentes.

---

## 1.1 Leitura obrigatória da SKILL.md (PROTOCOL-DECISION-004)

> **OBRIGATÓRIO:** antes de executar qualquer Skill especialista, o agente deve
> ler integralmente a `SKILL.md` canônica em `.ai/pua/skills/<skill>/SKILL.md`.
>
> As decisões devem citar `PADRAO_ORIGEM` (ID do padrão da SKILL.md que as
> origina) e o Handoff deve conter `SKILL_MD_REVISADA: true`, `SKILL_MD_PATH`,
> `SKILL_MD_VERSAO` e `PADROES_APLICADOS`.
>
> O catálogo fornece apenas a visão operacional resumida; ele **não** substitui
> a leitura da SKILL.md. Skill sem `SKILL.md` física não deve ser executada.

---

## 2. Fonte de verdade

A definição completa de cada agente permanece em seu respectivo arquivo.

Exemplo:

```text
.ai/pua/agents/orquestrador.md
.ai/pua/agents/implementador.md
.ai/pua/agents/validador.md
.ai/pua/skills/especialista-ddd/SKILL.md
```

O catálogo fornece apenas uma visão operacional resumida.

Quando houver divergência:

```text
DEFINIÇÃO DO AGENTE
    >
CATÁLOGO
```

---

## 3. Agentes do sistema

| ID      | Agente                | Tipo          | Responsabilidade           | Modifica código | Aprova |
| ------- | --------------------- | ------------- | -------------------------- | --------------- | ------ |
| AGT-ORQ | Orquestrador          | ORQUESTRADOR  | Coordenação do fluxo       | NÃO             | NÃO    |
| AGT-IMP | Implementador         | IMPLEMENTADOR | Implementação              | SIM             | NÃO    |
| AGT-VAL | Validador             | VALIDADOR     | Validação da implementação | NÃO             | SIM    |
| AGT-CQ  | Controle de Qualidade | CONTROLE      | Validação do processo      | NÃO             | NÃO    |

---

# 4. Skills especialistas

> **Catálogo canônico:** [[pua/skills/INDEX|índice de Skills]] (PROTOCOL-DECISION-043).
> Este capítulo é derivado (autoridade, pesos e papéis); a lista de Skills
> existentes é governada pelo índice e validada por `check-skill-catalog.ps1`.

As Skills abaixo representam as especialidades disponíveis.

| ID        | Skill           | Prefixo        | Responsabilidade                      | Código |
| --------- | --------------- | -------------- | ------------------------------------- | ------ |
| SKL-DDD   | especialista-ddd | DDD            | Aplicação do DDD independente de linguagem/tecnologia + Domain Notification | NÃO    |
| SKL-CQRS  | especialista-cqrs | CQRS           | Aplicação do padrão CQRS independente de linguagem/tecnologia | NÃO    |
| SKL-API   | especialista-api | API            | APIs HTTP em C# .NET 10: contrato HTTP + implementação ASP.NET Core | NÃO    |
| SKL-ARQ   | especialista-arquitetura-modular | ARQ | Arquitetura modular com baixo acoplamento e alta coesão | NÃO    |
| SKL-CLEAN | especialista-clean-code | CLEAN  | Clean Code adaptativo à tecnologia do projeto | NÃO    |
| SKL-SOLID | especialista-solid | SOLID | Princípios SOLID para qualidade estrutural de classes | NÃO    |
| SKL-DESIGN | especialista-design-patterns | DESIGN | Design Patterns para problemas recorrentes de design | NÃO    |
| SKL-INFRA | especialista-infraestrutura | INFRA | Persistência + boas práticas de banco de dados adaptativas | NÃO    |
| SKL-TEST  | especialista-testes | TEST           | Testes unitários e de integração tecnologia-adaptativa | NÃO    |

A lista de Skills pode ser estendida. Toda Skill deve possuir `SKILL.md` em
`.ai/pua/skills/<skill>/SKILL.md` e ser registrada neste catálogo.

Não inventar especialidade que não possua SKILL.md.

---

## 4.1 Prefixos de ID

Cada tipo de artifact possui um prefixo de ID canônico:

| Prefixo             | Tipo                              | Categoria           |
|---------------------|-----------------------------------|---------------------|
| `REQ-`              | Demanda                           | Demanda             |
| `CA-`               | Critério de aceite                | Demanda             |
| `DEC-`              | Decisão de demanda                | Decisão             |
| `DDD-`              | Decisão da Skill DDD              | Skill               |
| `CQRS-`             | Decisão da Skill especialista-cqrs             | Skill               |
| `API-`              | Decisão da Skill API              | Skill               |
| `ARQ-`              | Decisão da Skill Arquitetura Modular      | Skill               |
| `CLEAN-`            | Decisão da Skill Clean Code       | Skill               |
| `SOLID-`            | Decisão da Skill SOLID            | Skill               |
| `DESIGN-`           | Decisão da Skill Design Patterns   | Skill               |
| `INFRA-`            | Decisão da Skill Infraestrutura   | Skill               |
| `TEST-`              | Decisão da Skill Testes           | Skill               |
| `VAL-`              | Problema de validação             | Validação           |
| `HANDOFF-`          | Handoff                           | Comunicação         |
| `EVT-`              | Evento                            | Runtime             |
| `IMP-`              | Pacote/Sessão de implementação    | Implementação       |
| `KNW-`              | Conhecimento do projeto           | Memória             |
| `SKILL-DECISION-`   | Decisão de evolução de Skill      | Evolução framework  |
| `ORCH-DECISION-`    | Decisão de evolução do Orquestrador | Evolução framework  |
| `PROTOCOL-DECISION-`| Decisão de evolução do protocolo  | Evolução framework  |

Prefixo por Skill segue o padrão `<PREFIXO>-XXX` (ex.: `DDD-001`, `CLEAN-001`).

Prefixos de evolução do framework são registrados em `.ai/pua/framework/evolucao.md`.

# 5. Registro detalhado

## SKL-DDD

### Identidade

```text
ID: SKL-DDD
NOME: especialista-ddd
TIPO: ESPECIALISTA
PREFIXO: DDD
VERSAO: 2.0.0
```

### Responsabilidade

Responsável por aplicar o padrão Domain-Driven Design independente de linguagem ou tecnologia, incluindo Domain Notification para validação de classes na camada de domínio:

* domínio;
* entidades;
* agregados;
* objetos de valor;
* regras de negócio;
* invariantes;
* serviços de domínio;
* eventos de domínio;
* comportamento das entidades;
* Domain Notifications (validação de classes de domínio).

### Não responsabilidade

Não deve decidir:

* contratos HTTP;
* detalhes de infraestrutura;
* detalhes de implementação;
* estratégia de testes fora de sua especialidade;
* padrões estruturais sem relação com domínio.

### Entrada

* requisito;
* critérios de aceite;
* contexto de domínio;
* código de domínio relevante;
* decisões existentes;
* contratos relevantes.

### Saída

* decisões DDD;
* regras de negócio;
* contratos de domínio;
* invariantes;
* Domain Notifications (códigos, mensagens, campos);
* riscos;
* conflitos;
* Handoff.

### Normalmente alimenta

```text
especialista-cqrs
Implementador
Testes
```

---

## SKL-CQRS

### Identidade

```text
ID: SKL-CQRS
NOME: especialista-cqrs
TIPO: ESPECIALISTA
PREFIXO: CQRS
VERSAO: 2.0.0
```

### Responsabilidade

Responsável por aplicar o padrão CQRS independente de linguagem ou tecnologia:

* Commands (operações de escrita);
* Queries (operações de leitura);
* Command Handlers;
* Query Handlers;
* fluxo de aplicação;
* separação Command/Query;
* responsabilidades dos casos de uso;
* integração entre aplicação e domínio;
* transações quando relevantes;
* idempotência quando aplicável;
* contratos de entrada e saída da aplicação.

### Não responsabilidade

Não deve definir:

* regras de negócio fora do domínio;
* contratos HTTP;
* detalhes de banco;
* arquitetura global;
* implementação concreta.

### Entrada

* requisito;
* critérios;
* decisões DDD;
* contratos;
* casos de uso;
* arquitetura relevante.

### Saída

* decisões CQRS;
* fluxo do caso de uso;
* contratos de aplicação;
* dependências;
* Handoff.

### Normalmente alimenta

```text
especialista-api
Implementador
Testes
```

---

## SKL-API

### Identidade

```text
ID: SKL-API
NOME: especialista-api
TIPO: ESPECIALISTA
PREFIXO: API
VERSAO: 2.0.0
```

### Responsabilidade

Responsável por construir APIs de qualidade em C# e .NET 10, cobrindo duas frentes:

**Frente 1 — Contrato HTTP abstrato:**

* endpoints (rotas, verbos HTTP, nomes operacionais);
* request e response (estrutura, tipos, nullability);
* status codes (semântica HTTP correta);
* contratos HTTP;
* paginação, ordenação, filtragem;
* versionamento de API;
* breaking changes e compatibilidade;
* contratos de erro (estrutura consistente);
* validação de entrada no limite da API;
* idempotência de operações (semântica HTTP);
* rate limiting no contrato;
* documentação contratual (descrição, exemplos, tags).

**Frente 2 — Implementação ASP.NET Core .NET 10:**

* Minimal APIs vs Controllers (critérios de escolha);
* `TypedResults`, `Results<T1, T2>`, `IResult`, `ActionResult<T>`;
* `ProblemDetails` e RFC 9457 para erros HTTP;
* OpenAPI/Swagger completa (`Microsoft.AspNetCore.OpenApi`, `WithOpenApi()`, transformers, Swagger UI);
* documentação de request/response (`WithName()`, `WithSummary()`, `WithDescription()`, `WithTags()`, exemplos, security schemes);
* model binding (`[FromBody]`, `[FromQuery]`, `[FromRoute]`, `IFormFile`, `[AsParameters]` — nunca `HttpContext` manual);
* validação na camada HTTP (FluentValidation, validação integrada);
* endpoint filters (`AddEndpointFilter`, `IEndpointFilter`) e action filters;
* middleware pipeline (ordem, `UseWhen`, `MapWhen`);
* authN/authZ wiring (`AddAuthentication`, `[Authorize]`, `RequireAuthorization`);
* API versioning (`AddApiVersioning`, `MapApiVersionSet`);
* rate limiting (`AddRateLimiter`, `RateLimiterOptions`);
* output caching (`AddOutputCache`, `CacheOutput`);
* `System.Text.Json` na borda da API;
* health checks, logging estruturado na camada HTTP;
* estrutura de `Program.cs`, `MapGroup`, organização por módulo.

### Padrões de qualidade de API

A Skill produz regras que garantem:

* semântica HTTP correta (status codes, idempotência, verbos apropriados);
* `ProblemDetails` (RFC 9457) para todos os erros;
* documentação OpenAPI completa com `WithName()`, `WithSummary()`, `WithDescription()` e exemplos;
* parâmetros tipados (nunca `HttpContext` manual);
* `TypedResults` em vez de `Results.Json` não-tipado;
* `OpenApiExample.cs` com exemplos de request e response;
* teste de integração valida `/openapi/v1.json` retorna 200 e contém exemplos;
* versionamento consistente e explícito.

### Padrões de qualidade de código

A Skill produz regras para o Implementador que garantem:

* `AddDbContext` aparece exatamente uma vez no DI;
* migrations em `Migrations/` e sem `EnsureCreatedAsync`;
* estrutura de pastas: projetos em `src/`;
* `Program.cs` organizado, não monolítico (`MapGroup`, extension methods);
* `System.Text.Json` configurado explicitamente;
* `appsettings.json` com seções de configuração (não hardcoded);
* startup verificado: aplicação inicia sem erro.

### Não responsabilidade

Não deve definir:

* regras de negócio (Skill DDD);
* Commands/Queries/Handlers (Skill especialista-cqrs);
* persistência, ORM, migrations (Skill Infraestrutura);
* arquitetura global (Skill Arquitetura);
* estratégia de testes (Skill Testes);
* convenções de linguagem C# genéricas ;
* responsabilidade de classes, abstrações ;
* Design Patterns .

### Entrada

* requisito;
* critérios de aceite;
* contexto;
* decisões (DDD, CQRS quando aplicável);
* contratos;
* regras;
* restrições;
* código ASP.NET Core relevante (`Program.cs`, `appsettings.json`, csproj);
* dependências;
* riscos.

### Saída

* análise de conformidade do contrato HTTP;
* decisões API (com ID `API-XXX`);
* contratos HTTP (com ID);
* regras de implementação ASP.NET Core .NET 10;
* regras de qualidade de API;
* regras de qualidade de código;
* riscos;
* conflitos;
* Handoff.

### Autoridade

A Skill `especialista-api` possui autoridade técnica sobre:

* contrato HTTP (endpoints, rotas, verbos, status codes, parâmetros);
* implementação concreta de endpoints no ASP.NET Core .NET 10;
* mecanismos do framework (TypedResults, ProblemDetails, OpenAPI, filters, middleware, rate limiting, output caching, authN/authZ wiring);
* estruturação da camada HTTP no projeto;
* configuração de serialização na borda da API;
* documentação Swagger/OpenAPI completa;
* qualidade de API e qualidade de código na camada HTTP.

Não possui autoridade sobre domínio, aplicação, persistência, arquitetura global, testes ou Design Patterns.

### Pode executar em paralelo com

Quando não houver dependência entre as análises:

* Infraestrutura;
* Testes.

### Dependências

Normalmente:

```text
Requisito → especialista-api
```

Pode consumir:

```text
DDD
CQRS
Descoberta do Projeto
Memória do Projeto
Decisões existentes
Contratos existentes
```

### Alimenta

```text
especialista-api
 ↓
Orquestrador
 ↓
Implementador / Testes
 ↓
Consolidação
```

### Permissões

```text
READ
ANALYZE
PROPOSE
CREATE_ARTIFACT
```

Não possui:

```text
MODIFY_CODE
EXECUTE
VALIDATE
APPROVE
```

### Nível de modelo

```text
SIMPLES    → ECONOMICO
MÉDIA      → INTERMEDIARIO
COMPLEXA   → INTERMEDIARIO / AVANCADO
```

A seleção concreta do modelo é responsabilidade da política global de modelos.

### Artefatos

Quando solicitado pelo Orquestrador:

```text
.ai/docs/artifacts/decisoes/
.ai/docs/artifacts/contratos/
.ai/docs/artifacts/analises/
```

### Protocolo

A execução deve seguir:

`.ai/pua/protocol/skills.md`

e o Handoff deve seguir:

`.ai/pua/protocol/handoff.md`

---

## SKL-ARQ

### Identidade

```text
ID: SKL-ARQ
NOME: especialista-arquitetura-modular
TIPO: ESPECIALISTA
PREFIXO: ARQ
VERSAO: 2.0.0
```

### Responsabilidade

Responsável por aplicar boas práticas de arquitetura modular com baixo acoplamento e alta coesão:

* arquitetura geral (camadas, componentes, fronteiras);
* módulos (responsabilidade, limites, dependências);
* direção das dependências;
* comunicação entre módulos;
* contratos internos;
* coesão e acoplamento;
* decisões estruturais;
* impacto arquitetural.

### Não responsabilidade

Não deve implementar código.

### Entrada

* requisito;
* mapa do projeto;
* arquitetura existente;
* dependências;
* decisões anteriores.

### Saída

* decisões arquiteturais;
* regras de coesão e acoplamento;
* impactos;
* dependências;
* riscos;
* Handoff.

### Normalmente alimenta

```text
DDD
CQRS
especialista-api
especialista-infraestrutura
Implementador
```

---

## SKL-CLEAN

### Identidade

```text
ID: SKL-CLEAN
NOME: especialista-clean-code
TIPO: ESPECIALISTA
PREFIXO: CLEAN
VERSAO: 1.0.0
```

### Responsabilidade

Aplicar os princípios de Clean Code de forma adaptativa à linguagem, framework ou tecnologia do projeto:

* nomes significativos (naming);
* funções pequenas e focadas;
* DRY (Don't Repeat Yourself);
* KISS (Keep It Simple, Stupid);
* YAGNI (You Aren't Gonna Need It);
* Boy Scout Rule;
* comentários que explicam "por que", não "o quê";
* tratamento de erro limpo;
* eliminação de magic numbers/strings;
* complexidade ciclomática e cognitiva limitada;
* níveis de abstração consistentes;
* eliminação de duplicação;
* boas práticas específicas da linguagem/framework.

### Saída

* regras de Clean Code universais;
* regras específicas da tecnologia do projeto;
* violações identificadas;
* recomendações de melhoria;
* decisões CLEAN;
* Handoff.

---

## SKL-INFRA

### Identidade

```text
ID: SKL-INFRA
NOME: especialista-infraestrutura
TIPO: ESPECIALISTA
PREFIXO: INFRA
VERSAO: 2.0.0
```

### Responsabilidade

Responsável por aplicar boas práticas de infraestrutura e banco de dados de forma adaptativa à tecnologia do projeto:

* persistência;
* banco de dados (PostgreSQL, SQL Server, MySQL, MongoDB, Redis, DynamoDB);
* ORM (EF Core, Hibernate, Prisma, SQLAlchemy);
* boas práticas de modelagem de dados, índices, transações, migrations;
* repositories;
* integrações;
* serviços externos;
* infraestrutura técnica;
* configuração necessária para integrações.

### Saída

* decisões de infraestrutura;
* regras de boas práticas de banco de dados específicas da tecnologia;
* contratos;
* dependências;
* riscos;
* Handoff.

---

## SKL-TEST

### Identidade

```text
ID: SKL-TEST
NOME: especialista-testes
TIPO: ESPECIALISTA
PREFIXO: TEST
VERSAO: 2.0.0
```

### Responsabilidade

Responsável por aplicar boas práticas de testes unitários e de integração de forma adaptativa à tecnologia do projeto:

* estratégia de testes;
* cenários (positivos, negativos, borda);
* cobertura;
* testes unitários (mocking, fixtures, isolamento);
* testes de integração (factory, container, API, persistência);
* regressão;
* critérios verificáveis.

### Regra

Testes devem validar comportamento.

Não criar testes somente para aumentar quantidade de cobertura.

### Saída

* estratégia de testes;
* cenários;
* regras de testes unitários e de integração;
* regras específicas da tecnologia;
* critérios;
* riscos;
* Handoff.

---

# 6. Autoridade

Cada Skill possui autoridade somente dentro de sua especialidade.

| Especialidade   | Autoridade principal |
| --------------- | -------------------- |
| DDD             | Domínio e negócio    |
| CQRS            | Aplicação            |
| especialista-api| HTTP + ASP.NET Core .NET 10 |
| Arquitetura Modular | Arquitetura, módulos, coesão, acoplamento |
| Clean Code      | Clean Code adaptativo à tecnologia do projeto |
| SOLID           | Princípios SOLID para qualidade estrutural de classes |
| Design Patterns | Design Patterns para problemas recorrentes de design |
| Infraestrutura  | Infraestrutura       |
| Testes          | Estratégia de testes, cobertura, cenários, mecânica de integração |

Quando uma decisão atravessar múltiplas especialidades, o Orquestrador deve coordenar as Skills envolvidas.

---

# 7. Regra de seleção

O catálogo não determina sozinho quais Skills serão executadas.

O Orquestrador deve utilizar:

`.ai/pua/agents/regras-selecao-especialistas.md`

e:

`.ai/pua/agents/roteamento-especialistas.md`

O catálogo apenas fornece informações sobre as Skills disponíveis.

---

# 8. Dependências

Dependências típicas:

```text
DDD
 ↓
CQRS

DDD
 ↓
Testes

CQRS
 ↓
Testes

especialista-api
 ↓
Testes

especialista-infraestrutura
 ↓
Testes

especialista-arquitetura-modular
 ↓
DDD / CQRS / especialista-api / especialista-infraestrutura / Testes
```

Essas dependências são orientativas.

O Orquestrador deve avaliar a demanda real antes de criar o grafo.
# 9. Paralelismo

Skills podem executar em paralelo quando:

* possuem entradas independentes;
* não dependem de decisão produzida por outra Skill;
* não modificam código;
* não alteram o mesmo artefato de forma concorrente.

Exemplo:

```text
             ┌── DDD ──────┐
REQUISITO ───┼── API ───────┼──> CONSOLIDAÇÃO
             └── TESTES ───┘
```

Quando existir dependência:

```text
DDD
 ↓
CQRS
 ↓
API
```

executar em sequência.

---

# 10. Modelo recomendado

O catálogo pode informar um nível padrão.

```text
especialista-ddd          → INTERMEDIARIO
especialista-cqrs          → INTERMEDIARIO
especialista-api           → ECONOMICO
especialista-arquitetura-modular → INTERMEDIARIO
especialista-clean-code    → ECONOMICO
especialista-solid         → ECONOMICO
especialista-design-patterns → ECONOMICO
especialista-infraestrutura → INTERMEDIARIO
especialista-testes        → ECONOMICO
```

O nível real deve ser definido pelo Orquestrador conforme risco e complexidade.

---

# 11. Regra de descoberta

Antes de criar uma nova Skill, verificar se uma Skill existente já cobre a responsabilidade.

Não criar Skills duplicadas.

Uma nova Skill somente deve existir quando houver:

* responsabilidade claramente diferente;
* autoridade diferente;
* conhecimento especializado diferente;
* benefício operacional real.

---

# 12. Regra de portabilidade

O catálogo não deve conter:

* comandos específicos de IDE;
* instruções exclusivas de OpenCode;
* configuração específica de Claude Code;
* configuração específica de Codex;
* nomes obrigatórios de provedores;
* dependência de um modelo específico.

O catálogo representa responsabilidades, não ferramentas.

---

# 13. Estado das Skills

Cada Skill deve possuir um estado:

```text
PLANEJADA
ATIVA
DESABILITADA
SUBSTITUIDA
```

Somente Skills:

```text
ATIVA
```

podem ser selecionadas pelo Orquestrador.

---

# 14. Registro de versão

Quando uma Skill mudar de responsabilidade de forma relevante, registrar:

```text
VERSAO:
DATA:
ALTERACAO:
MOTIVO:
IMPACTO:
```

Não alterar silenciosamente a responsabilidade de uma Skill durante uma demanda em andamento.

---

# 15. Regra final

O catálogo responde:

> "Quais agentes e Skills existem e o que cada um faz?"

O Orquestrador responde:

> "Quais devem ser utilizados nesta demanda?"

A Skill responde:

> "O que deve ser decidido dentro da minha especialidade?"

O Implementador responde:

> "Como implementar as decisões consolidadas?"

O Validador responde:

> "A implementação atende ao que foi definido?"

---

## Skill especialista-ddd

- Código: DDD
- Nome: especialista-ddd
- Caminho: `.ai/pua/skills/especialista-ddd/SKILL.md`
- Categoria: Domínio
- Status: ATIVA
- Versão: 2.0.0

### Responsabilidade

Analisar o domínio da aplicação e produzir, de forma independente de linguagem ou tecnologia:

- regras de negócio;
- invariantes;
- entidades;
- Value Objects;
- agregados;
- Aggregate Roots;
- responsabilidades;
- Domain Services quando necessários;
- eventos de domínio quando aplicáveis;
- Domain Notifications para validação de classes na camada de domínio;
- decisões de domínio;
- contratos de domínio;
- comportamentos que devem ser protegidos por testes.

### Domain Notification

A Skill deve produzir regras para o padrão **Domain Notification**:

- entidades e Value Objects produzem notificações quando invariantes são violadas;
- violações são acumuladas (não lançamento de exceções para validação de invariantes);
- resultado das notificações consultável pela camada de aplicação;
- padrão independente de tecnologia/biblioteca;
- notificações possuem: código de erro, mensagem, campo relacionado.

### Não responsabilidade

Não deve:

- implementar código;
- modificar testes;
- decidir endpoints;
- decidir contratos HTTP;
- decidir infraestrutura;
- decidir persistência;
- definir arquitetura geral;
- escolher bibliotecas;
- escolher frameworks;
- aprovar implementação.

### Entrada

- requisito;
- critérios de aceite;
- contexto;
- código relevante;
- decisões;
- contratos;
- regras;
- restrições;
- dependências;
- riscos.

### Saída

- análise de domínio;
- regras;
- invariantes;
- Domain Notifications;
- decisões DDD;
- contratos;
- responsabilidades;
- impactos;
- riscos;
- conflitos;
- testes esperados;
- Handoff.

### Autoridade

A Skill `especialista-ddd` possui autoridade técnica sobre decisões relacionadas ao:

- domínio;
- regras de negócio;
- invariantes;
- entidades;
- Value Objects;
- agregados;
- Domain Notifications;
- Domain Services;
- eventos de domínio.

Não possui autoridade sobre decisões fora dessas responsabilidades.

### Pode executar em paralelo com

Quando não houver dependência entre as análises:

- especialista-api;
- Infraestrutura;
- Arquitetura;
- Modularidade;
- Testes.

### Dependências

Normalmente:

```text
Requisito
 ↓
DDD
```

Pode consumir:

```text
Memória do Projeto
Descoberta do Projeto
Decisões existentes
Contratos existentes
```

### Alimenta

Normalmente:

```text
DDD
 ↓
Orquestrador
 ↓
especialista-cqrs / Infraestrutura / Testes / outras Skills
 ↓
Consolidação
 ↓
Implementador
```

### Permissões

```text
READ
ANALYZE
PROPOSE
CREATE_ARTIFACT
```

Não possui:

```text
MODIFY_CODE
EXECUTE
VALIDATE
APPROVE
```

### Nível de modelo

```text
SIMPLES    → ECONOMICO
MÉDIA      → INTERMEDIARIO
COMPLEXA   → INTERMEDIARIO / AVANCADO
```

A seleção concreta do modelo é responsabilidade da política global de modelos.

### Artefatos

Quando solicitado pelo Orquestrador:

```text
.ai/docs/artifacts/decisoes/
.ai/docs/artifacts/contratos/
.ai/docs/artifacts/analises/
```

### Protocolo

A execução deve seguir:

`.ai/pua/protocol/skills.md`

e o Handoff deve seguir:

`.ai/pua/protocol/handoff.md`

---

## Skill especialista-cqrs

- Código: CQRS
- Nome: especialista-cqrs
- Caminho: `.ai/pua/skills/especialista-cqrs/SKILL.md`
- Categoria: Aplicação
- Status: ATIVA
- Versão: 2.0.0

### Responsabilidade

Aplicar o padrão CQRS independente de linguagem ou tecnologia:

- Commands (operações de escrita);
- Queries (operações de leitura);
- Command Handlers;
- Query Handlers;
- fluxo de aplicação;
- responsabilidades;
- contratos de aplicação;
- dependências;
- transações quando relevantes;
- idempotência quando aplicável;
- comportamento esperado.

### Não responsabilidade

Não decide:

- regras de domínio;
- entidades;
- Value Objects;
- agregados;
- API/HTTP;
- persistência;
- infraestrutura;
- arquitetura geral;
- implementação;
- testes de infraestrutura.

### Entrada

- requisito;
- critérios de aceite;
- contexto;
- decisões;
- contratos;
- regras;
- arquivos relevantes;
- dependências;
- restrições.

### Saída

- casos de uso;
- Commands;
- Queries;
- Handlers;
- fluxo;
- decisões CQRS;
- contratos;
- dependências;
- testes esperados;
- riscos;
- conflitos;
- Handoff.

### Autoridade

A Skill `especialista-cqrs` possui autoridade técnica sobre:

- Commands (operações de escrita);
- Queries (operações de leitura);
- Handlers (Command e Query);
- organização dos casos de uso;
- fluxo de aplicação;
- separação leitura/escrita.

Não possui autoridade sobre domínio, API, infraestrutura ou arquitetura geral.

### Pode executar em paralelo com

Quando não houver dependência:

- DDD;
- especialista-api;
- Infraestrutura;
- Arquitetura;
- Modularidade;
- Testes.

### Dependências

Pode consumir:

```text
Requisito
DDD
Descoberta do Projeto
Memória do Projeto
Decisões existentes
Contratos existentes
```

### Alimenta

```text
especialista-cqrs
 ↓
Orquestrador
 ↓
especialista-api / Infraestrutura / Testes
 ↓
Consolidação
 ↓
Implementador
```

### Permissões

```text
READ
ANALYZE
PROPOSE
CREATE_ARTIFACT
```

Não possui:

```text
MODIFY_CODE
EXECUTE
VALIDATE
APPROVE
```

### Nível de modelo

```text
SIMPLES    → ECONOMICO
MÉDIA      → INTERMEDIARIO
COMPLEXA   → INTERMEDIARIO / AVANCADO
```

### Artefatos

Quando solicitado:

```text
.ai/docs/artifacts/decisoes/
.ai/docs/artifacts/contratos/
.ai/docs/artifacts/analises/
```

### Protocolos

Execução:

`.ai/pua/protocol/skills.md`

Handoff:

`.ai/pua/protocol/handoff.md`

Modelos:

`.ai/pua/agents/politica-modelos.md`

---

## Skill especialista-api

- Código: API
- Nome: especialista-api
- Caminho: `.ai/pua/skills/especialista-api/SKILL.md`
- Categoria: Interface
- Status: ATIVA
- Versão: 2.0.0

### Responsabilidade

Construir APIs de qualidade em C# e .NET 10, cobrindo contrato HTTP abstrato e implementação concreta em ASP.NET Core .NET 10.

**Frente 1 — Contrato HTTP abstrato:**

- endpoints (rotas, verbos HTTP, nomes operacionais);
- parâmetros de entrada (query, path, body, header);
- contratos de request e response;
- status codes (semântica HTTP correta);
- paginação, ordenação, filtragem;
- versionamento de API;
- breaking changes e compatibilidade;
- contratos de erro;
- idempotência de operações;
- documentação contratual.

**Frente 2 — Implementação ASP.NET Core .NET 10:**

- Minimal APIs vs Controllers (critérios de escolha);
- `TypedResults`, `Results<T1, T2>`, `IResult`, `ActionResult<T>`;
- `ProblemDetails` e RFC 9457 para erros HTTP;
- OpenAPI/Swagger completa (`Microsoft.AspNetCore.OpenApi`, `WithOpenApi()`, transformers);
- documentação de request/response (`WithName()`, `WithSummary()`, `WithDescription()`, exemplos, security schemes);
- model binding (`[FromBody]`, `[FromQuery]`, `[FromRoute]`, `IFormFile`, `[AsParameters]`);
- validação na camada HTTP (FluentValidation, validação integrada);
- endpoint filters (`AddEndpointFilter`, `IEndpointFilter`) e action filters;
- middleware pipeline (ordem, `UseWhen`, `MapWhen`);
- authN/authZ wiring (`AddAuthentication`, `[Authorize]`, `RequireAuthorization`);
- API versioning (`AddApiVersioning`, `MapApiVersionSet`);
- rate limiting (`AddRateLimiter`, `RateLimiterOptions`);
- output caching (`AddOutputCache`, `CacheOutput`);
- `System.Text.Json` na borda da API;
- health checks, logging estruturado na camada HTTP;
- estrutura de `Program.cs`, `MapGroup`, organização por módulo.

### Padrões de qualidade de API

- semântica HTTP correta (status codes, idempotência, verbos);
- `ProblemDetails` (RFC 9457) para todos os erros;
- documentação OpenAPI completa com `WithName()`, `WithSummary()`, `WithDescription()` e exemplos;
- parâmetros tipados (nunca `HttpContext` manual);
- `TypedResults` em vez de `Results.Json` não-tipado;
- `OpenApiExample.cs` com exemplos de request e response;
- teste de integração valida `/openapi/v1.json` retorna 200 e contém exemplos.

### Padrões de qualidade de código

- `AddDbContext` aparece exatamente uma vez no DI;
- migrations em `Migrations/` e sem `EnsureCreatedAsync`;
- estrutura de pastas: projetos em `src/`;
- `Program.cs` organizado, não monolítico (`MapGroup`, extension methods);
- `System.Text.Json` configurado explicitamente;
- `appsettings.json` com seções de configuração (não hardcoded);
- startup verificado: aplicação inicia sem erro.

### Não responsabilidade

Não decide:

- regras de negócio (Skill DDD);
- Commands/Queries/Handlers (Skill especialista-cqrs);
- persistência, ORM, migrations (Skill Infraestrutura);
- arquitetura global (Skill Arquitetura);
- estratégia de testes (Skill Testes);
- convenções de linguagem C# genéricas ;
- responsabilidade de classes, abstrações ;
- Design Patterns .

### Entrada

- requisito;
- critérios de aceite;
- contexto;
- decisões (DDD, CQRS quando aplicável);
- contratos;
- regras;
- restrições;
- código ASP.NET Core relevante;
- dependências;
- riscos.

### Saída

- análise de conformidade do contrato HTTP;
- decisões API (com ID `API-XXX`);
- contratos HTTP (com ID);
- regras de implementação ASP.NET Core .NET 10;
- regras de qualidade de API;
- regras de qualidade de código;
- riscos;
- conflitos;
- Handoff.

### Autoridade

A Skill `especialista-api` possui autoridade técnica sobre:

- contrato HTTP (endpoints, rotas, verbos, status codes, parâmetros);
- implementação concreta de endpoints no ASP.NET Core .NET 10;
- mecanismos do framework (TypedResults, ProblemDetails, OpenAPI, filters, middleware, rate limiting, output caching, authN/authZ wiring);
- estruturação da camada HTTP no projeto;
- configuração de serialização na borda da API;
- documentação Swagger/OpenAPI completa;
- qualidade de API e qualidade de código na camada HTTP.

Não possui autoridade sobre domínio, aplicação, persistência, arquitetura global, testes ou Design Patterns.

### Pode executar em paralelo com

Quando não houver dependência:

- DDD;
- CQRS;
- Infraestrutura;
- Arquitetura;
- Modularidade;
- Testes.

### Dependências

Pode consumir:

```text
Requisito
DDD
CQRS
Descoberta do Projeto
Memória do Projeto
Contratos existentes
Convenções existentes
```

### Alimenta

```text
especialista-api
 ↓
Orquestrador
 ↓
Testes
 ↓
Consolidação
 ↓
Implementador
```

### Permissões

```text
READ
ANALYZE
PROPOSE
CREATE_ARTIFACT
```

Não possui:

```text
MODIFY_CODE
EXECUTE
VALIDATE
APPROVE
```

### Nível de modelo

```text
SIMPLES    → ECONOMICO
MÉDIA      → INTERMEDIARIO
COMPLEXA   → INTERMEDIARIO / AVANCADO
```

### Artefatos

Quando solicitado:

```text
.ai/docs/artifacts/decisoes/
.ai/docs/artifacts/contratos/
.ai/docs/artifacts/analises/
```

### Protocolos

Execução:

`.ai/pua/protocol/skills.md`

Handoff:

`.ai/pua/protocol/handoff.md`

Modelos:

`.ai/pua/agents/politica-modelos.md`

---

## INFRA — Infraestrutura / Banco de Dados

- Código: INFRA
- Nome: especialista-infraestrutura
- Caminho: `.ai/pua/skills/especialista-infraestrutura/SKILL.md`
- Responsabilidade: Decisões de infraestrutura técnica e boas práticas de banco de dados adaptativas à tecnologia do projeto (PostgreSQL, SQL Server, MySQL, MongoDB, Redis, DynamoDB, EF Core, Hibernate, Prisma, SQLAlchemy).
- Pode editar código: NÃO
- Pode executar comandos: NÃO
- Pode aprovar implementação: NÃO
- Pode criar artefatos: SIM
- Permissões: READ, ANALYZE, PROPOSE, CREATE_ARTIFACT
- Modelo padrão: ECONOMICO
- Escalonamento: INTERMEDIARIO / AVANCADO conforme complexidade e risco.

---

## TESTES — Testes

- Código: TEST
- Nome: especialista-testes
- Caminho: `.ai/pua/skills/especialista-testes/SKILL.md`
- Responsabilidade: Testes unitários e de integração tecnologia-adaptativa, cobrindo estratégia, cenários, cobertura, mecânica de testes de integração, WebApplicationFactory, TestContainers, fixtures, mocking, CI.
- Pode editar código: NÃO
- Pode executar comandos: NÃO
- Pode aprovar implementação: NÃO
- Pode criar artefatos: SIM
- Permissões: READ, ANALYZE, PROPOSE, CREATE_ARTIFACT
- Modelo padrão: ECONOMICO
- Escalonamento: INTERMEDIARIO / AVANCADO conforme complexidade e risco.

---
```

---

## ARQ — Arquitetura Modular

- Código: ARQ
- Nome: especialista-arquitetura-modular
- Caminho: `.ai/pua/skills/especialista-arquitetura-modular/SKILL.md`
- Responsabilidade: Arquitetura modular com baixo acoplamento e alta coesão, definindo estrutura do projeto, módulos, camadas, fronteiras, dependências, contratos internos e composição do sistema.
- Pode editar código: NÃO
- Pode executar comandos: NÃO
- Pode aprovar implementação: NÃO
- Pode criar artefatos: SIM
- Permissões: READ, ANALYZE, PROPOSE, CREATE_ARTIFACT
- Modelo padrão: ECONOMICO
- Escalonamento: INTERMEDIARIO / AVANCADO conforme complexidade e risco.

---


## Skill especialista-clean-code

- Código: CLEAN
- Nome: especialista-clean-code
- Caminho: `.ai/pua/skills/especialista-clean-code/SKILL.md`
- Categoria: Qualidade
- Status: ATIVA
- Versão: 1.0.0

### Responsabilidade

Aplicar os princípios de Clean Code de forma adaptativa à linguagem, framework ou tecnologia do projeto:

- nomes significativos (naming);
- funções pequenas e focadas;
- DRY (Don't Repeat Yourself);
- KISS (Keep It Simple, Stupid);
- YAGNI (You Aren't Gonna Need It);
- Boy Scout Rule;
- comentários que explicam "por que", não "o quê";
- tratamento de erro limpo;
- eliminação de magic numbers/strings;
- complexidade ciclomática e cognitiva limitada;
- eliminação de duplicação;
- boas práticas específicas da linguagem/framework.

### Tecnologia-adaptativa

A Skill produz regras específicas para a tecnologia do projeto:

- C# / .NET: PascalCase, `var` quando óbvio, `record`, pattern matching, collection expressions, `ConfigureAwait(false)`, primary constructors, switch expressions;
- Java: camelCase, `Optional<T>`, streams, records (Java 14+), evitar `null` retornado;
- TypeScript/JavaScript: `const` sobre `let`, tipos específicos (evitar `any`), template literals, arrow functions, destructuring;
- Python: snake_case, type hints, list comprehensions, context managers, PEP 8;
- SQL: `UPPERCASE` keywords, `snake_case` tabelas, `SELECT *` evitado, CTEs preferidas.

### Não responsabilidade

Não deve:

- modificar código;
- implementar código;
- decidir regras de domínio;
- decidir endpoints ou contratos HTTP;
- decidir Commands/Queries/Handlers;
- decidir arquitetura global;
- decidir Design Patterns;
- decidir persistência;
- aprovar implementação.

### Entrada

- requisito;
- critérios de aceite;
- contexto (incluindo linguagem, framework, versão);
- código relevante;
- decisões;
- contratos;
- regras;
- restrições;
- dependências.

### Saída

- análise de conformidade Clean Code;
- regras universais de Clean Code;
- regras específicas da tecnologia do projeto;
- violações identificadas;
- recomendações de melhoria;
- decisões CLEAN;
- riscos;
- conflitos;
- Handoff.

### Autoridade

A Skill `especialista-clean-code` possui autoridade técnica sobre:

- princípios Clean Code (DRY, KISS, YAGNI, Boy Scout);
- naming e legibilidade;
- tamanho e complexidade de funções;
- eliminação de duplicação;
- comentários e documentação de código;
- tratamento de erro limpo;
- boas práticas específicas da linguagem/framework.

Não possui autoridade sobre domínio, API, CQRS, arquitetura, infraestrutura ou testes.

### Pode executar em paralelo com

Todas as Skills — Clean Code é transversal:

- especialista-ddd;
- especialista-cqrs;
- especialista-api;
- Infraestrutura;
- Arquitetura;
- Modularidade;
- Testes;
- Testes.

### Dependências

Pode consumir:

```text
Descoberta do Projeto
Arquitetura
Modularidade
Memória do Projeto
Decisões existentes
Contratos existentes
```

### Alimenta

```text
especialista-clean-code
 ↓
Orquestrador
 ↓
Implementador / Validador / Testes
 ↓
Consolidação
```

### Permissões

```text
READ
ANALYZE
PROPOSE
CREATE_ARTIFACT
```

Não possui:

```text
MODIFY_CODE
EXECUTE
VALIDATE
APPROVE
```

### Nível de modelo

```text
SIMPLES    → ECONOMICO
MÉDIA      → INTERMEDIARIO
COMPLEXA   → INTERMEDIARIO / AVANCADO
```

### Artefatos

Quando solicitado:

```text
.ai/docs/artifacts/decisoes/
.ai/docs/artifacts/contratos/
.ai/docs/artifacts/analises/
```

### Protocolos

Execução:

`.ai/pua/protocol/skills.md`

Handoff:

`.ai/pua/protocol/handoff.md`

Modelos:

`.ai/pua/agents/politica-modelos.md`





---
## Skill especialista-solid

- Código: SOLID
- Nome: especialista-solid
- Caminho: `.ai/pua/skills/especialista-solid/SKILL.md`
- Categoria: Qualidade estrutural
- Status: ATIVA
- Versão: 1.0.0

## Skill especialista-design-patterns

- Código: DESIGN
- Nome: especialista-design-patterns
- Caminho: .ai/pua/skills/especialista-design-patterns/SKILL.md`
- Categoria: Design
- Status: ATIVA
- Versão: 1.0.0

### Responsabilidade

Aplicar Design Patterns de forma independente de linguagem ou tecnologia:

- identificar problemas concretos de design;
- avaliar alternativas simples antes do pattern;
- avaliar GoF (Creational, Structural, Behavioral);
- documentar motivação, trade-offs, alternativas;
- identificar patterns inadequados ou excessivos.

### Protocolo

Execução: `.ai/pua/protocol/skills.md`

Handoff: `.ai/pua/protocol/handoff.md`





