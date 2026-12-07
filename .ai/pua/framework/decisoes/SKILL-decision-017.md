---
id: SKILL-DECISION-017
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/skill-017
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### SKILL-DECISION-017 — Padrões de implementação da especialista-api

**Problema:** A skill descrevia responsabilidades e regras, mas não oferecia um guia concreto de "como implementar" (fluxo ponta a ponta e anti-padrões). Erros de OpenAPI no .NET 10 e divergências de contrato se repetiriam em novas demandas.

**Evidência:** Implementação REQ-001 (13 padrões extraídos; build 0/0, testes 26/26).

**Mudança:** Adicionada a seção "Padrões de Implementação" com 14 padrões — 6 focados (OpenAPI .NET 10 com transformers, exemplos nomeados múltiplos, `Produces<T>`, acesso null-safe, contrato de erro com notificações, CORS configurável) e 8 ponta a ponta (GET, POST, PUT, PATCH, DELETE, lote, exportação, importação), com anti-padrões e snippets validados.

**Impacto:** `.ai/pua/skills/especialista-api/SKILL.md`.

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





