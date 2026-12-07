---
id: SKILL-DECISION-003
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/skill-003
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### SKILL-DECISION-003 — Unificação de API + APIDOTNET em especialista-api

**Problema:**
O framework possuía duas skills separadas para API: `SKL-API` (contrato HTTP abstrato) e `SKL-APIDOTNET` (implementação concreta em ASP.NET Core .NET 10). A separação criava complexidade desnecessária no roteamento, exigindo dois nós no grafo de execução para uma única responsabilidade funcional (expor um caso de uso via HTTP). A dependência `API → APIDOTNET` era sempre sequencial, nunca paralela, e o ganho de separação não justificava o custo adicional de orquestração.

**Mudança:**
As skills `SKL-API` e `SKL-APIDOTNET` foram unificadas em uma única skill `SKL-API` (`especialista-api`), cobrindo:
- Frente 1: contrato HTTP abstrato (endpoints, rotas, verbos, status codes, paginação, versionamento, breaking changes, contratos de erro);
- Frente 2: implementação concreta em ASP.NET Core .NET 10 (Minimal APIs vs Controllers, TypedResults, ProblemDetails, OpenAPI/Swagger, model binding, endpoint filters, middleware, authN/authZ wiring, rate limiting, output caching, System.Text.Json, Program.cs/MapGroup);
- Padrões de qualidade de API (semântica HTTP, ProblemDetails, OpenAPI completa com exemplos);
- Padrões de qualidade de código (DI sem duplicação, estrutura src/, Program.cs organizado, sem EnsureCreatedAsync).

O prefixo `APIDOTNET-` foi removido. O prefixo `API-` permanece como canônico para todas as decisões da skill unificada.

**Evidência:**
Solicitação do usuário do framework: criar skills especialistas do zero, substituindo as catalogadas. A primeira skill solicitada foi "especialista-api" para construir APIs de qualidade em C# e .NET 10. A separação artificial entre contrato e implementação não agregava valor suficiente para justificar a complexidade de orquestração.

**Impacto:**
- `.ai/pua/skills/especialista-api/SKILL.md`: criado com a definição completa da skill unificada
- `.ai/pua/agents/catalogo-agentes.md`: SKL-APIDOTNET removida; SKL-API atualizada para `especialista-api`; prefixo `APIDOTNET-` removido; seções detalhadas fundidas; tabela de autoridades atualizada; tabela de modelo atualizada
- `.ai/pua/agents/mapa-especialidades.md`: seções 9 (API) e 9.5 (APIDOTNET) fundidas em uma seção unificada; matriz de dependências atualizada (coluna APIDOTNET removida); seção detalhada de API substituída
- `.ai/pua/agents/regras-selecao-especialistas.md`: seções de seleção de API e APIDOTNET fundidas em regras unificadas; matriz de tipo de problema atualizada; combinações comuns atualizadas; combinações TESTINT atualizadas
- `.ai/pua/agents/roteamento-especialistas.md`: APIDOTNET removido como nó separado; matriz de roteamento atualizada; grafo de novo endpoint simplificado; seção de correção de implementação HTTP atualizada
- `.ai/pua/agents/orquestracao-skills.md`: seções API e API .NET (APIDOTNET) fundidas em uma seção unificada
- `.ai/pua/framework/README-framework.md`: lista de skills atualizada; seção de descrição atualizada; seção de não-invasão atualizada
- Grafo de execução simplificado: `API → APIDOTNET` (sequencial) torna-se `especialista-api` (único nó)

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





