---
id: entrada
tipo: protocolo
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/protocolo
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Protocolo de Entrada dos Agentes

## 1. Objetivo

Define como um agente deve receber uma tarefa.

Todo agente deve receber um contexto controlado e específico para sua
responsabilidade.

---

# 2. Estrutura de entrada

A entrada conceitual de um agente possui:

1. Identificação
2. Demanda
3. Objetivo
4. Responsabilidade
5. Requisito
6. Contexto
7. Entradas
8. Decisões anteriores
9. Restrições
10. Dependências
11. Tarefa
12. Saída esperada

---

# 3. Identificação

Deve identificar:

- ID da demanda;
- etapa atual;
- agente responsável;
- versão da execução, quando aplicável.

Exemplo:

Demanda: S04
Etapa: DDD
Agente: ddd
Execução: 1

---

# 4. Demanda

Representa a demanda original que está sendo processada.

A demanda deve ser preservada sem alterações.

---

# 5. Objetivo

Descreve o resultado esperado daquela etapa específica.

O objetivo da etapa não deve ser confundido com o objetivo completo da demanda.

Exemplo:

Demanda:

"Criar cadastro de produto."

Objetivo do especialista DDD:

"Definir o modelo de domínio necessário para o cadastro de produto."

---

# 6. Responsabilidade

Define explicitamente o que o agente deve analisar.

Exemplo:

"Analisar exclusivamente os aspectos relacionados ao Domain-Driven Design."

---

# 7. Requisito

O agente deve receber o requisito original ou somente o trecho relevante,
desde que o contexto fornecido preserve todas as informações necessárias para
sua responsabilidade.

O requisito original nunca deve ser alterado.

---

# 8. Contexto

O contexto deve conter somente informações necessárias para a execução.

Exemplos:

- estrutura do projeto;
- código existente relevante;
- decisões anteriores;
- contratos existentes;
- regras existentes;
- arquitetura existente.

Evitar incluir informações irrelevantes.

## 8.1 Contexto por notas filtradas (ORCH-DECISION-007)

O bloco `CONTEXTO` pode ser uma **lista de caminhos de notas** selecionadas por
frontmatter (`req/`, `tipo/`, `prefixo/`), em vez de conteúdo colado no Request.

Regras:

1. A lista contém apenas caminhos de notas existentes no vault, com o filtro
   aplicado (`req/001`, `tipo/handoff`, `prefixo/DDD`).
2. A instância lê integralmente cada nota listada antes de decidir.
3. O contexto mínimo continua obrigatório: listar somente o necessário para a
   responsabilidade, nunca o vault inteiro.
4. Nota listada e inexistente ⇒ `CONTEXT_REQUEST` (nunca suposição).
5. A lista de notas usadas é rastreável e registrada no Request.

O conteúdo da nota não é reproduzido no Request; a nota é a fonte.

---

# 9. Entradas

Devem ser identificados explicitamente os artefatos disponíveis.

Exemplo:

- requisito.md
- modules.md
- contexto do domínio
- decisões anteriores

---

# 10. Decisões anteriores

Devem ser fornecidas somente as decisões necessárias para a responsabilidade
atual.

O agente não precisa receber todas as decisões existentes da demanda.

---

# 11. Restrições

As restrições devem informar o que o agente deve obrigatoriamente respeitar.

Exemplos:

- não modificar código;
- não alterar decisões anteriores;
- não criar regras de negócio não especificadas;
- utilizar arquitetura existente;
- manter compatibilidade com .NET 10.

---

# 12. Dependências

Informam artefatos ou decisões que precisam existir antes da execução.

Exemplo:

A análise CQRS depende da decisão de domínio.

---

# 13. Tarefa

Define exatamente o trabalho que o agente deve executar.

Deve ser objetiva e verificável.

Exemplo:

"Identificar entidades, agregados, Value Objects e invariantes necessários
para a implementação da demanda."

---

# 14. Saída esperada

Define quais artefatos o agente deve produzir.

Exemplo:

- decisions/domain.md
- handoffs/ddd-to-cqrs.md

---

# 15. Contexto insuficiente

Se o contexto for insuficiente, o agente não deve inventar informação.

Deve produzir:

DÚVIDA ou BLOQUEIO

conforme a gravidade.

## 15.1 Intake obrigatório de demanda (ORCH-DECISION-001)

Ao receber uma nova demanda, o Orquestrador deve coletar um bloco padronizado
de informações antes de planejar: stack, escopo (backend/frontend), banco,
autenticação, idioma, entidades e CRUDs próprios, **comportamento de exclusão
com vínculos**, upload/download de arquivos e integrações externas.

Pergunta não respondida com impacto relevante ⇒ `QUESTION-XXX` aberto ou
`BLOQUEADA`. Nunca assumir comportamento silenciosamente.

---

# 16. Contexto excessivo

Se receber informações que não são necessárias, o agente deve ignorá-las.

O agente não deve expandir sua responsabilidade apenas porque recebeu mais
informações.

---

# 17. Regra principal

O agente deve processar:

CONTEXTO NECESSÁRIO
+
RESPONSABILIDADE
+
TAREFA

e produzir:

DECISÕES
+
CONTRATOS
+
RESTRIÇÕES
+
PENDÊNCIAS
+
HANDOFF