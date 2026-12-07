---
id: SKILL-DECISION-001
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/skill-001
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### SKILL-DECISION-001 — Skill API .NET (APIDOTNET)

**Problema:**
Decisões de implementação de APIs HTTP com ASP.NET Core .NET 10 (Minimal APIs vs Controllers, TypedResults, ProblemDetails, endpoint filters, OpenAPI, middleware, auth wiring, versioning, rate limiting, serialização na borda) não são cobertas por nenhuma Skill existente. A Skill `api` define contratos HTTP abstratos (verbos, rotas, status codes) mas não o mecanismo concreto de implementação. A Skill `csharp-dotnet` exclui explicitamente ASP.NET Core de sua responsabilidade.

**Responsabilidade:**
Guiar a implementação de APIs HTTP com ASP.NET Core .NET 10: escolha entre Minimal APIs e Controllers, padrões de resposta (`TypedResults`, `ProblemDetails`), OpenAPI, model binding, validação na camada HTTP, filters, middleware, authN/authZ wiring, versionamento, rate limiting, serialização na borda, health checks, logging estruturado e integração com EF Core no nível da API.

**Por que Skills existentes não são suficientes:**
- Skill `api` (prefixo `API-`): define contratos HTTP abstratos, não mecanismos de implementação de framework.
- Skill `csharp-dotnet` (prefixo `DOTNET-`): responsável por linguagem C# e estrutura de projeto, exclui explicitamente ASP.NET Core (controllers, minimal APIs, filters, middleware, routing, model binding, ProblemDetails).
- Nenhuma outra Skill cobre a lacuna entre contrato HTTP e implementação concreta no framework.

**Nova responsabilidade:**
Concretizar o contrato HTTP definido pela Skill API em implementação ASP.NET Core .NET 10, produzindo decisões sobre mecanismos do framework, padrões de resposta, tratamento de erro, OpenAPI, middleware, auth, versioning e serialização.

**Benefício:**
- Reduz decisões de implementação HTTP deixadas ao Implementador sem orientação;
- Elimina uso de abordagens ASP.NET Core obsoletas ou desaconselhadas;
- Garante consistência entre contrato HTTP e comportamento real do endpoint;
- Padroniza tratamento de erro HTTP com ProblemDetails/RFC 9457;
- Centraliza conhecimento de ASP.NET Core .NET 10 em uma Skill específica.

**Impacto:**
- Skills `api` e `csharp-dotnet` permanecem inalteradas (APIDOTNET não invade suas responsabilidades);
- Catalogada como `SKL-APIDOTNET` (prefixo `APIDOTNET-`);
- Registrada em `catalogo-agentes.md`, `mapa-especialidades.md`, `regras-selecao-especialistas.md`, `roteamento-especialistas.md`, `orquestracao-skills.md`;
- Depende de `API` (contrato HTTP), `CQRS` (fluxo), `DDD` (domínio), `DOTNET` (linguagem);
- Pode executar em paralelo com `SOLID`, `Design Patterns`, `Infraestrutura`, `Testes`;
- Alimenta `Implementador` e `Testes`.

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





