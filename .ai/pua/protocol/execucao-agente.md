---
id: execucao-agente
tipo: protocolo
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/protocolo
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Protocolo de Execução de Agentes

## Estados

Uma execução pode possuir:

- CRIADA
- ENVIADA
- RECEBIDA
- EM_EXECUCAO
- AGUARDANDO_CONTEXTO
- CONCLUIDA
- BLOQUEADA
- FALHOU
- CANCELADA

---

## Fluxo Normal

CRIADA
↓
ENVIADA
↓
RECEBIDA
↓
EM_EXECUCAO
↓
CONCLUIDA

---

## Falta de Contexto

EM_EXECUCAO
↓
AGUARDANDO_CONTEXTO
↓
RECEBIDA
↓
EM_EXECUCAO
↓
CONCLUIDA

---

## Bloqueio

EM_EXECUCAO
↓
BLOQUEADA
↓
ORQUESTRADOR
↓
nova ação ou encerramento

---

## Falha

EM_EXECUCAO
↓
FALHOU
↓
ORQUESTRADOR
↓
retry ou correção

---

## Cancelamento

CRIADA
ou
ENVIADA
ou
RECEBIDA
↓
CANCELADA

---

## Regras

Uma execução não pode pular estados sem justificativa.

Uma execução concluída não deve ser executada novamente automaticamente.

Retries devem possuir nova tentativa.

Cada tentativa deve possuir identificação própria.

---

## Retry

Exemplo:

REQ-001
MSG-023
Tentativa 1 → FALHOU

REQ-001
MSG-024
Tentativa 2 → CONCLUIDA

Nunca sobrescrever a tentativa anterior.

---

## Idempotência

Se a mesma mensagem for recebida novamente:

verificar seu ID antes de executar.

Se já estiver CONCLUIDA:

não executar novamente sem autorização explícita.

---

## Persistência

O estado da execução deve ser persistido em:

.ai/docs/runtime/

O estado persistido deve permitir recuperar a execução após interrupção.

---

## Execução de Skills

Quando a Request tiver como destino uma Skill especialista, o Executor deve aplicar:

`.ai/pua/protocol/skills.md`

e:

`.ai/pua/templates/skill-execucao.md`

A execução deve seguir:

```text
REQUEST
   ↓
VALIDAR CONTRATO
   ↓
CARREGAR CONTEXTO
   ↓
EXECUTAR SKILL
   ↓
VALIDAR SAÍDA
   ↓
PRODUZIR RESPONSE
   ↓
PRODUZIR HANDOFF
```

O Executor não deve alterar a responsabilidade definida pela Skill.

O Executor também não deve:

* transformar análise em implementação;
* permitir que a Skill modifique código;
* permitir aprovação pela Skill;
* ocultar bloqueios;
* ocultar conflitos;
* descartar decisões;
* alterar o resultado produzido pela Skill.

A saída da Skill deve ser preservada e encaminhada ao Orquestrador.

