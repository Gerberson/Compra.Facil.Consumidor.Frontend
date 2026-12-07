---
id: decisoes
tipo: protocolo
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/protocolo
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Protocolo de Decisões

## 1. Objetivo

Definir o ciclo de vida e a governança das decisões produzidas pelos agentes especialistas.

---

## 2. Identificação

Formato:

DEC-XXX

Exemplo:

DEC-001

---

## 2.1 Decisões de evolução do framework

Decisões que alteram o framework (Skills, Orquestrador, protocolos) usam
prefixos próprios, distintos de `DEC-XXX`:

- `SKILL-DECISION-XXX` — evolução de uma Skill.
- `ORCH-DECISION-XXX` — alteração no Orquestrador.
- `PROTOCOL-DECISION-XXX` — alteração em protocolo ou estados.

Estes prefixos não participam da cadeia de rastreabilidade de demanda
(`REQ → CA → DDD-001 → … → VAL-001`). São registrados em
`.ai/pua/framework/evolucao.md` e documentados nos arquivos alterados.

---

## 3. Estrutura

Uma decisão deve conter:

- ID;
- REQ;
- título;
- tipo;
- autor;
- especialista responsável;
- estado;
- contexto objetivo;
- decisão;
- justificativa objetiva;
- evidências;
- impacto;
- dependências;
- decisões relacionadas;
- contratos relacionados;
- substitui;
- substituída por;
- data;
- próxima ação.

---

## 4. Tipos

Tipos possíveis:

- NEGOCIO
- DOMINIO
- APLICACAO
- CQRS
- API
- ARQUITETURA_MODULAR
- 
- INFRAESTRUTURA
- 
- 
- TESTES
- IMPLEMENTACAO

---

## 5. Estados

PROPOSTA
EM_ANALISE
APROVADA
REJEITADA
SUPERSEDED
INVALIDADA
BLOQUEADA
CANCELADA

---

## 6. Regra de imutabilidade

Decisões aprovadas não devem ser alteradas diretamente.

Alterações devem gerar novas decisões.

---

## 7. Conflito

Quando duas decisões forem incompatíveis:

CONFLITO_IDENTIFICADO

Nenhuma deve ser silenciosamente descartada.

---

## 8. Resolução

Um conflito deve possuir:

- ID;
- decisões conflitantes;
- origem;
- descrição;
- impacto;
- responsável pela resolução;
- evidências;
- resolução;
- decisão resultante;
- estado.

---

## 9. Precedência

A precedência deve considerar:

1. requisito;
2. critério de aceite;
3. regra de negócio;
4. decisão aprovada vigente;
5. contrato aprovado;
6. especialidade responsável;
7. convenções;
8. detalhes de implementação.

---

## 10. Supersessão

Quando uma decisão substituir outra:

A anterior recebe:

SUPERSEDED

A nova recebe:

APROVADA

Ambas devem manter referência entre si.

---

## 11. Implementação

Somente decisões APROVADAS e vigentes podem ser utilizadas como orientação obrigatória pelo Implementador.

---

## 12. Auditoria

Toda decisão deve ser rastreável até:

REQ
→ especialista
→ evidência
→ decisão
→ implementação
→ validação.


