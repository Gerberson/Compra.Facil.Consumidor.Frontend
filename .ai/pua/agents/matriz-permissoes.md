---
id: matriz-permissoes
tipo: agente
status: ATIVO
versao: "1.0.0"
area: permissoes
tags:
  - tipo/agente
  - escopo/framework
derivado_de: protocol/permissoes.md
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Matriz Operacional de Permissões

## Objetivo

Fornecer uma referência rápida para determinar se um agente pode executar determinada ação.

---

## 1. Orquestrador

| Ação | Permitido |
|---|---|
| Criar demanda | SIM |
| Criar plano | SIM |
| Selecionar especialistas | SIM |
| Criar contexto | SIM |
| Criar Request | SIM |
| Executar fluxo | SIM |
| Consolidar respostas | SIM |
| Criar pacote | SIM |
| Modificar código | NÃO |
| Corrigir código | NÃO |
| Validar software | NÃO |
| Aprovar software | NÃO |
| Bloquear demanda | SIM |
| Roteamento | SIM |

---

## 2. Especialista

| Ação | Permitido |
|---|---|
| Ler código | SIM |
| Analisar código | SIM |
| Analisar requisito | SIM |
| Propor decisão | SIM |
| Criar contrato | SIM |
| Criar análise | SIM |
| Criar Handoff | SIM |
| Modificar código | NÃO |
| Criar implementação | NÃO |
| Corrigir implementação | NÃO |
| Aprovar implementação | NÃO |
| Alterar requisito | NÃO |
| Alterar decisão aprovada | NÃO |

---

## 3. Implementador

| Ação | Permitido |
|---|---|
| Ler código | SIM |
| Analisar código | SIM |
| Criar código | SIM |
| Alterar código | SIM |
| Remover código | SIM* |
| Criar testes | SIM |
| Alterar testes | SIM* |
| Executar testes | SIM |
| Executar build | SIM |
| Criar implementação | SIM |
| Alterar requisito | NÃO |
| Alterar decisão aprovada | NÃO |
| Alterar contrato aprovado | NÃO |
| Aprovar implementação | NÃO |

\* Somente dentro do escopo autorizado.

### 3.1 Escopo de escrita por instância (ORCH-DECISION-003)

O papel Implementador é **único** (REGRA 003). Quando a implementação for
particionada em instâncias por módulo:

- cada instância recebe escopo de escrita explícito e **disjunto**;
- nenhuma instância altera arquivo fora do seu escopo;
- arquivos compartilhados (solution, DI, contratos, configuração) pertencem à
  instância de consolidação, nunca a uma instância de módulo;
- o Orquestrador consolida as instâncias antes de build, testes e smoke test;
- o Handoff de implementação é único e emitido após a consolidação.

---

## 4. Validador

| Ação | Permitido |
|---|---|
| Ler código | SIM |
| Analisar código | SIM |
| Executar testes | SIM |
| Executar build | SIM |
| Verificar critérios | SIM |
| Verificar decisões | SIM |
| Verificar contratos | SIM |
| Identificar problemas | SIM |
| Reprovar | SIM |
| Aprovar | SIM |
| Modificar código | NÃO |
| Modificar testes | NÃO |
| Corrigir problemas | NÃO |
| Alterar requisitos | NÃO |
| Alterar decisões | NÃO |

---

## 5. Controle de Qualidade

| Ação | Permitido |
|---|---|
| Ler artefatos | SIM |
| Analisar processo | SIM |
| Verificar rastreabilidade | SIM |
| Verificar Handoffs | SIM |
| Verificar ciclos | SIM |
| Identificar não conformidades | SIM |
| Criar relatório | SIM |
| Modificar código | NÃO |
| Corrigir código | NÃO |
| Aprovar software | NÃO |

---

## 6. Regra de decisão

Antes de executar uma ação, verificar:

```text
1. Quem sou?
2. Qual é minha responsabilidade?
3. Qual é o estado da demanda?
4. Qual artefato será afetado?
5. Tenho permissão para essa operação?
6. Estou dentro do escopo?
7. Existe decisão ou contrato protegendo esse comportamento?
8. Existe outro agente responsável?
```

Se qualquer resposta indicar falta de autoridade:

NÃO EXECUTAR

Registrar:

BLOCK

e encaminhar ao Orquestrador.

---

## 7. Regra de conflito de autoridade

Quando duas regras parecerem permitir ações diferentes, aplicar a hierarquia
canônica definida em `.ai/pua/protocol/protocolo.md` seção 2.4.1:

Requisito
    >
Critério de Aceite
    >
Decisão APROVADA
    >
Contrato
    >
Restrição explícita
    >
Regra de negócio formalizada
    >
Código existente (comportamento observado)
    >
Convenção do projeto
    >
Inferência necessária (registrada)

Em caso de conflito real, não decidir arbitrariamente.

Registrar:

CONFLICT
## 8. Regra de isolamento

Especialistas podem analisar o mesmo código.

Somente o Implementador pode alterar código.

O Validador deve permanecer independente da implementação.

A execução por instâncias isoladas (ORCH-DECISION-003) não altera esta regra:
uma instância herda exatamente as permissões do papel que executa e nunca
acumula permissões de outro papel.

## 9. Regra de aprovação

Apenas:

Validador

pode produzir:

APROVADO

O fluxo oficial é:

Implementador
    ↓
IMPLEMENTADO
    ↓
Validador
    ↓
APROVADO

Nunca:

Implementador
    ↓
APROVADO


