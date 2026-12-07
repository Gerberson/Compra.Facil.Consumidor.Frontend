---
id: eventos
tipo: protocolo
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/protocolo
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Protocolo de Eventos

## ## 1. Objetivo

Definir o formato padrão para registrar acontecimentos relevantes durante a execução de uma demanda.

Eventos são registros operacionais.

Não são substitutos para decisões, contratos, Handoffs ou artefatos.

---

## ## 2. Identificação

Cada evento deve possuir:

- ID;
- REQ;
- timestamp;
- tipo;
- origem;
- destino, quando aplicável;
- ciclo;
- tentativa;
- estado anterior;
- estado atual;
- referência a artefatos;
- resumo;
- evidências;
- próxima ação.

---

## ## 3. Formato

```text
ID: EVT-001
REQ: REQ-001
Timestamp: 2026-09-02T14:30:00-03:00

Tipo: DEMANDA_CRIADA

Origem: ORQUESTRADOR
Destino: PIPELINE

Ciclo: 1
Tentativa: 1

Estado anterior: -
Estado atual: PENDENTE

Referências:
- requisito: REQ-001
- plano: .ai/docs/plans/REQ-001.md

Resumo:
Demanda recebida e registrada para execução.

Evidências:
- requisito original registrado.

Próxima ação:
Analisar requisito.
```

## 4. Eventos são append-only

Eventos nunca devem ser sobrescritos.

Uma nova ocorrência gera um novo evento.

## 5. Timestamp

Utilizar timestamp completo e ordenável.

Formato recomendado:

YYYY-MM-DDTHH:mm:ss±HH:mm

Exemplo:

2026-09-02T14:30:00-03:00

## 6. Tipos
### Demanda

DEMANDA_CRIADA
DEMANDA_ATUALIZADA
DEMANDA_CONCLUIDA
DEMANDA_BLOQUEADA
DEMANDA_CANCELADA

### Estado

ESTADO_ALTERADO

### Agentes

AGENTE_SELECIONADO
AGENTE_INICIADO
AGENTE_CONCLUIDO
AGENTE_BLOQUEADO
AGENTE_FALHOU

### Comunicação

REQUEST_CRIADA
REQUEST_ENVIADA
RESPONSE_RECEBIDA
HANDOFF_CRIADO
HANDOFF_RECEBIDO

### Decisões

DECISAO_CRIADA
DECISAO_ATUALIZADA
CONTRATO_CRIADO
CONTRATO_ATUALIZADO
CONFLITO_IDENTIFICADO
CONFLITO_RESOLVIDO

### Implementação

PACOTE_PRONTO
IMPLEMENTACAO_INICIADA
IMPLEMENTACAO_CONCLUIDA
ARQUIVO_ALTERADO

### Verificação

TESTE_EXECUTADO
BUILD_EXECUTADO
VALIDACAO_INICIADA
VALIDACAO_CONCLUIDA

### Falhas

FALHA
RETRY
BLOQUEIO
RECUPERACAO_INICIADA
RECUPERACAO_CONCLUIDA

### Correções

CORRECAO_SOLICITADA
CORRECAO_INICIADA
CORRECAO_CONCLUIDA

### Resultado

APROVADO
REPROVADO

## 7. Eventos mínimos

Uma execução deve registrar pelo menos:

DEMANDA_CRIADA
ESTADO_ALTERADO
AGENTE_SELECIONADO
AGENTE_INICIADO
AGENTE_CONCLUIDO
DECISAO_CRIADA, quando existir
CONTRATO_CRIADO, quando existir
IMPLEMENTACAO_INICIADA
IMPLEMENTACAO_CONCLUIDA
TESTE_EXECUTADO
BUILD_EXECUTADO
VALIDACAO_INICIADA
VALIDACAO_CONCLUIDA
DEMANDA_CONCLUIDA

Eventos de falha, retry, bloqueio e correção são adicionados quando ocorrerem.

## 8. Registro de arquivo alterado

Quando o Implementador alterar arquivos, registrar:

caminho;
ação;
motivo objetivo;
referência ao requisito/decisão;
ciclo;
tentativa.

Não armazenar necessariamente o conteúdo completo do arquivo.

## 9. Registro de teste

Registrar:

comando ou identificação do teste;
resultado;
duração quando disponível;
evidência;
ciclo;
tentativa.
## 10. Registro de build

Registrar:

comando;
resultado;
evidência;
ciclo;
tentativa.
## 11. Registro de validação

Registrar:

resultado;
critérios avaliados;
problemas encontrados;
evidências;
próxima ação.
## 12. Registro de falha

Toda falha relevante deve possuir:

ID da falha;
tipo;
severidade;
agente;
causa objetiva conhecida;
evidência;
ação de recuperação;
resultado da recuperação.
## 13. Registro de retry

Um retry deve criar novo evento.

Nunca transformar uma tentativa anterior em sucesso.

Exemplo:
```text
EVT-010
AGENTE_FALHOU
tentativa: 1

EVT-011
RETRY
tentativa: 2

EVT-012
AGENTE_CONCLUIDO
tentativa: 2
```

## 14. Rastreabilidade

Eventos devem referenciar IDs existentes sempre que possível:

REQ;
CA;
DEC;
CTR;
HND;
ERR;
pacote;
implementação;
validação;
EVT.

## 15. Armazenamento

Eventos devem ser persistidos em:

.ai/docs/runtime/events/

Cada demanda deve possuir seu próprio arquivo:

.ai/docs/runtime/events/REQ-001.md

Os eventos devem permanecer em ordem cronológica.

## 16. Relatório

Ao final da demanda, os eventos devem permitir gerar um relatório sem necessidade de recuperar o contexto original da sessão.

## 17. Proibição

Não registrar:

chain-of-thought;
raciocínio privado;
pensamentos internos;
contexto completo desnecessário;
informações que não contribuam para auditoria.

---

## Eventos de Governança

Alterações de estado de decisões devem gerar eventos.

Exemplo:

EVT-040
Tipo: DECISAO_SUPERSEDED
Referência: DEC-004
Substituída por: DEC-011

Não alterar o evento anterior.

Registrar novo evento.

### Governança de decisões

DECISAO_APROVADA
DECISAO_REJEITADA
DECISAO_SUPERSEDED
DECISAO_INVALIDADA
CONFLITO_IDENTIFICADO
CONFLITO_RESOLVIDO

---

## Eventos de Modelo

Quando o nível de modelo for alterado, registrar:

- nível anterior;
- novo nível;
- motivo;
- evidência;
- agente;
- ciclo;
- tentativa.

Exemplo:

EVT-050
Tipo: MODELO_ESCALADO
REQ: REQ-001
Agente: IMPLEMENTADOR
Ciclo: 2
Tentativa: 2

Nível anterior:
ECONOMICO

Novo nível:
INTERMEDIARIO

Motivo:
Duas tentativas consecutivas falharam no mesmo critério.

Evidência:
ERR-004

### Modelos

MODELO_SELECIONADO
MODELO_ALTERADO
MODELO_ESCALADO
MODELO_REBAIXADO

---


