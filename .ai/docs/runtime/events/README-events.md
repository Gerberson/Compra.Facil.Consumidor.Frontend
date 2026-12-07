---
id: README-events
tipo: runtime
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/runtime
  - escopo/framework
---

# Runtime de Eventos

> Raiz canônica: `.ai/docs/runtime/events/` (ver [[pua/protocol/caminhos|Mapa de Caminhos]]).
> Formato de arquivo: um arquivo por demanda (`REQ-XXX.md`), blocos `## EVT-NNN`
> com os campos obrigatórios de [[pua/protocol/eventos|Eventos]] seção 2.
> Eventos são **append-only**.

## Tipos de evento

Enum canônico consumido pelo gate `check-runtime.ps1` (PROTOCOL-DECISION-043).
Fonte: [[pua/protocol/eventos|eventos.md]] seção 6.

- `DEMANDA_CRIADA`
- `DEMANDA_ATUALIZADA`
- `DEMANDA_CONCLUIDA`
- `DEMANDA_BLOQUEADA`
- `DEMANDA_CANCELADA`
- `ESTADO_ALTERADO`
- `AGENTE_SELECIONADO`
- `AGENTE_INICIADO`
- `AGENTE_CONCLUIDO`
- `AGENTE_BLOQUEADO`
- `AGENTE_FALHOU`
- `REQUEST_CRIADA`
- `REQUEST_ENVIADA`
- `RESPONSE_RECEBIDA`
- `HANDOFF_CRIADO`
- `HANDOFF_RECEBIDO`
- `DECISAO_CRIADA`
- `DECISAO_ATUALIZADA`
- `CONTRATO_CRIADO`
- `CONTRATO_ATUALIZADO`
- `CONFLITO_IDENTIFICADO`
- `CONFLITO_RESOLVIDO`
- `PACOTE_PRONTO`
- `IMPLEMENTACAO_INICIADA`
- `IMPLEMENTACAO_CONCLUIDA`
- `ARQUIVO_ALTERADO`
- `TESTE_EXECUTADO`
- `BUILD_EXECUTADO`
- `VALIDACAO_INICIADA`
- `VALIDACAO_CONCLUIDA`
- `FALHA`
- `RETRY`
- `BLOQUEIO`
- `RECUPERACAO_INICIADA`
- `RECUPERACAO_CONCLUIDA`
- `CORRECAO_SOLICITADA`
- `CORRECAO_INICIADA`
- `CORRECAO_CONCLUIDA`
- `APROVADO`
- `REPROVADO`

## Fila de requests

Formato declarado em `.ai/docs/runtime/queue/REQ-XXX-queue.md`:
colunas `REQUEST_ID`, `AGENTE`, `SKILL`, `ESTADO`, `DEPENDS_ON`, `CREATED_AT`
e uma coluna de ação (`PROXIMA_ACAO` ou `RESPONSABILIDADE`).
Estados: `PENDENTE → EM_EXECUCAO → CONCLUIDO | FALHOU | BLOQUEADO`.

## Navegação

- [[pua/protocol/eventos|Eventos]]
- [[pua/protocol/caminhos|Mapa de Caminhos]]
