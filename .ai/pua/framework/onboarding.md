---
id: onboarding
tipo: framework
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/framework
  - escopo/framework
---

# PUA em 1 Página — Onboarding

> Resumo operacional para a **primeira leitura**. Não cria regra: cada bloco aponta
> para o documento canônico (PROTOCOL-DECISION-046). Em divergência, o canônico vence
> — ver [[pua/protocol/canonicidade|Canonicidade]].

## 1. O que é

O PUA (Protocolo Universal de Agentes) executa demandas com agentes em papéis
distintos: **Orquestrador** coordena, **Skills** decidem, **IMPLEMENTADOR** escreve
código, **VALIDADOR** aprova. O produto de cada etapa é um **artefato persistido**,
nunca memória de conversa.

## 2. Ordem de leitura (primeira execução)

| # | Documento | Para quê |
| --- | --- | --- |
| 1 | Este arquivo | Mapa mental |
| 2 | [[pua/protocol/caminhos|caminhos.md]] | Onde vive cada artefato |
| 3 | [[pua/framework/runbook|runbook.md]] | Os 15 passos do recebimento à conclusão |
| 4 | [[pua/protocol/protocolo|protocolo.md]] | Princípios e Definição de Pronto |
| 5 | [[pua/skills/INDEX|Skills]] | Catálogo único de Skills |

Só depois: o canônico da etapa que for executar (regra de leitura mínima,
[[pua/protocol/canonicidade|canonicidade.md]] secao 2).

## 3. Vocabulário (3 classes — não são sinônimos)

| Classe | Gênero/idioma | Exemplos |
| --- | --- | --- |
| Estado da demanda | PT, feminino | `PENDENTE`, `EM_ANALISE`, `APROVADA`, `CONCLUIDA`, `BLOQUEADA`, `CONFLITO` |
| Token de saída (mensagem) | PT, masculino | `APROVADO`, `REPROVADO`, `IMPLEMENTADO`, `BLOQUEIO`, `DÚVIDA` |
| Tipo de mensagem | EN | `REQUEST`, `HANDOFF`, `BLOCK`, `CONFLICT`, `CONTEXT_REQUEST` |

Distinções deliberadas: `APROVADA ≠ APROVADO`; `BLOQUEADA ≠ BLOQUEIO ≠ BLOQUEADO`;
`CONCLUIDA ≠ CONCLUIDO`. Detalhe: [[pua/protocol/protocolo|protocolo.md]] secao 2.4.2.

## 4. Papéis e permissões

| Papel | Modifica código? | Aprova? | Produto |
| --- | --- | --- | --- |
| Orquestrador | NÃO | NÃO | Plano, consolidação, pacote, estados |
| Skills | NÃO | NÃO | Decisões (`ARQFE-`, `IMPFE-`, `VALFE-`, `ARQ-`, ...), contratos, handoffs |
| IMPLEMENTADOR | **SIM** (único) | NÃO | Código + testes + evidências |
| VALIDADOR | NÃO | **SIM** (único) | `APROVADO`/`REPROVADO` com evidências |

## 5. Máquina de estados (resumo)

```text
PENDENTE → EM_ANALISE → PLANEJADA → AGUARDANDO_ESPECIALISTAS
→ EM_ANALISE_ESPECIALIZADA → AGUARDANDO_CONSOLIDACAO
→ PRONTA_PARA_IMPLEMENTACAO → EM_IMPLEMENTACAO → AGUARDANDO_VALIDACAO
→ EM_VALIDACAO → APROVADA → CONCLUIDA
                    └→ AGUARDANDO_CORRECAO → (máx. 3 ciclos → LOOP_DETECTADO)
```

Lista canônica e transições: [[pua/protocol/estados|estados.md]].

## 6. Artefatos (o que nasce em cada etapa)

| Etapa | Artefato | Caminho |
| --- | --- | --- |
| Recebimento | Plano `REQ-XXX` | `.ai/docs/plans/REQ-XXX.md` |
| Eventos | `EVT-NNN` (append-only) | `.ai/docs/runtime/events/REQ-XXX.md` |
| Fila | Requests por agente | `.ai/docs/runtime/queue/REQ-XXX-queue.md` |
| Descoberta | Descoberta (KNW primeiro) | `.ai/docs/artifacts/analises/` |
| Skills | Handoffs | `.ai/docs/handoffs/REQ-XXX/` |
| Consolidação | Pacote de Implementação | `.ai/docs/artifacts/implementacao/` |
| Validação | Relatório de validação | `.ai/docs/artifacts/validacao/` |
| Conclusão | Relatório + `KNW-XXX` | `.ai/docs/plans/`, `.ai/docs/artifacts/projeto/` |

## 7. Definição de Pronto (7 itens — nenhum opcional)

1. Validador emitiu `APROVADO` (demanda `APROVADA`).
2. Relatório em `.ai/docs/plans/REQ-XXX-relatorio.md`.
3. Conhecimento promovido (`KNW-XXX` em `.ai/docs/artifacts/projeto/indice.md`).
4. Evento `EVT DEMANDA_CONCLUIDA` registrado.
5. Plano marcado `CONCLUIDA`.
6. Fila sem requests pendentes.
7. Verificação operacional executada (suite de gates / perfil tecnológico) e
   documentada na validação.

Fonte: [[pua/protocol/protocolo|protocolo.md]] secao 7.1.

## 8. Em caso de dúvida

**Pare e pergunte.** Nunca invente requisito, regra, contrato ou estrutura.

| Situação | Sinal |
| --- | --- |
| Informação necessária ausente | `CONTEXT_REQUEST` |
| Impossível decidir com segurança | `BLOCK` |
| Duas fontes se contradizem | `CONFLICT` (nunca arbitrar) |

## 9. Verificação contínua

```powershell
pwsh .ai/pua/scripts/check-all.ps1   # deve retornar RESULTADO GERAL: PASS
```
