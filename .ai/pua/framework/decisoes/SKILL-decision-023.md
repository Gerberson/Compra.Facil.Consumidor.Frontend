---
id: SKILL-DECISION-023
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/skill-023
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### SKILL-DECISION-023 — Convenção "um tipo público por arquivo"

**Problema:** Arquivos de `Commands`/`Queries` agrupavam múltiplos tipos (Command + Validator + Handler) em um único arquivo cujo nome não correspondia a nenhum deles (ex.: `CriarProduto.cs` continha `CriarProdutoCommand`/`CriarProdutoValidator`). Havia também *aggregators* (`Lote.cs`, `ApiRequests.cs`, `OperacoesLote.cs`, `EstoqueDtos.cs`, `ValueObjectsTests.cs`) com muitos tipos, dificultando localização, navegação e revisão.

**Evidência:** 53 arquivos com múltiplos tipos ou nome divergente na camada `Application`, `WebAPI/Endpoints` e `Tests`.

**Mudança:** Adotada a convenção canônica: **cada arquivo `.cs` contém exatamente um tipo público de alto nível, e o nome do arquivo é igual ao nome do tipo**. Tipos organizados por papel em subpastas por agregado: `Commands/`, `Queries/`, `Validators/`, `Handlers/` (Além de `Dtos/`, `Services/`, `Common/`). Requests HTTP em `WebAPI/Endpoints/Requests/`. Tipo genérico e seu correspondente não-genérico de mesmo nome-base (`Result` e `Result<T>`) são aceitos no mesmo arquivo (mesmo nome-base).

**Impacto:** `.ai/pua/skills/especialista-clean-code/SKILL.md` (nova convenção); reorganização física de `src/Application`, `src/WebAPI/Endpoints` e `src/Tests`; `GlobalUsings.cs` por projeto (`Application`, `WebAPI`, `Tests`).

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





