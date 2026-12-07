---
id: SKILL-DECISION-013
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/skill-013
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### SKILL-DECISION-013 — especialista-api: padrões OpenAPI no .NET 10

**Problema:** A skill instruía `WithOpenApi()` e não cobria as particularidades do pipeline OpenAPI do .NET 10, causando erros sucessivos (`ASPDEPR002`, `KeyNotFoundException`, `NullReferenceException`) e schemas de response ausentes.

**Evidência:** Falhas reais durante a implementação REQ-001; `WithOpenApi` obsoleto; namespaces `Microsoft.OpenApi` (sem `.Models`); `Content` somente leitura; `Examples` nulo; necessidade de `Produces<T>` e de evitar `200` espúrio.

**Mudança:** Reescritas as seções de documentação OpenAPI/Swagger e adicionada a seção "Padrões OpenAPI no .NET 10" com regras: nunca `WithOpenApi`; transformers; acesso null-safe; `EnsureResponse`/`Produces<T>`; sem `200` espúrio; arquivos com content types; Swagger UI via `Swashbuckle.AspNetCore.SwaggerUI` consumindo `/openapi/v1.json`; contract sync. Adicionada alternativa de contrato de erro (notificações) ao lado de ProblemDetails.

**Impacto:** `.ai/pua/skills/especialista-api/SKILL.md`.

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





