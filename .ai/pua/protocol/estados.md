---
id: estados
tipo: protocolo
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/protocolo
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Estados dos Agentes e das Etapas

## 1. Objetivo

Define os estados possíveis durante a execução de uma demanda.

Os estados são usados em duas dimensões:

- estado da demanda (global);
- estado da etapa/execução do agente (local).

Quando houver conflito entre esta lista e qualquer outro documento, prevalece `.ai/pua/protocol/protocolo.md`.

---

# 2. Estados da demanda (globais)

## PENDENTE

A demanda foi recebida, mas ainda não foi analisada.

## EM_ANALISE

O Orquestrador está analisando a demanda (objetivo, escopo, critérios, especialistas).

## PLANEJADA

O Orquestrador possui um plano de execução.

## AGUARDANDO_ESPECIALISTAS

O plano definiu especialistas e está aguardando a execução dos que ainda não iniciaram.

## EM_ANALISE_ESPECIALIZADA

Pelo menos um especialista está executando sua responsabilidade.

## AGUARDANDO_CONSOLIDACAO

Os especialistas produziram seus Handoffs e o Orquestrador está consolidando.

## PRONTA_PARA_IMPLEMENTACAO

O Pacote de Implementação está PRONTO e o Implementador pode iniciar.

## EM_IMPLEMENTACAO

O Implementador está modificando código.

## AGUARDANDO_VALIDACAO

O Implementador concluiu e o Validador ainda não iniciou.

## EM_VALIDACAO

O Validador está executando a validação independente.

## APROVADA

O Validador emitiu APROVADO. Estado terminal de validação.

Somente o Validador pode produzir APROVADA — e apenas quando existir um
**relatório de validação persistido** (`.ai/docs/artifacts/validacao/` ou
`.ai/docs/artifacts/decisoes/REQ-XXX-validacao.md`) contendo os campos de
transparência `MODELO_NIVEL`, `TENTATIVA` e `STATUS` (PROTOCOL-DECISION-003).

A ausência do relatório persistido invalida o evento `APROVADO`.

## CONCLUIDA

O Orquestrador finalizou o encerramento (relatório, memória, eventos, plano marcado).

A transição oficial terminal é:

```text
EM_VALIDACAO
    ↓
APROVADA
    ↓
CONCLUIDA
```

---

# 3. Estados de falha e exceção

## BLOQUEADA

A execução não pode continuar porque existe dependência ou informação crítica ausente.

## CONFLITO

Existem decisões ou informações incompatíveis que precisam de resolução.

## AGUARDANDO_CORRECAO

A validação encontrou problemas e a demanda aguarda correção localizada.

## FALHA

Uma etapa falhou de forma não transitória.

## AGUARDANDO_RECUPERACAO

A falha foi registrada e o Orquestrador está determinando a estratégia de recuperação.

## RECUPERANDO

A estratégia de recuperação está em execução.

## LOOP_DETECTADO

O mesmo problema persiste sem progresso após múltiplos ciclos.

## ESCALADA

A falha excedeu a capacidade de recuperação local e foi escalada.

## CANCELADA

A demanda foi cancelada pelo usuário ou pelo Orquestrador.

---

# 4. Estados de execução do agente (local)

Cada execução de agente possui estado próprio:

## PENDENTE

A Request foi criada, mas o agente ainda não iniciou.

## EM_EXECUCAO

O agente está executando.

## CONCLUIDO

O agente produziu seus artefatos obrigatórios sem bloqueios críticos.

## BLOQUEADO

A execução não pode continuar porque falta informação ou permissão.

## CONFLITO

O agente identificou decisões incompatíveis que afetam sua responsabilidade.

## FALHOU

A execução falhou e não pôde produzir artefatos.

---

# 5. Tokens de saída (mensagens)

Os tokens usados nas mensagens e Handoffs entre agentes:

- `APROVADO` — somente o Validador emite, como token da mensagem de validação.
- `REPROVADO` — somente o Validador emite.
- `IMPLEMENTADO` — somente o Implementador emite.
- `BLOQUEIO` — qualquer agente pode emitir.
- `CONFLITO` — qualquer agente pode emitir.
- `DÚVIDA` — qualquer agente pode emitir.

Distinção importante:

- `APROVADA` (estado da demanda, feminino) vs `APROVADO` (token da mensagem, masculino).
- `BLOQUEADA` (estado da demanda) vs `BLOQUEIO` (token da mensagem) vs `BLOQUEADO` (estado de execução do agente).
- `CONCLUIDA` (estado da demanda) vs `CONCLUIDO` (estado de execução do agente).

---

# 6. Transições permitidas

Fluxo normal:

```text
PENDENTE
→ EM_ANALISE
→ PLANEJADA
→ AGUARDANDO_ESPECIALISTAS
→ EM_ANALISE_ESPECIALIZADA
→ AGUARDANDO_CONSOLIDACAO
→ PRONTA_PARA_IMPLEMENTACAO
→ EM_IMPLEMENTACAO
→ AGUARDANDO_VALIDACAO
→ EM_VALIDACAO
→ APROVADA
→ CONCLUIDA
```

Fluxo de correção:

```text
EM_VALIDACAO
→ AGUARDANDO_CORRECAO
→ EM_IMPLEMENTACAO
→ AGUARDANDO_VALIDACAO
→ EM_VALIDACAO
```

Fluxo de conflito:

```text
QUALQUER ESTAPA
→ CONFLITO
→ RESOLUÇÃO
→ CONTINUAÇÃO
```

Fluxo de bloqueio:

```text
QUALQUER ETAPA
→ BLOQUEADA
→ INFORMAÇÃO RECEBIDA
→ CONTINUAÇÃO
```

Fluxo de falha:

```text
EXECUTANDO
→ FALHA
→ AGUARDANDO_RECUPERACAO
→ RECUPERANDO
→ EXECUTANDO
```

Ou:

```text
RECUPERANDO
→ BLOQUEADA
```

Ou:

```text
RECUPERANDO
→ ESCALADA
```

Ou:

```text
RECUPERANDO
→ LOOP_DETECTADO
```

---

# 7. Regras

## 7.1

Um agente não pode declarar CONCLUIDO se existir um BLOQUEIO crítico.

## 7.2

Um conflito crítico deve ser resolvido antes da implementação dependente.

## 7.3

Uma dúvida que não afeta a decisão pode ser registrada sem bloquear a etapa.

## 7.4

Uma dúvida que afeta diretamente uma decisão deve bloquear a etapa.

## 7.5

APROVADA significa que a implementação foi verificada pelo Validador contra os critérios aplicáveis.

CONCLUIDA significa que o encerramento foi finalizado pelo Orquestrador.

## 7.6

O estado não substitui o resultado.

O artefato produzido continua sendo a fonte de informação da etapa.

## 7.7

Falha de uma etapa não significa falha da demanda inteira.

O estado da demanda deve representar o estado global.

O estado da execução deve representar o estado específico daquela tentativa.

---

# 8. Autoridade exclusiva do Validador

Uma demanda somente pode assumir:

```text
APROVADA
```

quando o Validador tiver produzido uma validação final positiva (token `APROVADO`)
e existir relatório de validação persistido com os campos de transparência
(`MODELO_NIVEL`, `TENTATIVA`, `STATUS`).

O Implementador nunca pode produzir APROVADA.

O Orquestrador nunca pode produzir APROVADA.

Especialistas nunca podem produzir APROVADA.

Um critério operacional `NÃO_VALIDÁVEL` (startup, smoke test, contract sync)
impede `APROVADA`, salvo escalada explícita do usuário registrada como decisão
(PROTOCOL-DECISION-003).

A transição terminal oficial é:

```text
EM_VALIDACAO
    ↓
APROVADA
    ↓
CONCLUIDA
```

Somente após essa transição a demanda pode ser encerrada.

