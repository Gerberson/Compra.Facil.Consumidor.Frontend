---
id: workflow
tipo: protocolo
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/protocolo
  - escopo/framework
derivado_de: protocol/execucao-final.md
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Workflow Universal de Desenvolvimento Multiagente

> **DOCUMENTO DERIVADO** (canonicidade: [[pua/protocol/canonicidade|Canonicidade]]).
> O fluxo canonico vive em [[pua/protocol/execucao-final|execucao-final]] (27 fases),
> a lista de estados em [[pua/protocol/estados|estados]] e as regras universais em
> [[pua/protocol/regras|regras]].
> Este arquivo guarda apenas o **narrario por estado** (o que acontece ao entrar
> e ao sair de cada estado) e os **fluxos de desvio**.
> Nenhuma linha aqui cria regra nova.

# Workflow Universal de Desenvolvimento Multiagente - Narrativo por estado

## 1. Objetivo

Descrever o que acontece em cada estado da demanda: entrada, saida e regra
aplicada. Para a norma do fluxo, ver [[pua/protocol/execucao-final|execucao-final]].
Para a lista canonica de estados e transicoes, ver [[pua/protocol/estados|estados]].

## 2. Princípio fundamental

Uma demanda nao deve ser enviada diretamente para um agente programador.
O fluxo padrao e:

```text
REQUISITO
   ↓
ORQUESTRAÇÃO
   ↓
ANÁLISE ESPECIALIZADA
   ↓
CONSOLIDAÇÃO
   ↓
IMPLEMENTAÇÃO
   ↓
VALIDAÇÃO
   ↓
APROVAÇÃO OU CORREÇÃO
```

## 3. Navegação por estado

| Estado | Entrada | Saida | Regra | Canonico |
|---|---|---|---|---|
| `PENDENTE` | Requisito original | Demanda registrada | Requisito imutavel | `estados.md` |
| `EM_ANALISE` | Requisito | Plano com objetivo, escopo, CAs, especialistas | Nao implementar codigo | `execucao-final.md` Fase 2 |
| `PLANEJADA` | Plano | Plano com ordem e dependencias | Informacao critica ausente => `BLOQUEADA` | `execucao-final.md` Fase 6 |
| `AGUARDANDO_ESPECIALISTAS` | Plano | Handoffs preparados | Contexto minimo por especialista | `execucao-final.md` Fase 8 |
| `EM_ANALISE_ESPECIALIZADA` | Requests | Handoffs | Especialistas nao implementam | `skills.md` |
| `AGUARDANDO_CONSOLIDACAO` | Handoffs | Decisoes consolidadas | Conflito nunca arbitrado | `execucao-final.md` Fase 11-12 |
| `PRONTA_PARA_IMPLEMENTACAO` | Consolidacao | Pacote PRONTO | 10 gates de prontidao | `execucao-final.md` Fase 13 |
| `EM_IMPLEMENTACAO` | Pacote | Codigo + testes + build + smoke | Somente Implementador altera codigo | `implementador.md` |
| `AGUARDANDO_VALIDACAO` | Handoff de implementacao | Pacote para o Validador | `HANDOFF_CHECK` aprovado | `execucao-final.md` Fase 16 |
| `EM_VALIDACAO` | Pacote de validacao | APROVADO ou REPROVADO | Validacao adversarial | `validador.md` |
| `APROVADA` | Token APROVADO | Relatorio persistido | Exige relatorio com MODELO_NIVEL/TENTATIVA/STATUS | `estados.md` secao 2 |
| `CONCLUIDA` | Demanda APROVADA | Relatorio final + KNW + eventos | 7 itens da definicao de Pronto | `protocolo.md` secao 7.1 |

## 4. Fluxos de desvio

```text
EM_VALIDACAO
   ↓
AGUARDANDO_CORRECAO
   ↓
ORQUESTRADOR
   ↓
ESPECIALISTA OU IMPLEMENTADOR
   ↓
EM_IMPLEMENTACAO
   ↓
AGUARDANDO_VALIDACAO
   ↓
EM_VALIDACAO
```

| Desvio | Quando | Saida | Canonico |
|---|---|---|---|
| Conflito | Decisoes incompativeis | Decisao resolvida, plano atualizado | `decisoes.md` |
| Bloqueio | Informacao critica ausente | Informacao recebida, continuacao | `protocolo.md` secao 8 |
| Falha | Etapa falhou nao transitoriamente | Recuperacao localizada | `execucao-final.md` Fase 22 |
| Loop | Mesmo problema sem progresso apos 3 ciclos | `LOOP_DETECTADO` | `ciclos.md` |

## 5. Princípios aplicados ao longo do fluxo

| Princípio | Onde está a regra |
|---|---|
| Regra de contexto | `entrada.md` secao 8, `controle-contexto.md` |
| Regra de consolidacao | `execucao-final.md` Fase 11 |
| Regra de rastreabilidade | `protocolo.md` secao 2.6, `regras.md` REGRA-018 |
| Cadeia de rastreabilidade | `protocolo.md` (REQ -> CA -> decisao -> contrato -> implementacao -> validacao) |
| Regra contra decisao implicita | `regras.md` REGRA-007 |
| Regra contra implementacao prematura | `regras.md` REGRA-011, `orquestrador.md` secao 5 |
| Regra de proporcionalidade | `execucao-final.md` secao 9.1-9.2 |
| Regra de complexidade | `execucao-final.md` Fase 5 |
| Regra de custo | `execucao-final.md` secao 39 |
| Regra de modelo | `modelos.md` |
| Regra de ferramenta | `protocolo.md` secao 1 |

## 6. Navegação

- [[pua/protocol/execucao-final|Protocolo Final de Execucao de Demandas]] (canonico)
- [[pua/protocol/estados|Estados]] (canonico)
- [[pua/protocol/regras|Regras Universais dos Agentes]] (canonico)
- [[pua/protocol/canonicidade|Canonicidade do framework]]




