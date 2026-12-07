---
id: pipeline-orquestrador
tipo: agente
status: ATIVO
versao: "1.0.0"
area: orquestracao
tags:
  - tipo/agente
  - escopo/framework
derivado_de: protocol/execucao-final.md
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Pipeline de Execução do Orquestrador

> **DOCUMENTO DERIVADO** (canonicidade: [[pua/protocol/canonicidade|Canonicidade]]).
> O pipeline canonico (fases 1..27) vive em
> [[pua/protocol/execucao-final|execucao-final]] e o comportamento do Orquestrador em
> [[pua/agents/orquestrador|orquestrador]].
> Este arquivo guarda apenas a **correspondencia etapa -> fase canonica**,
> que permite navegar do pipeline curto (28 etapas) para a norma (27 fases).
> Nenhuma linha aqui cria regra nova.

# Pipeline de Execucao do Orquestrador - Correspondencia com as fases canonicas

## 1. Objetivo

O Orquestrador executa o pipeline canonico de
[[pua/protocol/execucao-final|execucao-final]] (27 fases). Este documento mapeia as
etapas do pipeline curto (28 etapas, historico) para as fases canonicas,
permitindo navegar entre as duas_views sem duplicar regra.

## 2. Responsabilidade do Orquestrador

Ver [[pua/agents/matriz-responsabilidades|matriz-responsabilidades]] (canonico).

## 3. Correspondencia etapa -> fase canonica

| # | Etapa (pipeline curto) | Fase canonica | Documento canonico |
|---|---|---|---|
| 1 | Receber demanda | Fase 1 | `execucao-final.md` |
| 2 | Criar identificador | Fase 1 | `execucao-final.md` |
| 3 | Criar plano | Fase 1 | `execucao-final.md` |
| 4 | Entender o requisito | Fase 2 | `execucao-final.md` |
| 5 | Criterios de aceite | Fase 3 | `execucao-final.md` |
| 6 | Analisar o projeto | Fase 4 | `execucao-final.md` |
| 7 | Classificar a demanda | Fase 5 | `execucao-final.md` |
| 8 | Selecionar especialistas | Fase 6 | `regras-selecao-especialistas.md` |
| 9 | Definir dependencias | Fase 7 | `roteamento-especialistas.md` |
| 10 | Preparar contexto | Fase 8 | `controle-contexto.md` |
| 11 | Executar especialistas | Fase 9 | `skills.md` |
| 12 | Validar Handoffs | Fase 10 | `handoff.md` |
| 13 | Consolidar | Fase 11 | `execucao-final.md` |
| 14 | Detectar conflitos | Fase 12 | `decisoes.md` |
| 15 | Detectar lacunas | Fase 13 | `execucao-final.md` |
| 16 | Verificar prontidao | Fase 13 | `execucao-final.md` |
| 17 | Criar pacote de implementacao | Fase 14 | `pacote-implementacao.md` |
| 18 | Acionar Implementador | Fase 15 | `implementador.md` |
| 19 | Receber implementacao | Fase 15 | `implementador.md` |
| 20 | Verificar resultado do Implementador | Fase 16 | `execucao-final.md` |
| 21 | Acionar Validador | Fase 17 | `validador.md` |
| 22 | Receber validacao | Fase 17 | `validador.md` |
| 23 | Se aprovado | Fase 18 | `execucao-final.md` |
| 24 | Se reprovado | Fase 19 | `execucao-final.md` |
| 25 | Roteamento da correcao | Fase 20 | `regras-selecao-especialistas.md` |
| 26 | Correcao localizada | Fase 20 | `execucao-final.md` |
| 27 | Nova implementacao | Fase 20 | `implementador.md` |
| 28 | Nova validacao | Fase 17 | `validador.md` |

## 4. Regras transversais do pipeline

As regras de controle de ciclos, bloqueio, recuperacao, persistencia, contexto,
paralelismo, economia, profundidade, escopo, transparencia, rastreabilidade e
conclusao estao nos documentos canonicos:

| Regra | Documento canonico |
|---|---|
| Controle de ciclos, limite de ciclos | `ciclos.md` |
| Bloqueio | `protocolo.md` secao 8, `entrada.md` secao 15 |
| Recuperacao de falhas | `execucao-final.md` Fase 22, `orquestrador.md` secao 62 |
| Persistencia do estado | `execucao-final.md` secao 2, `eventos.md` |
| Recuperacao apos interrupcao | `execucao-final.md` secao 33 |
| Regra de contexto | `entrada.md` secao 8, `controle-contexto.md` |
| Regra de paralelismo | `roteamento-especialistas.md` |
| Regra de economia | `execucao-final.md` secao 39, `orquestrador.md` secao 35 |
| Regra de profundidade | `execucao-final.md` secao 9.2 |
| Regra de escopo | `execucao-final.md` secao 35 |
| Regra de transparencia | `protocolo.md` secao 9, `skills.md` secao 29 |
| Regra de rastreabilidade | `workflow.md` secao 43-44, `protocolo.md` |
| Regra de conclusao | `protocolo.md` secao 7.1, `execucao-final.md` Fase 31 |

## 5. Maquina de estados resumida


# 46. Máquina de estados resumida

```text
                    ┌─────────────┐
                    │  RECEBIDA   │
                    └──────┬──────┘
                           ↓
                    ┌─────────────┐
                    │  ANALISANDO  │
                    └──────┬──────┘
                           ↓
                    ┌─────────────┐
                    │  PLANEJADA  │
                    └──────┬──────┘
                           ↓
              ┌─────────────────────────┐
              │ ESPECIALISTAS_EXECUÇÃO  │
              └────────────┬────────────┘
                           ↓
                    ┌─────────────┐
                    │ CONSOLIDANDO│
                    └──────┬──────┘
                           ↓
                 ┌────────────────────┐
                 │ PRONTA_IMPLEMENTAÇÃO│
                 └──────────┬─────────┘
                            ↓
                    ┌─────────────┐
                    │ IMPLEMENTANDO│
                    └──────┬──────┘
                           ↓
                    ┌─────────────┐
                    │  VALIDANDO  │
                    └──────┬──────┘
                           ↓
                    ┌─────────────┐
                    │             │
                 APROVADO      REPROVADO
                    │             │
                    ↓             ↓
                CONCLUÍDA    CORREÇÃO
                                  │
                                  ↓
                            IMPLEMENTANDO
                                  │
                                  ↓
                              VALIDANDO
```

---


## 6. Resultado esperado


# 49. Resultado esperado

Ao final do pipeline, deve existir uma cadeia completa:

```text
REQ-001
   │
   ├── CA-001
   ├── CA-002
   ├── CA-003
   │
   ├── DDD-001
   ├── CQRS-001
   ├── API-001
   │
   ├── Contratos
   ├── Regras
   │
   ├── Implementação
   │
   ├── Testes
   │
   ├── Build
   │
   └── VAL-001
          │
          └── APROVADO
```

---


---

## Navegacao

- [[pua/protocol/execucao-final|Protocolo Final de Execucao de Demandas]] (canonico)
- [[pua/agents/orquestrador|Orquestrador]] (canonico)
- [[pua/protocol/canonicidade|Canonicidade do framework]]




