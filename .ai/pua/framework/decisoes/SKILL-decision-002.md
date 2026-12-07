---
id: SKILL-DECISION-002
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/skill-002
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### SKILL-DECISION-002 — Documentação Swagger/OpenAPI completa com exemplos (APIDOTNET)

**Problema:**
A Skill APIDOTNET instruía sobre geração de OpenAPI de forma genérica, mas não cobria documentação completa com Swagger (Swagger UI, info do documento, tags, metadados de operação, documentação de request/response, exemplos de requisição e resposta, security schemes, geração build-time). A seção "OpenAPI (.NET 10)" era insuficiente para orientar o Implementador na criação de uma documentação rica e verificável.

**Mudança:**
A seção "OpenAPI (.NET 10)" foi expandida para "Documentação OpenAPI / Swagger" com 9 subseções:

1. Swagger UI — setup, rota, ambiente Dev vs produção, cache
2. Info do documento — título, versão, descrição, contato, licença, múltiplos documentos
3. Tags e agrupamento — `WithTags`, `WithGroupName`, `ShouldInclude`
4. Metadados de operação — `WithSummary`, `WithDescription`, `WithName`, `Deprecated`, `ExcludeFromDescription`
5. Documentação de request — `Accepts<T>`, descrição de parâmetros, schema do body
6. Documentação de response — `Produces<T>`, `TypedResults`, `Results<T1,T2>`, `ProducesProblem`
7. Exemplos de request e response — **2 caminhos com precedência**: nativo .NET 10 (transformers, `OpenApiSchema.Example`, `IOperationTransformer`) como preferido; Swashbuckle (`[SwaggerRequestExample]`, `IExampleProvider`, `[SwaggerResponseExample]`) como alternativa
8. Security schemes — Bearer JWT, OAuth2, API Key; nativo + Swashbuckle
9. Regra de consistência — documentação deriva do contrato; divergência é bloqueio

**Evidência:**
Solicitação do usuário do framework: skill deve instruir criação de documentação completa com Swagger com exemplos de requisição e resposta. A seção anterior era genérica demais e não especificava exemplos, security schemes ou o caminho Swashbuckle como alternativa.

**Impacto:**
- `.ai/pua/skills/api-dotnet/SKILL.md`: responsabilidade, entrada, saída, autoridade, regra fundamental e seção OpenAPI expandidas
- `.ai/pua/agents/catalogo-agentes.md`: responsabilidade e autoridade do SKL-APIDOTNET atualizadas
- `AGENTS.md`: descrição da skill atualizada

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





