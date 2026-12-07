---
id: README-templates
tipo: template
status: ATIVO
para: README-templates
tags: [tipo/template, escopo/framework]
---

# Templates — Índice

> Artefatos gerados não devem usar o símbolo de seção (U+00A7); referencie seções como `seção N`.

Este diretório contém schemas Markdown para todos os tipos de artifact do PUA.
Cada template é um fill-in: copie, preencha os placeholders `{{...}}` e persista
no caminho apropriado (ver `.ai/docs/artifacts/README-artifacts.md`).

| Template | Quando usar | Quem escreve | Onde persistir |
|---|---|---|---|
| `_template.md` | Base para criar novo template | — | — |
| `handoff.md` | Transferir resultado entre agentes | Orquestrador/Implementador/Validador/Skills | `.ai/docs/artifacts/handoffs/` |
| `decisao.md` | Registrar decisão de especialista | Skills | `.ai/docs/artifacts/decisoes/REQ-XXX-<SKILL>-NNN.md` |
| `decisao-governada.md` | Decisão com lifecycle (PROPOSTA→APROVADA→...) | Skills + Orquestrador | `.ai/docs/artifacts/decisoes/` |
| `contrato.md` | Contrato formal (HTTP, interno) | Skills (API, CQRS, etc.) | `.ai/docs/artifacts/contratos/` |
| `contrato-api.md` | Contrato canônico da API (request/response, schemas, sync com OpenAPI) | especialista-api | `.ai/docs/artifacts/contratos/REQ-XXX/contratos-api.md` |
| `contexto.md` | Contexto consolidado da demanda | Orquestrador | `.ai/docs/artifacts/contexto/` |
| `contexto-agente-execucao.md` | Contexto de execução (Request) | Orquestrador | `.ai/docs/artifacts/contexto/` |
| `pacote-implementacao.md` | Pacote consolidado para Implementador | Orquestrador | `.ai/docs/artifacts/implementacao/REQ-XXX-IMP-NNN.md` |
| `plano-demanda.md` | Plano completo da demanda (31 secoes) - MEDIA e COMPLEXA | Orquestrador | `.ai/docs/plans/REQ-XXX.md` |
| `plano-demanda-fast.md` | Plano fast-path da demanda (17 secoes) - SIMPLES com gate aprovado | Orquestrador | `.ai/docs/plans/REQ-XXX.md` |
| `plano-execucao.md` | Plano de execucao detalhado (sequencia procedural por etapa) | Orquestrador | `.ai/docs/handoffs/REQ-XXX/PLANO-EXECUCAO.md` |
| `cobertura-metas.md` | Metas de cobertura da demanda (fonte da verdade do gate) | Skill de Testes | `.ai/docs/artifacts/validacao/REQ-XXX-cobertura-metas.md` |
| `implementacao.md` | Handoff do Implementador (após implementar) | Implementador | `.ai/docs/artifacts/implementacao/` |
| `validacao.md` | Handoff do Validador (APROVADO/REPROVADO) | Validador | `.ai/docs/artifacts/validacao/` |
| `recuperacao.md` | Plano de recuperação após falha | Orquestrador | `.ai/docs/artifacts/` |
| `conflito.md` | Conflito entre decisões | Qualquer agente | `.ai/docs/artifacts/` |
| `bloqueio.md` | Bloqueio da demanda | Qualquer agente | `.ai/docs/artifacts/` |
| `evento.md` | Evento individual (referência; prática é append-only em `runtime/events/`) | Orquestrador | `.ai/docs/runtime/events/REQ-XXX.md` |
| `mensagem-agente.md` | Mensagem entre agentes (REQUEST/RESPONSE/HANDOFF/...) | Qualquer | `.ai/docs/artifacts/` |
| `skill-execucao.md` | Envelope de execução de Skill | Orquestrador | `.ai/docs/artifacts/` |
| `controle-qualidade.md` | Relatório do Controle de Qualidade | CQ | `.ai/docs/artifacts/` |
| `politica-modelos.md` | Decisão de nível de modelo por agente | Orquestrador | `.ai/docs/artifacts/` |
| `execucao-modelo.md` | Registro de execução de modelo | Orquestrador | `.ai/docs/runtime/events/` |
| `mapa-projeto.md` | Mapa do projeto (descoberta) | Descoberta | `.ai/docs/artifacts/projeto/` |
| `conhecimento-projeto.md` | Conhecimento reutilizável (`KNW-XXX`) | Orquestrador | `.ai/docs/artifacts/projeto/` |
| `relatorio-demanda.md` | Relatório final da demanda | Orquestrador | `.ai/docs/plans/REQ-XXX-relatorio.md` |

## Convenções

- Todo artifact deve referenciar o `REQ-XXX` ao qual pertence.
- Decisões, contratos e regras usam prefixos de ID (`DDD-001`, `API-001`, etc.).
- Handoffs são sempre persistidos (não dependem da memória de conversa).
- Templates começam com um cabeçalho de identificação; não remover.
- Placeholders `{{...}}` devem ser substituídos; não publicar template não-preenchido como artifact.

Para detalhes de cada tipo, leia o próprio template.




