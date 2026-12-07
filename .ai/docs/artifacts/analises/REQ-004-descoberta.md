---
id: REQ-004-descoberta
tipo: analise
status: CONCLUIDA
req: REQ-004
criado: "2026-12-07"
tags:
  - req/004
  - tipo/analise
  - fase/descoberta
---

# Descoberta do Projeto — REQ-004

> Demanda: [[docs/plans/REQ-004|REQ-004]].
> Fase 4 (execucao-final.md). A Descoberta não decide a solução; fornece evidências.

## Conhecimento aplicado

`KNW_USADOS: NENHUM` — `.ai/docs/artifacts/projeto/indice.md` ainda não existe
(esta é a primeira demanda com artefatos em `.ai/docs/`). Conforme
PROTOCOL-DECISION-022, a ausência é declarada em vez de substituída por suposição.

## Escopo examinado

| Área | Evidência |
| --- | --- |
| Framework | `.ai/pua/` — protocol (20 docs), agents (23 docs), skills (12 + template), framework (4 + decisoes/78), templates (27), scripts (12) |
| Vault | 150 arquivos verificados por `check-vault.ps1` (147 PASS / 3 FAIL) |
| Runtime | `.ai/docs/runtime/` criado nesta demanda; `.ai/runtime/` não existe |
| Projeto | `docs/` (protótipo, design system, backend REQ-001) — fora do escopo desta demanda |

## Evidências de divergência (base dos itens 1–3)

1. **Skills fora do catálogo**: `skills/INDEX.md` lista 9 skills; a pasta tem 12
   (`especialista-arquiteto-frontend`, `especialista-implementador-frontend`,
   `especialista-validador-frontend` sem entrada). Nenhuma menção a
   `ARQFE`/`IMPFE`/`VALFE` em `agents/` (grep: 0 ocorrências).
2. **Caminhos divergentes**: SKILLs de frontend citam `.ai/protocol/skills.md` e
   `.ai/artifacts/*`; canônico é `.ai/pua/protocol/*` e `.ai/docs/*`.
   `check-runtime.ps1` valida `.ai/runtime/` enquanto `runbook.md`/`protocolo.md`
   mandam persistir em `.ai/docs/runtime/` (CONFLICT-001 do plano).
   Enum de tipos vazio: "Tipos no enum canonico: 0" ⇒ gate de tipo de evento
   desativado por ausência de `README-events.md`.
3. **Gates backend-cêntricos**: `execucao-final.md` Fase 15/26.5 e
   `runbook.md` secao 10–12 exigem `dotnet test`, `dotnet ef migrations list`,
   `/openapi/v1.json`, `check-contract.ps1`, `check-type-file-match.ps1`
   ("um tipo público por arquivo" — regra C#). Nenhum perfil tecnológico declarado.
4. **Derivados**: `canonicidade.md` secao 5 declara 4 documentos redundantes com
   conversão pendente. Tamanhos atuais: `workflow.md` 4,8 KB,
   `pipeline-orquestrador.md` 7,4 KB, `orquestracao-skills.md` 3,5 KB,
   `mapa-especialidades.md` 17,1 KB (o maior ainda reimplementa o catálogo).
5. **Baseline de gates**: `check-all.ps1` → `RESULTADO GERAL: FAIL` (gate
   "Integridade do vault" — 3 SKILLs de frontend sem frontmatter).
6. **Entrada do repo**: não existe `AGENTS.md`/`README.md` na raiz, apesar do
   changelog do `protocolo.md` afirmar a referência.
7. **Versão**: `protocolo.md` declara "Versão: 1.0.0" com changelog 1.0.1.

## Classificação (Fase 5)

**COMPLEXA** — múltiplos documentos canônicos, gates e scripts impactados; sem
fast-path (falha nos critérios 3 e 6 do gate de 8: há mudança de contrato de
execução e risco de regressão nos gates).
