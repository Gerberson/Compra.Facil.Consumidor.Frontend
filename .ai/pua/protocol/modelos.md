---
id: modelos
tipo: protocolo
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/protocolo
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Protocolo de Modelos

## 1. Objetivo

Definir a forma independente de provedor para selecionar modelos durante a execução do pipeline.

---

## 2. Níveis

O pipeline utiliza três níveis:

ECONOMICO
INTERMEDIARIO
AVANCADO

---

## 3. ECONOMICO

Indicado para tarefas:

- simples;
- localizadas;
- determinísticas;
- baixo risco;
- baixo contexto;
- baixa dependência.

---

## 4. INTERMEDIARIO

Indicado para:

- demandas médias;
- múltiplas dependências;
- análise estrutural;
- implementação moderada;
- validação de maior complexidade.

---

## 5. AVANCADO

Indicado para:

- demandas complexas;
- alto risco;
- arquitetura;
- conflitos difíceis;
- falhas persistentes;
- implementação complexa;
- diagnóstico difícil.

---

## 6. Seleção

A seleção deve considerar:

- complexidade;
- risco;
- escopo;
- dependências;
- contexto;
- histórico de falhas;
- ciclos;
- tentativas.

---

## 7. Escalonamento

Escalonamento deve ocorrer somente quando houver evidência.

Ordem:

CONTEXTO
→ INSTRUÇÃO
→ RESPONSABILIDADE
→ RETRY
→ TROCA DE MODELO
→ UPGRADE
→ BLOQUEIO

---

## 8. Downgrade

Uma nova execução pode utilizar nível inferior quando a complexidade permitir.

Não manter nível alto sem necessidade.

---

## 9. Independência

O pipeline não conhece nomes específicos de modelos.

O ambiente de execução realiza o mapeamento dos níveis.

---

## 10. Registro

Toda seleção ou alteração de nível deve ser rastreável.

Campos mínimos:

- REQ;
- agente;
- nível;
- ciclo;
- tentativa;
- motivo;
- resultado.

---

## 11. Proibição

Não utilizar custo como justificativa para:

- ignorar requisito;
- remover testes;
- reduzir validação;
- aceitar implementação incorreta;
- ignorar conflitos;
- ignorar falhas.