---
id: comunicacao-agentes
tipo: protocolo
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/protocolo
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]


# Contrato de Comunicação entre Agentes

# Objetivo

Definir o protocolo padrão utilizado na comunicação entre:

- Orquestrador;
- Especialistas;
- Implementador;
- Validador.

O protocolo deve ser independente de:

- modelo de IA;
- fornecedor;
- IDE;
- CLI;
- TUI;
- framework;
- plataforma;
- mecanismo de execução.

A comunicação deve utilizar somente informações estruturadas em texto/Markdown.

---

# Princípio fundamental

Um agente não deve depender da memória da conversa anterior.

Toda comunicação relevante deve produzir:

1. resultado;
2. status;
3. decisões;
4. artefatos;
5. Handoff;
6. próxima ação.

---

# Ciclo de comunicação

O fluxo padrão é:

ENTRADA
  ↓
ANÁLISE
  ↓
DECISÃO
  ↓
ARTEFATO
  ↓
HANDOFF
  ↓
PRÓXIMO AGENTE

---

# Identificação da mensagem

Toda comunicação deve possuir:

- ID da demanda;
- ID da mensagem;
- agente origem;
- agente destino;
- tipo;
- status;
- timestamp;
- próxima ação.

Exemplo:

REQ-042
MSG-017
ORQUESTRADOR → DDD
TIPO: ANALISE
STATUS: ENVIADO

---

# Tipos de comunicação

## REQUEST

Solicitação de trabalho.

Exemplo:

Orquestrador → DDD

"Analise as regras de negócio relacionadas ao novo caso de uso."

---

## RESPONSE

Resposta de uma solicitação.

Exemplo:

DDD → Orquestrador

"Análise concluída."

---

## HANDOFF

Transferência formal de responsabilidade.

---

## DECISION

Registro de uma decisão.

---

## CONTRACT

Registro de um contrato.

---

## BLOCK

Indicação de bloqueio.

---

## CONFLICT

Indicação de conflito.

---

## VALIDATION

Resultado de validação.

---

## CORRECTION

Solicitação de correção.

---

# Status

Toda comunicação deve possuir um status.

Estados permitidos:

- ENVIADO
- RECEBIDO
- EM_ANALISE
- CONCLUIDO
- BLOQUEADO
- CONFLITO
- REPROVADO
- APROVADO
- CANCELADO

---

# Regras de status

## ENVIADO

Mensagem criada pelo agente de origem.

---

## RECEBIDO

Agente destino reconheceu a solicitação.

---

## EM_ANALISE

Agente iniciou o processamento.

---

## CONCLUIDO

Agente produziu o resultado esperado.

---

## BLOQUEADO

Agente não consegue continuar sem informação ou decisão adicional.

---

## CONFLITO

Foi encontrada incompatibilidade entre decisões ou contratos.

---

## REPROVADO

Resultado não atende ao contrato ou critério esperado.

---

## APROVADO

Resultado foi validado.

Somente o Validador pode produzir APROVADO para a implementação final.

---

# Responsabilidade

Cada mensagem deve possuir um único responsável pela próxima ação.

Exemplo:

```text
DDD
 ↓
Orquestrador
 ↓
Implementador
 ↓
Validador
```

Nunca deixar uma mensagem sem responsável definido.

---

# Idempotência

Uma mesma solicitação não deve ser executada novamente sem necessidade.

Antes de processar uma solicitação:

1. verificar ID;
2. verificar se já foi concluída;
3. verificar se existe resultado;
4. reutilizar resultado quando válido;
5. executar novamente somente se necessário.

---

# Retry

Retry é permitido somente quando:

* falha operacional;
* interrupção;
* erro temporário;
* resultado não persistido.

Não utilizar retry para mascarar:

* decisão incorreta;
* requisito ambíguo;
* conflito;
* bloqueio;
* erro de arquitetura.

Nesses casos deve ocorrer roteamento.

---

# Falha de agente

Se um agente falhar:

1. persistir o estado conhecido;
2. registrar a falha;
3. identificar o último artefato válido;
4. verificar se o resultado pode ser recuperado;
5. repetir somente a etapa necessária.

Nunca reiniciar automaticamente toda a demanda.

---

# Bloqueio

Quando um agente não puder continuar:

```text
STATUS: BLOQUEADO
```

Deve informar:

* motivo;
* informação necessária;
* responsável pela resolução;
* impacto;
* próxima ação.

Exemplo:

```text
BLOCK-004

Motivo:
Regra de negócio não definida.

Necessário:
Definir comportamento quando o estoque estiver zerado.

Responsável:
DDD

Impacto:
Implementação bloqueada.

Próxima ação:
Solicitar definição da regra.
```

---

# Conflito

Quando existir conflito:

```text
STATUS: CONFLITO
```

Deve informar:

* decisões conflitantes;
* agentes envolvidos;
* consequência;
* responsável pela resolução.

Não resolver conflito por inferência silenciosa.

---

# Escalonamento

Um agente deve escalar quando:

* a decisão ultrapassar sua responsabilidade;
* houver conflito;
* houver ambiguidade;
* houver alteração de contrato;
* houver impacto arquitetural;
* houver risco não previsto;
* houver bloqueio.

Fluxo:

AGENTE
↓
ORQUESTRADOR
↓
ESPECIALISTA RESPONSÁVEL
↓
DECISÃO
↓
RETORNO

---

# Mudança de responsabilidade

Um agente não pode assumir responsabilidade de outro apenas porque possui contexto suficiente.

Exemplo:

API encontrou uma regra de negócio.

Não deve decidir:

"Vou criar essa regra."

Deve:

API
↓
ORQUESTRADOR
↓
DDD
↓
DECISÃO
↓
API / IMPLEMENTADOR

---

# Comunicação mínima

Toda mensagem deve conter somente informações necessárias.

Evitar:

* histórico completo;
* explicações repetidas;
* código desnecessário;
* informações irrelevantes;
* decisões já registradas.

Preferir referências:

DDD-003
API-002
CONTRACT-004

---

# Referências

Artefatos devem ser referenciados por ID.

Exemplo:

```text
Decisões:
- DDD-003
- CQRS-002

Contratos:
- API-004

Handoffs:
- HOFF-019
```

---

# Resultado esperado

Toda comunicação deve terminar em uma destas condições:

CONCLUIDO
BLOQUEADO
CONFLITO
APROVADO
REPROVADO

Nunca terminar somente com texto livre sem estado.

---

# Encerramento

Uma etapa é considerada encerrada quando:

* resultado produzido;
* artefatos persistidos;
* Handoff produzido;
* próxima ação definida;
* estado atualizado.

---

# Regra final

A conversa entre agentes é transitória.

Os artefatos e Handoffs são permanentes.

O processo deve continuar funcionando mesmo que toda a conversa seja perdida.


---

# Regra de comunicação por tipo de agente

Adicione ao protocolo:

```markdown
## Matriz de Comunicação

| Origem | Destino | Permitido |
|---|---|---|
| Orquestrador | Especialista | REQUEST |
| Especialista | Orquestrador | RESPONSE / DECISION / CONTRACT / BLOCK / CONFLICT |
| Especialista | Especialista | Somente quando autorizado pelo Orquestrador |
| Orquestrador | Implementador | REQUEST / HANDOFF |
| Implementador | Orquestrador | RESPONSE / BLOCK / CONFLICT / HANDOFF |
| Orquestrador | Validador | REQUEST / HANDOFF |
| Validador | Orquestrador | VALIDATION / CORRECTION / BLOCK / CONFLICT |
| Validador | Implementador | Não diretamente |
```

Essa última regra é importante.

O fluxo oficial é:

```text
VALIDADOR
    ↓
ORQUESTRADOR
    ↓
ROTEAMENTO
    ↓
ESPECIALISTA
    ↓
ORQUESTRADOR
    ↓
IMPLEMENTADOR
```

O Validador **não deve comandar diretamente o Implementador**.

Isso mantém o Orquestrador como controlador do processo.

---

# Solicitação de Contexto

Um agente pode solicitar informações adicionais quando o contexto recebido for insuficiente.

Tipo:

CONTEXT_REQUEST

Formato:

- REQ:
- MSG:
- Origem:
- Destino:
- Tipo: CONTEXT_REQUEST
- Status:
- Agente:
- Informação necessária:
- Motivo:
- Arquivos ou artefatos:
- Impacto da ausência:
- Próxima ação:

---

## Resposta de Contexto

Tipo:

CONTEXT_RESPONSE

Formato:

- REQ:
- MSG:
- Origem:
- Destino:
- Tipo: CONTEXT_RESPONSE
- Status:
- Informação fornecida:
- Referências:
- Próxima ação:

---

## Regra

Solicitações de contexto devem ser específicas.

Evitar solicitações genéricas como:

"Preciso de mais contexto."

Preferir:

"Preciso analisar ProductRepository.cs para verificar como o projeto persiste alterações de preço."

O Orquestrador deve responder somente com as informações necessárias.

---

## Observabilidade da Comunicação

Mensagens relevantes devem possuir referência a eventos quando forem parte da execução rastreável.

Exemplo:

REQ: REQ-001
MSG: MSG-005
EVT: EVT-018

Isso permite relacionar:

Demanda
→ Mensagem
→ Agente
→ Resultado

A comunicação não deve armazenar chain-of-thought.

Devem ser registrados apenas:

- solicitação;
- resposta;
- decisão;
- contrato;
- bloqueio;
- conflito;
- validação;
- correção;
- referências;
- resultado.

Quando uma mensagem gerar uma mudança significativa no pipeline, o Orquestrador deve registrar um evento correspondente.

---

## Política de Modelo na Comunicação

Requests devem informar o nível lógico de modelo quando relevante.

Exemplo:

REQ: REQ-001
MSG: MSG-010
Agente: DDD
Modelo: ECONOMICO

Não informar obrigatoriamente o nome concreto do modelo na comunicação entre agentes.

O pipeline utiliza níveis lógicos:

ECONOMICO
INTERMEDIARIO
AVANCADO

O ambiente de execução realiza o mapeamento.

Quando houver escalonamento:

MSG: MSG-011
Modelo anterior: ECONOMICO
Novo nível: INTERMEDIARIO
Motivo: falha repetida com evidência.

A troca deve ser rastreável.

---

## Comunicação específica de Skills

### SKILL_REQUEST

Request enviada para execução de uma Skill.

Deve conter:

- REQ_ID;
- REQUEST_ID;
- SKILL;
- responsabilidade;
- objetivo;
- contexto;
- escopo;
- critérios;
- decisões relevantes;
- contratos relevantes;
- próxima ação esperada.

### SKILL_RESPONSE

Resposta produzida pela execução da Skill.

Deve conter:

- REQ_ID;
- REQUEST_ID;
- SKILL;
- status;
- resultado;
- decisões;
- contratos;
- regras;
- riscos;
- conflitos;
- bloqueios;
- Handoff;
- próxima ação.

### CONTEXT_REQUEST

Solicitação de contexto adicional feita pela Skill.

### CONTEXT_RESPONSE

Resposta do Orquestrador contendo somente o contexto necessário.

---

## Encerramento de comunicação

Após uma demanda ser APROVADA:

- Requests abertas devem ser encerradas;
- Responses pendentes devem ser tratadas;
- Handoffs devem estar concluídos;
- sessão deve ser encerrada;
- eventos finais devem ser registrados.

Nenhuma Skill deve continuar executando após a conclusão da demanda.

Exceções devem ser explicitamente registradas pelo Orquestrador.
