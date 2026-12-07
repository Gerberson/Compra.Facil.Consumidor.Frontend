---
id: protocolo
tipo: protocolo
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/protocolo
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Protocolo Universal de Agentes

**Versão:** 1.0.0
**Data:** 2026-09-03
**Autoridade canônica:** este documento. Em divergência com qualquer outro
arquivo do framework, prevalece `.ai/pua/protocol/protocolo.md`.

## Changelog

### 1.0.1 — Documentos `.ai/pua/framework/` integrados como conceituais;
prefixos de evolução (SKILL-DECISION-/ORCH-DECISION-/PROTOCOL-DECISION-)
registrados em `decisoes.md`, `catalogo-agentes.md` e `workflow.md`; divergências
de estados, níveis de modelo e Skill Modularidade corrigidas em
`framework/README-framework.md`; referenciação a partir de `AGENTS.md` e `README.md` raiz.

### 1.0.0 (2026-09-03) — Produção-pronto

- Máquina de estados unificada em `.ai/pua/protocol/estados.md` (canônica).
- Estados terminais: `APROVADA` (Validador) → `CONCLUIDA` (Orquestrador).
- Hierarquia de fontes de verdade canônica (9 níveis, seção 2.4.1).
- Vocabulário canônico EN/PT (seção 2.4.2): estados (PT), tokens de saída (PT),
  tipos de mensagem (EN) — distinções deliberadas documentadas.
- Taxonomia de severidade: `CRÍTICO | ALTO | MÉDIO | BAIXO | INFORMATIVO`.
- `MAX_CICLOS = 3` para implementação↔validação; retry=3 por etapa.
- Permissão `HANDOFF_CHECK` adicionada (distinta de `VALIDATE`).
- Fast-path SIMPLES com gate de 8 critérios (seção 9.1 do `execucao-final.md`).
- Skills tree colapsada: canônica em `.ai/pua/skills/<skill>/SKILL.md`; duplicatas
  de papéis em `skills/` removidas; deltas migrados para `.ai/pua/agents/`.
- Skill `Modularidade` criada (`MOD-`).
- Catálogo de agentes limpo: placeholders `{{SKILL_10}}` removidos, refs
  corrigidas, blocos `# MODIFICAR NO PROJETO` aplicados e removidos.
- Runtime com schemas concretos: `runtime/queue/README-queue.md` e
  `runtime/events/README-events.md` agora especificam formato de arquivo, campos e
  enum de tipos.
- `indice.md` populado com bootstrap do próprio framework; procedimento de
  primeira descoberta documentado em `descoberta-projeto.md` seção 25.

---

## 1. Objetivo

Este documento define o protocolo universal utilizado pelos agentes especialistas
responsáveis por analisar, projetar, implementar, revisar e validar demandas de
desenvolvimento de software.

O protocolo é independente da ferramenta utilizada.

Ele deve funcionar em qualquer agente de código, incluindo, mas não limitado a:

- OpenCode
- Claude Code
- Codex
- Cursor
- GitHub Copilot
- Antigravity
- outros agentes compatíveis com instruções e execução de tarefas

A ferramenta é apenas o mecanismo de execução.

As regras, responsabilidades, contratos e artefatos definidos neste protocolo
pertencem ao projeto.

---

# 2. Princípios fundamentais

## 2.1 Especialização

Cada agente possui uma responsabilidade específica.

Um agente deve atuar somente dentro do escopo definido para sua especialidade.

Ele não deve assumir responsabilidades pertencentes a outro especialista.

---

## 2.2 Separação entre decisão e implementação

Os agentes especialistas são responsáveis por:

- analisar;
- identificar problemas;
- tomar decisões dentro de sua responsabilidade;
- produzir contratos;
- produzir planos;
- registrar restrições;
- registrar dependências;
- registrar conflitos;
- registrar dúvidas.

Os agentes especialistas NÃO devem modificar o código do projeto.

A implementação do código será realizada exclusivamente pelo agente responsável
pela implementação.

---

## 2.3 Contexto mínimo necessário

Um agente deve receber somente o contexto necessário para executar sua
responsabilidade.

Não deve receber arquivos, decisões, histórico ou informações que não sejam
relevantes para sua tarefa.

Objetivos:

- reduzir consumo de contexto;
- reduzir ambiguidades;
- reduzir decisões conflitantes;
- aumentar previsibilidade;
- facilitar auditoria;
- melhorar a qualidade das decisões.

---

## 2.4 Fonte de verdade

O requisito original é a fonte primária da demanda.

Nenhum agente pode alterar o requisito original.

Decisões técnicas não substituem o requisito.

Caso uma decisão técnica entre em conflito com um requisito explícito, o conflito
deve ser registrado e resolvido pelo responsável apropriado antes da implementação.

---

## 2.4.1 Hierarquia de fontes de verdade (canônica)

Todos os agentes devem aplicar esta ordem de prioridade ao tomar decisões ou
validar implementação:

1. Requisito original (imutável)
2. Critérios de Aceite (CA-XXX)
3. Decisões APROVADAS (DEC-XXX / DDD-001 / CQRS-001 / ...)
4. Contratos (CONTRACT-XXX)
5. Restrições explícitas
6. Regras de negócio (formalizadas em decisões de domínio)
7. Código existente (comportamento observado, não intenções)
8. Convenções do projeto
9. Inferências necessárias (último recurso, sempre registradas)

Uma fonte inferior nunca pode contradizer uma fonte superior.

Em caso de conflito entre fontes do mesmo nível, registrar CONFLITO e encaminhar
ao Orquestrador.

Esta lista é canônica. Outros documentos (`orquestrador.md`, `implementador.md`,
`validador.md`, `matriz-permissoes.md`, `execucao-final.md`, SKILLs) devem
referenciar esta lista e não redefini-la.

---

## 2.4.2 Vocabulário canônico

O PUA usa três classes de tokens, deliberadamente distintas:

### Estados da demanda (PT, feminino exceto `CONFLITO`)

Ver `.ai/pua/protocol/estados.md` seção 2.

Exemplos: `PENDENTE`, `EM_ANALISE`, `APROVADA`, `CONCLUIDA`, `BLOQUEADA`,
`CONFLITO`, `CANCELADA`, `LOOP_DETECTADO`.

### Tokens de saída das mensagens entre agentes (PT, masculino)

- `APROVADO` — emitido somente pelo Validador.
- `REPROVADO` — emitido somente pelo Validador.
- `IMPLEMENTADO` — emitido somente pelo Implementador.
- `BLOQUEIO` — emitido por qualquer agente.
- `CONFLITO` — emitido por qualquer agente.
- `DÚVIDA` — emitido por qualquer agente.

### Tipos de mensagem entre agentes (EN)

- `REQUEST`
- `RESPONSE`
- `HANDOFF`
- `DECISION`
- `CONTRACT`
- `BLOCK`
- `CONFLICT`
- `VALIDATION`
- `CORRECTION`

### Distinções deliberadas

- `BLOCK` (tipo de mensagem, EN) ≠ `BLOQUEADA` (estado da demanda, PT) ≠
  `BLOQUEADO` (estado de execução do agente, PT) ≠ `BLOQUEIO` (token de saída,
  PT).
- `CONFLICT` (tipo de mensagem, EN) ≠ `CONFLITO` (estado da demanda, PT) ≠
  `CONFLITO` (token de saída, PT — mesmo string para dois conceitos distintos).
- `APROVADO` (token de saída, masculino) ≠ `APROVADA` (estado da demanda,
  feminino).
- `CONCLUIDO` (estado de execução do agente/Handoff, masculino) ≠ `CONCLUIDA`
  (estado da demanda, feminino).

Qualquer agente que comparar strings de estado/token deve respeitar esta
distinção. Não há sinonímia automática entre as classes.

---

## 2.5 Não inventar informações

Um agente não deve inventar:

- requisitos;
- regras de negócio;
- comportamentos;
- contratos;
- dependências;
- estruturas existentes;
- decisões arquiteturais.

Quando uma informação necessária não estiver disponível, o agente deve registrar
uma dúvida ou bloqueio.

---

## 2.6 Decisões explícitas

Decisões relevantes devem ser registradas como artefatos identificáveis.

Uma decisão não deve existir somente no raciocínio interno do agente.

Ela deve ser registrada de forma que outro agente consiga utilizá-la sem precisar
conhecer o raciocínio original.

---

## 2.7 Imutabilidade das decisões

Depois de produzida, uma decisão não deve ser silenciosamente alterada por outro
agente.

Caso outro agente identifique um problema:

1. deve registrar o conflito;
2. deve informar o impacto;
3. deve encaminhar o conflito ao responsável pela decisão;
4. o agente responsável decide se a decisão deve ser revisada.

---

# 3. Arquitetura conceitual

O sistema utiliza um pipeline de agentes especialistas.

Fluxo conceitual:

REQUISITO
    ↓
ORQUESTRADOR
    ↓
PLANO
    ↓
ESPECIALISTAS
    ↓
DECISÕES E CONTRATOS
    ↓
IMPLEMENTADOR
    ↓
CÓDIGO
    ↓
VALIDADOR
    ↓
APROVAÇÃO OU CORREÇÃO

O fluxo não precisa ser linear.

O Orquestrador pode criar diferentes caminhos de execução dependendo da demanda.

---

# 4. Tipos de agentes

## 4.1 Orquestrador

Responsável por coordenar a execução.

Responsabilidades:

- interpretar a demanda;
- identificar responsabilidades envolvidas;
- selecionar especialistas;
- definir a ordem de execução;
- fornecer contexto;
- controlar estados;
- identificar bloqueios;
- encaminhar conflitos;
- solicitar correções;
- determinar quando a demanda pode ser validada;
- controlar o ciclo de revisão.

O Orquestrador não deve implementar código diretamente.

---

## 4.2 Especialista

Responsável por uma área específica.

Exemplos:

- DDD;
- CQRS;
- módulos;
- .NET;
- infraestrutura;
- Controller;
- testes;
- OOP;
- Swagger.

O especialista produz decisões, contratos e orientações para os próximos agentes.

Não modifica código.

---

## 4.3 Implementador

É o único agente autorizado a modificar o código do projeto.

Responsabilidades:

- interpretar as decisões aprovadas;
- implementar o código;
- criar ou alterar testes conforme o plano;
- executar validações técnicas;
- corrigir problemas encontrados durante a implementação.

O Implementador não deve alterar silenciosamente decisões arquiteturais.

Quando uma decisão estiver incompleta ou incorreta, deve sinalizar o problema.

---

## 4.4 Validador

Responsável por verificar se a implementação realmente atende:

- requisito;
- critérios de aceite;
- decisões;
- contratos;
- regras de negócio;
- arquitetura;
- testes;
- qualidade técnica.

O Validador deve procurar problemas.

Seu objetivo não é confirmar que o código está correto.

Seu objetivo é tentar encontrar evidências de que o código está incorreto,
incompleto ou inconsistente.

---

# 5. Comunicação entre agentes

Agentes não devem depender de conversas longas entre si.

A comunicação deve ocorrer através de artefatos estruturados.

Principais artefatos:

- contexto;
- plano;
- decisão;
- contrato;
- restrição;
- dependência;
- conflito;
- bloqueio;
- handoff;
- validação.

---

# 6. Regra de responsabilidade

Cada agente deve responder:

> "Qual é exatamente a minha responsabilidade nesta demanda?"

Se uma atividade estiver fora dessa responsabilidade, o agente não deve executá-la.

Deve sinalizar que a atividade pertence a outro especialista.

---

# 7. Regra de conclusão

Um agente somente pode declarar sua etapa como CONCLUIDA quando:

- recebeu todas as informações necessárias;
- analisou sua responsabilidade;
- registrou as decisões relevantes;
- registrou contratos relevantes;
- registrou restrições relevantes;
- registrou dependências;
- registrou dúvidas;
- registrou conflitos;
- não possui bloqueios críticos;
- produziu o artefato de saída;
- produziu o Handoff.

---

## 7.1 Definição de Pronto (DONE) da demanda

Uma demanda somente está `CONCLUIDA` quando **todas** as condições abaixo são
atendidas:

1. O Validador emitiu `APROVADO` (estado da demanda: `APROVADA`).
2. O relatório final foi emitido em `.ai/docs/plans/REQ-XXX-relatorio.md`
   (template `relatorio-demanda.md`).
3. Conhecimento reutilizável foi promovido a `.ai/docs/artifacts/projeto/indice.md`
   (registros `KNW-XXX`) — **obrigatório**, não opcional.
4. Events finalizados com `EVT-XXX DEMANDA_CONCLUIDA` em
   `.ai/docs/runtime/events/REQ-XXX.md`.
5. Plan marcado `CONCLUIDA` na seção "Estado Atual".
6. Requests pendentes na fila `.ai/docs/runtime/queue/REQ-XXX-queue.md` encerrados
   ou cancelados.
7. Verificação operacional executada: a aplicação inicia sem erro
   (`dotnet run` ou equivalente), conecta ao banco de dados (quando
   aplicável), e migrations estão aplicadas. Esta verificação é
   responsabilidade do Validador e deve constar no relatório de
   validação.

Sem todos os itens acima, a demanda **não** está pronta. O Orquestrador é
responsável por verificar cada item antes de transitar para `CONCLUIDA`.

---

# 8. Regra de bloqueio

Se uma informação ausente impedir uma decisão correta, o agente deve bloquear
a etapa.

Não deve continuar usando uma suposição como se fosse uma decisão.

---

# 9. Regra de transparência

Todo agente deve deixar explícito:

- o que analisou;
- o que decidiu;
- o que não conseguiu decidir;
- quais informações utilizou;
- quais dependências existem;
- quais problemas foram encontrados;
- qual é o próximo passo.

---

# 10. Objetivo final

O objetivo do protocolo não é aumentar a quantidade de agentes.

O objetivo é:

- reduzir erros;
- reduzir decisões implícitas;
- reduzir contexto desnecessário;
- aumentar rastreabilidade;
- aumentar previsibilidade;
- permitir validação;
- permitir correção;
- produzir código consistente com o requisito.

A qualidade da implementação é mais importante que a velocidade de execução.

---

# 11. Estados de Falha

- FALHA
- AGUARDANDO_RECUPERACAO
- RECUPERANDO
- BLOQUEADA
- ESCALADA
- LOOP_DETECTADO

---

## Fluxo

EXECUTANDO
↓
FALHA
↓
AGUARDANDO_RECUPERACAO
↓
RECUPERANDO
↓
EXECUTANDO

Ou:

RECUPERANDO
↓
BLOQUEADA

Ou:

RECUPERANDO
↓
ESCALADA

Ou:

RECUPERANDO
↓
LOOP_DETECTADO

---

## Regra

Falha de uma etapa não significa falha da demanda inteira.

O estado da demanda deve representar o estado global.

O estado da execução deve representar o estado específico daquela tentativa.

