---
id: mapa-especialidades
tipo: agente
status: ATIVO
versao: "1.0.0"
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
> [[pua/agents/catalogo-agentes|catalogo-agentes]] (canonicos).
> Este arquivo guarda apenas o **mapa por especialidade**: o que cada uma
> resolve, o que ela alimenta e os limites praticos.
> Nenhuma linha aqui cria regra nova.

# Mapa de Especialidades

## Como usar

1. Para **decidir quem acionar**: [[pua/agents/regras-selecao-especialistas|regras-selecao-especialistas]].
2. Para **montar o grafo**: [[pua/agents/roteamento-especialistas|roteamento-especialistas]].
3. Para **conhecer o escopo** de cada especialidade: o mapa abaixo.
4. Para **os limites de papel** (quem pode fazer o que):
   [[pua/agents/matriz-responsabilidades|matriz-responsabilidades]].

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

## Detalhamento por especialidade

> Seccoes preservadas do mapa original. Autoridade, entrada, saida e
> permissoes canonicas estao em `.ai/pua/skills/<skill>/SKILL.md`.

# 1. Especialista: especialista-arquitetura-modular

## Responsabilidade

Definir a estrutura arquitetural do projeto de forma modular, com baixo acoplamento e alta coesão, facilitando a evolução e manutenção.

## Recebe

- Requisito
- Critérios de aceite
- Contexto atual da aplicação
- Estrutura existente do projeto
- Decisões arquiteturais existentes
- Mapa do projeto (módulos, diretórios)

## Produz

- Decisões arquiteturais
- Estrutura de módulos (responsabilidades, limites, dependências)
- Regras de coesão e acoplamento
- Direção das dependências entre módulos
- Contratos internos
- Impactos arquiteturais
- Regras de isolamento entre módulos

## Pode decidir

- Organização arquitetural (camadas, componentes, projetos)
- Responsabilidade de componentes
- Fronteiras entre módulos/camadas
- Direção das dependências
- Comunicação entre módulos
- Fluxo arquitetural
- Necessidade de novo módulo
- Localização funcional da implementação
- Dependências entre módulos

## Não pode decidir

- Regras específicas de domínio
- Detalhes de implementação de CQRS
- Testes específicos
- Detalhes de infraestrutura sem necessidade arquitetural

## Depende de

- Requisito

## Alimenta

- DDD
- CQRS
- especialista-api
- especialista-infraestrutura
- Testes

## Edita código

Não.

---

# 2. Especialista: especialista-ddd

## Responsabilidade

Definir o modelo de domínio e as regras de negócio necessárias, incluindo Domain Notifications para validação de classes na camada de domínio.

## Recebe

- Requisito
- Critérios de aceite
- Decisões arquiteturais relevantes
- Módulo responsável
- Modelo de domínio existente

## Produz

- Entidades
- Value Objects
- Agregados
- Regras de negócio
- Invariantes
- Domain Notifications (códigos, mensagens, campos)
- Serviços de domínio quando necessários
- Eventos de domínio quando necessários
- Decisões de domínio

## Pode decidir

- Modelagem de domínio
- Regras de negócio
- Invariantes
- Domain Notifications (validação de classes de domínio)
- Responsabilidades das entidades
- Fronteiras dos agregados

## Não pode decidir

- Organização arquitetural global
- Estrutura de API
- Estratégia de infraestrutura
- Implementação de testes

## Depende de

- Arquitetura

## Alimenta

- especialista-cqrs
- - - Testes

## Edita código

Não.

---

# 3. Especialista: especialista-cqrs

## Responsabilidade

Definir o fluxo de comandos e consultas necessário para atender ao requisito.

## Recebe

- Requisito
- Critérios de aceite
- Modelo de domínio
- Regras de negócio
- Módulo responsável

## Produz

- Commands
- Queries
- Handlers
- Contratos de entrada e saída
- Fluxo de execução
- Regras de validação relacionadas ao fluxo
- Dependências do caso de uso

## Pode decidir

- Separação Command/Query
- Responsabilidade de Commands
- Responsabilidade de Queries
- Fluxo dos Handlers
- Contratos do caso de uso

## Não pode decidir

- Regras de domínio fora do caso de uso
- Arquitetura global
- Infraestrutura específica
- Estratégia de testes

## Depende de

- DDD

## Alimenta

- especialista-api
- Testes

## Edita código

Não.

---

# 4. Especialista: Clean Code

## Responsabilidade

Aplicar os princípios de Clean Code de forma adaptativa à linguagem, framework ou tecnologia do projeto.

## Recebe

- Requisito
- Critérios de aceite
- Contexto (linguagem, framework, versão do projeto)
- Código existente relevante
- Decisões arquiteturais relevantes

## Produz

- Regras universais de Clean Code
- Regras específicas da tecnologia do projeto
- Violações identificadas
- Recomendações de melhoria

## Pode decidir

- Naming e legibilidade de código
- Tamanho e complexidade de funções/métodos
- Eliminação de duplicação (DRY)
- Aplicação de KISS, YAGNI, Boy Scout Rule
- Comentários e documentação
- Tratamento de erro limpo
- Boas práticas específicas da linguagem/framework

## Não pode decidir

- Regras de negócio (DDD)
- Commands/Queries/Handlers (CQRS)
- Contratos HTTP (API)
- Arquitetura global
- - Persistência

## Depende de

- Descoberta do Projeto
- Arquitetura

## Alimenta

- Implementador
- Validador
- Testes

## Edita código

Não.

---

# 5. Especialista: SOLID

## Responsabilidade

Aplicar os princípios SOLID de forma independente de linguagem ou tecnologia, analisando código e demandas para identificar violações e propor melhorias estruturais no nível de classes e componentes.

## Recebe

- Requisito
- Critérios de aceite
- Código existente relevante
- Decisões arquiteturais relevantes

## Produz

- Violações identificadas por princípio (SRP, OCP, LSP, ISP, DIP)
- Propostas de refatoração
- Regras estruturais

## Pode decidir

- Responsabilidade única de classes (SRP)
- Extensibilidade sem modificação (OCP)
- Substituição correta de tipos (LSP)
- Segregação de interfaces (ISP)
- Inversão de dependência (DIP)

## Não pode decidir

- Regras de negócio (DDD)
- Commands/Queries/Handlers (CQRS)
- Contratos HTTP (API)
- Arquitetura de módulos
- Clean Code (DRY, KISS, YAGNI)

## Depende de

- Descoberta do Projeto
- Código existente

## Alimenta

- Implementador
- Validador
- especialista-clean-code

## Edita código

Não.

---

# 6. Especialista: especialista-api

## Responsabilidade

Construir APIs de qualidade em C# e .NET 10 — definindo o contrato HTTP abstrato e a implementação concreta em ASP.NET Core .NET 10.

## Recebe

- Requisito
- Critérios de aceite
- Commands/Queries (quando aplicável)
- Contratos de aplicação
- Modelo de domínio relevante
- Convenções de C# (quando aplicável)
- Código ASP.NET Core existente
- Decisões arquiteturais relevantes

## Produz

### Frente 1 — Contrato HTTP abstrato

- Endpoints (rotas, verbos HTTP, nomes operacionais)
- Parâmetros de entrada (query, path, body, header)
- Contratos de request e response
- Status codes (semântica HTTP correta)
- Paginação, ordenação, filtragem
- Versionamento de API
- Breaking changes e compatibilidade
- Contratos de erro (estrutura consistente)
- Idempotência de operações
- Documentação contratual

### Frente 2 — Implementação ASP.NET Core .NET 10

- Minimal APIs vs Controllers (critérios de escolha)
- `TypedResults`, `Results<T1, T2>`, `IResult`, `ActionResult<T>`
- `ProblemDetails` e RFC 9457 para erros HTTP
- OpenAPI/Swagger completa (`Microsoft.AspNetCore.OpenApi`, `WithOpenApi()`, transformers)
- Documentação de request/response (`WithName()`, `WithSummary()`, `WithDescription()`, exemplos, security schemes)
- Model binding (`[FromBody]`, `[FromQuery]`, `[FromRoute]`, `IFormFile`, `[AsParameters]`)
- Validação na camada HTTP (FluentValidation, validação integrada)
- Endpoint filters (`AddEndpointFilter`, `IEndpointFilter`) e action filters
- Middleware pipeline (ordem, `UseWhen`, `MapWhen`)
- AuthN/authZ wiring (`AddAuthentication`, `[Authorize]`, `RequireAuthorization`)
- API versioning (`AddApiVersioning`, `MapApiVersionSet`)
- Rate limiting (`AddRateLimiter`, `RateLimiterOptions`)
- Output caching (`AddOutputCache`, `CacheOutput`)
- `System.Text.Json` na borda da API
- Health checks, logging estruturado na camada HTTP
- Estrutura de `Program.cs`, `MapGroup`, organização por módulo

### Padrões de qualidade de API

- Semântica HTTP correta (status codes, idempotência, verbos)
- `ProblemDetails` (RFC 9457) para todos os erros
- Documentação OpenAPI completa com `WithName()`, `WithSummary()`, `WithDescription()` e exemplos
- Parâmetros tipados (nunca `HttpContext` manual)
- `TypedResults` em vez de `Results.Json` não-tipado
- `OpenApiExample.cs` com exemplos de request e response
- Teste de integração valida `/openapi/v1.json` retorna 200 e contém exemplos

### Padrões de qualidade de código

- `AddDbContext` aparece exatamente uma vez no DI
- Migrations em `Migrations/` e sem `EnsureCreatedAsync`
- Estrutura de pastas: projetos em `src/`
- `Program.cs` organizado, não monolítico (`MapGroup`, extension methods)
- `System.Text.Json` configurado explicitamente
- `appsettings.json` com seções de configuração (não hardcoded)
- Startup verificado: aplicação inicia sem erro

## Pode decidir

- Contrato HTTP (endpoints, rotas, verbos, status codes, parâmetros)
- Estrutura de Request/Response
- Regras de entrada da API
- Minimal APIs vs Controllers
- Tipo de retorno HTTP (TypedResults, ActionResult, IResult)
- Tratamento de erro com ProblemDetails
- Configuração da camada HTTP (serialização, auth, versioning, rate limiting, output caching)
- Estrutura dos endpoints no Program.cs
- Mecanismos do framework ASP.NET Core .NET 10
- Documentação Swagger/OpenAPI completa

## Não pode decidir

- Regras internas de domínio (Skill DDD)
- Commands/Queries/Handlers (Skill especialista-cqrs)
- Persistência, ORM, migrations (Skill Infraestrutura)
- Estrutura arquitetural global (Skill Arquitetura)
- Estratégia de testes (Skill Testes)
- Convenções de linguagem C# genéricas 
- Responsabilidade de classes, abstrações, SOLID 
- Design Patterns 

## Depende de

- CQRS (casos de uso, quando aplicável)
- DDD (regras de negócio relevantes para endpoints)
- Arquitetura (quando houver impacto estrutural na camada HTTP)
- DOTNET (convenções de C# quando aplicável)

## Alimenta

- Implementador
- Testes

## Edita código

Não.

---

# 7. Especialista: Testes de Integração (especialista-testes)
---

# 8. Especialista: especialista-infraestrutura

## Responsabilidade

Aplicar boas práticas de infraestrutura e banco de dados de forma adaptativa à linguagem, framework, tecnologia e banco de dados escolhidos para o projeto.

## Recebe

- Arquitetura
- DDD
- CQRS
- Requisito
- Contexto da stack (banco, ORM, linguagem, framework)
- Infraestrutura existente

## Produz

- Decisões de infraestrutura e persistência
- Boas práticas de banco de dados específicas da tecnologia
- Modelagem de dados (tabelas, índices, relacionamentos)
- Estratégias de transação, concorrência e migration
- Regras de performance de banco e ORM
- Configurações técnicas
- Dependências técnicas
- Impactos de infraestrutura

## Pode decidir

- Necessidade de infraestrutura e persistência
- Modelagem de dados e índices
- Estratégias de transação e concorrência
- Estratégias de migration
- Integrações necessárias
- Configurações técnicas
- Boas práticas específicas do banco/ORM

## Não pode decidir

- Regras de negócio
- Contratos HTTP
- Modelo de domínio
- Fluxo funcional do caso de uso

## Depende de

- Arquitetura
- DDD
- CQRS

## Alimenta

- Implementador
- Testes

## Edita código

Não.

---

# 9. Especialista: Testes

## Responsabilidade

Definir a estratégia de testes necessária para comprovar que o requisito foi implementado corretamente.

## Recebe

- Requisito
- Critérios de aceite
- Regras de domínio
- Commands
- Queries
- Contratos de API
- Decisões arquiteturais
- Código existente relevante

## Produz

- Cenários de teste
- Casos positivos
- Casos negativos
- Casos de borda
- Testes unitários necessários
- Testes de integração necessários
- Critérios de validação
- Evidências esperadas

## Pode decidir

- Cenários necessários para validar o comportamento
- Cobertura mínima necessária
- Tipo de teste apropriado
- Casos de borda

## Não pode decidir

- Alterar regras de negócio
- Alterar arquitetura
- Alterar contrato da API
- Corrigir implementação

## Depende de

- DDD
- CQRS
- API
- Infraestrutura

## Alimenta

- Implementador
- Validador

## Edita código

Não.

---

# 10. Implementador

## Responsabilidade

Transformar as decisões dos especialistas em código funcional.

## Recebe

- Requisito
- Critérios de aceite
- Plano do Orquestrador
- Handoffs dos especialistas
- Decisões
- Contratos
- Regras
- Estratégia de testes

## Produz

- Código
- Testes
- Alterações necessárias
- Resultado do build
- Resultado dos testes
- Problemas encontrados
- Handoff de implementação

## Pode decidir

- Detalhes de implementação que não contradigam contratos ou decisões
- Organização interna de código
- Pequenos detalhes técnicos não especificados

## Não pode decidir

- Alterar requisitos
- Ignorar decisões dos especialistas
- Alterar regras de negócio sem justificativa
- Alterar contratos definidos
- Encerrar a demanda sem validação

## Edita código

Sim.

---

# 11. Validador

## Responsabilidade

Verificar de forma independente se a implementação atende ao requisito e às decisões estabelecidas.

## Recebe

- Requisito
- Critérios de aceite
- Decisões
- Contratos
- Regras
- Código implementado
- Testes
- Resultado do build

## Produz

- APROVADO ou REPROVADO
- Critérios atendidos
- Critérios não atendidos
- Evidências
- Problemas encontrados
- Severidade
- Especialista responsável pela decisão necessária
- Próxima ação

## Pode decidir

- Se a implementação atende aos critérios estabelecidos
- Se existem problemas de implementação
- Se é necessário novo ciclo de correção

## Não pode decidir

- Alterar código
- Corrigir código
- Alterar requisito
- Redefinir regras de negócio
- Criar arquitetura alternativa sem necessidade

## Depende de

- Implementador

## Alimenta

- Orquestrador
- Especialista responsável
- Implementador

## Edita código

Não.

---


---

## Navegacao

- [[pua/agents/catalogo-agentes|Catálogo de agentes e Skills]] (canonico)
- [[pua/agents/regras-selecao-especialistas|Regras de selecao]] (canonico)
- [[pua/agents/roteamento-especialistas|Roteamento de especialistas]] (canonico)
- [[pua/agents/matriz-responsabilidades|Matriz de responsabilidades]] (canonico)
- [[pua/protocol/canonicidade|Canonicidade do framework]]




