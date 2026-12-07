---
id: REQ-{{NUMERO}}
tipo: plano
status: PENDENTE
req: REQ-{{NUMERO}}
criado: "{{DATA}}"
atualizado: "{{DATA}}"
tags:
  - req/{{NUMERO}}
  - tipo/plano
  - status/pendente
---

# Plano da Demanda

> Este arquivo representa o estado persistente da demanda.
>
> Não registrar raciocínio interno dos agentes.
> Registrar somente decisões, fatos, evidências, resultados e pendências.

## Navegação

- [[docs/plans/INDEX|Índice de demandas]]
- [[docs/plans/REQ-{{NUMERO}}-relatorio|Relatório da demanda]]
- [[docs/handoffs/INDEX|Handoffs]]
- [[docs/artifacts/INDEX|Artefatos]]
- [[docs/artifacts/implementacao/REQ-{{NUMERO}}-IMP-001|Pacote de implementação]]
- [[docs/artifacts/contratos/REQ-{{NUMERO}}/contratos-api|Contrato da API]]
- [[docs/artifacts/validacao/REQ-{{NUMERO}}-validacao|Validação]]
- [[docs/artifacts/validacao/REQ-{{NUMERO}}-cobertura|Cobertura]]
- [[docs/artifacts/analises/REQ-{{NUMERO}}-matriz-cenarios|Matriz de cenários]]
- [[docs/artifacts/contexto/REQ-{{NUMERO}}-contextos|Contexto]]
- [[docs/artifacts/decisoes/REQ-{{NUMERO}}-decisoes|Decisões]]
- [[docs/artifacts/projeto/indice|Conhecimento do projeto]]
- [[docs/runtime/events/REQ-{{NUMERO}}|Eventos]]

---

# 1. Identificação

**ID:** REQ-{{NUMERO}}

**Título:** {{TITULO}}

**Status:** PENDENTE

**Criado em:** {{DATA}}

**Atualizado em:** {{DATA}}

---

# 2. Requisito Original

{{REQUISITO_EXATO_FORNECIDO_PELO_USUARIO}}

---

# 2.1 Referências Externas

> Todo artefato citado no requisito e que **não vive neste repositório** deve ser
> listado aqui com origem declarada. Ausência de artefato citado é detectada na
> Fase 1 (PROTOCOL-DECISION-048).

| Referência | Origem (caminho/repo) | Existe? | Impacto se ausente |
| --- | --- | --- | --- |
| {{ARTEFATO}} | {{CAMINHO_OU_REPO}} | SIM/NÃO | {{IMPACTO}} |

Se nenhuma: `REFERENCIAS_EXTERNAS: N/A`.

---

# 3. Objetivo

{{OBJETIVO_DA_DEMANDA}}

---

# 4. Escopo

## Dentro do escopo

* {{ITEM}}

## Fora do escopo

* {{ITEM}}

---

# 5. Critérios de Aceite

## CA-001

**Descrição:**

{{CRITERIO}}

**Origem:**

EXPLICITO | DERIVADO

**Status:**

PENDENTE

---

## CA-002

**Descrição:**

{{CRITERIO}}

**Origem:**

EXPLICITO | DERIVADO

**Status:**

PENDENTE

---

# 6. Especialistas Selecionados

| Especialista    | Necessário | Motivo     | Status   |
| --------------- | ---------- | ---------- | -------- |
| DDD             | SIM/NÃO    | {{MOTIVO}} | PENDENTE |
| CQRS            | SIM/NÃO    | {{MOTIVO}} | PENDENTE |
| API             | SIM/NÃO    | {{MOTIVO}} | PENDENTE |
|            | SIM/NÃO    | {{MOTIVO}} | PENDENTE |
|  | SIM/NÃO    | {{MOTIVO}} | PENDENTE |
| ARQUITETURA     | SIM/NÃO    | {{MOTIVO}} | PENDENTE |
| especialista-arquitetura-modular    | SIM/NÃO    | {{MOTIVO}} | PENDENTE |
| INFRAESTRUTURA  | SIM/NÃO    | {{MOTIVO}} | PENDENTE |
| TESTES          | SIM/NÃO    | {{MOTIVO}} | PENDENTE |

> Adicionar outros especialistas quando necessário.

---

# 7. Dependências entre Especialistas

```text
{{ESPECIALISTA}}
    ↓
{{ESPECIALISTA}}
    ↓
{{ESPECIALISTA}}
```

---

# 8. Decisões

## DDD-001

**Título:**

{{TITULO}}

**Decisão:**

{{DECISAO}}

**Motivo:**

{{MOTIVO}}

**Impacto:**

{{IMPACTO}}

**Status:**

APROVADA

---

# 9. Contratos

## CONTRACT-001

**Nome:**

{{NOME}}

**Entrada:**

{{ENTRADA}}

**Saída:**

{{SAIDA}}

**Comportamento:**

{{COMPORTAMENTO}}

**Erros:**

{{ERROS}}

**Restrições:**

{{RESTRICOES}}

**Consumidor:**

{{CONSUMIDOR}}

**Status:**

APROVADO

---

# 10. Regras de Negócio

## RULE-001

**Descrição:**

{{DESCRICAO}}

**Quando:**

{{CONDICAO}}

**Deve:**

{{COMPORTAMENTO}}

**Não deve:**

{{RESTRICAO}}

**Origem:**

REQUISITO | ESPECIALISTA | CODIGO_EXISTENTE

---

# 11. Restrições

* {{RESTRICAO}}

---

# 12. Assunções

> Somente utilizar quando realmente necessário.
> Assunções não devem ser tratadas como requisitos.

## ASSUMPTION-001

**Descrição:**

{{ASSUNCAO}}

**Impacto:**

{{IMPACTO}}

**Validada pelo usuário:**

SIM | NÃO | NÃO_NECESSÁRIO

---

# 13. Riscos

## RISK-001

**Descrição:**

{{RISCO}}

**Impacto:**

BAIXO | MÉDIO | ALTO | CRÍTICO

**Mitigação:**

{{MITIGACAO}}

**Status:**

ABERTO | MITIGADO

---

# 14. Dúvidas

## QUESTION-001

**Pergunta:**

{{PERGUNTA}}

**Impacto:**

BAIXO | MÉDIO | ALTO | CRÍTICO

**Status:**

ABERTA | RESPONDIDA

**Resposta:**

{{RESPOSTA}}

---

# 15. Conflitos

## CONFLICT-001

**Decisão A:**

{{DECISAO}}

**Decisão B:**

{{DECISAO}}

**Motivo do conflito:**

{{MOTIVO}}

**Resolução:**

{{RESOLUCAO}}

**Status:**

ABERTO | RESOLVIDO

---

# 16. Plano de Implementação

## Etapa 1

**Descrição:**

{{TAREFA}}

**Responsável:**

IMPLEMENTADOR

**Dependências:**

{{DEPENDENCIAS}}

**Status:**

PENDENTE

---

## Etapa 2

**Descrição:**

{{TAREFA}}

**Responsável:**

IMPLEMENTADOR

**Dependências:**

{{DEPENDENCIAS}}

**Status:**

PENDENTE

---

# 17. Arquivos Esperados

## Criar

* {{ARQUIVO}}

## Alterar

* {{ARQUIVO}}

## Remover

* {{ARQUIVO}}

---

# 18. Arquivos Alterados

> Preenchido pelo Implementador.

* {{ARQUIVO}}

---

# 19. Implementação

**Status:**

PENDENTE | EM_ANDAMENTO | CONCLUIDA

**Resumo:**

{{RESUMO}}

---

# 20. Testes

## Testes esperados

* {{TESTE}}

## Testes executados

| Teste     | Resultado     |
| --------- | ------------- |
| {{TESTE}} | PASSOU/FALHOU |

---

# 21. Build

**Comando:**

```text
{{COMANDO}}
```

**Resultado:**

PASSOU | FALHOU | NÃO_EXECUTADO

**Observações:**

{{OBSERVACOES}}

---

# 22. Validação

**Status:**

PENDENTE | EM_ANDAMENTO | APROVADO | REPROVADO

---

## Requisitos

{{RESULTADO}}

---

## Critérios de Aceite

| Critério | Resultado     | Evidência     |
| -------- | ------------- | ------------- |
| CA-001   | PASSOU/FALHOU | {{EVIDENCIA}} |
| CA-002   | PASSOU/FALHOU | {{EVIDENCIA}} |

---

## Decisões

| Decisão | Resultado          | Evidência     |
| ------- | ------------------ | ------------- |
| DDD-001 | RESPEITADA/VIOLADA | {{EVIDENCIA}} |

---

## Contratos

| Contrato     | Resultado          | Evidência     |
| ------------ | ------------------ | ------------- |
| CONTRACT-001 | RESPEITADO/VIOLADO | {{EVIDENCIA}} |

---

# 23. Problemas de Validação

## VAL-001

**Severidade:**

CRÍTICO | ALTO | MÉDIO | BAIXO

**Descrição:**

{{PROBLEMA}}

**Evidência:**

{{EVIDENCIA}}

**Requisito afetado:**

{{REQ}}

**Critério afetado:**

{{CA}}

**Decisão afetada:**

{{DECISAO}}

**Arquivo afetado:**

{{ARQUIVO}}

**Correção esperada:**

{{CORRECAO}}

**Responsável:**

{{AGENTE}}

**Status:**

ABERTO | CORRIGIDO | VALIDADO

---

# 24. Correções

## CORRECTION-001

**Problema relacionado:**

VAL-001

**Descrição:**

{{CORRECAO}}

**Responsável:**

IMPLEMENTADOR

**Status:**

PENDENTE | EM_IMPLEMENTACAO | APROVADA | REPROVADA

---

# 25. Ciclos de Implementação

## Ciclo 1

**Implementador:**

{{RESULTADO}}

**Validador:**

{{RESULTADO}}

**Resultado:**

APROVADO | REPROVADO

---

## Ciclo 2

**Implementador:**

{{RESULTADO}}

**Validador:**

{{RESULTADO}}

**Resultado:**

APROVADO | REPROVADO

---

# 26. Handoffs

| ID          | Origem        | Destino       | Tipo          | Status    |
| ----------- | ------------- | ------------- | ------------- | --------- |
| HANDOFF-001 | DDD           | ORQUESTRADOR  | DECISAO       | CONCLUIDO |
| HANDOFF-002 | CQRS          | ORQUESTRADOR  | DECISAO       | CONCLUIDO |
| HANDOFF-003 | ORQUESTRADOR  | IMPLEMENTADOR | CONTRATO      | CONCLUIDO |
| HANDOFF-004 | IMPLEMENTADOR | VALIDADOR     | IMPLEMENTACAO | CONCLUIDO |
| HANDOFF-005 | VALIDADOR     | ORQUESTRADOR  | VALIDACAO     | CONCLUIDO |

---

# 27. Rastreabilidade

```text
REQ-001
   │
   ├── CA-001
   │      │
   │      └── DDD-001
   │              │
   │              └── CONTRACT-001
   │                      │
   │                      └── IMPLEMENTACAO
   │                              │
   │                              └── VAL-001
   │
   └── CA-002
          │
          └── CQRS-001
                  │
                  └── IMPLEMENTACAO
```

---

# 28. Estado Atual

**Estado:**

PENDENTE

Estados permitidos:

* PENDENTE
* EM_ANALISE
* PLANEJADA
* AGUARDANDO_ESPECIALISTAS
* EM_ANALISE_ESPECIALIZADA
* AGUARDANDO_CONSOLIDACAO
* PRONTA_PARA_IMPLEMENTACAO
* EM_IMPLEMENTACAO
* AGUARDANDO_VALIDACAO
* EM_VALIDACAO
* APROVADA
* CONCLUIDA
* AGUARDANDO_CORRECAO
* BLOQUEADA
* CONFLITO
* FALHA
* AGUARDANDO_RECUPERACAO
* RECUPERANDO
* LOOP_DETECTADO
* ESCALADA
* CANCELADA

Lista canônica: `.ai/pua/protocol/estados.md`.

---

# 29. Próxima Ação

{{PROXIMA_ACAO}}

---

# 30. Última Atualização

**Agente:**

{{AGENTE}}

**Data:**

{{DATA}}

**Descrição:**

{{ALTERACAO_REALIZADA}}

---

# 31. Resultado Final

**Status:**

PENDENTE

**Resultado:**

{{RESULTADO}}

**Validação:**

APROVADO | REPROVADO

**Build:**

PASSOU | FALHOU

**Testes:**

PASSOU | FALHOU

**Data de conclusão:**

{{DATA}}

---

## Política de Modelos

### Complexidade

{{COMPLEXIDADE}}

### Risco

{{RISCO}}

### Nível inicial

{{NIVEL_MODELO_INICIAL}}

### Modelos por agente

{{MODELOS_POR_AGENTE}}

### Escalonamentos

{{ESCALONAMENTOS}}

### Retries

{{RETRIES_MODELO}}

### Motivos

{{MOTIVOS_MODELO}}

### Resultado

{{RESULTADO_MODELO}}

## Encerramento

### Validação final

Resultado:

APROVADO | REPROVADO | BLOQUEADO

Validador:

VALIDATOR_ID:

### Critérios finais

- CA-001:
- CA-002:
- CA-003:

### Testes finais

-

### Build final

-

### Decisões finais

-

### Contratos finais

-

### Handoff final

HANDOFF_ID:

### Eventos finais

-

### Conhecimento promovido

-

### Estado final

PENDENTE
EM_ANALISE
PLANEJADA
AGUARDANDO_ESPECIALISTAS
EM_ANALISE_ESPECIALIZADA
AGUARDANDO_CONSOLIDACAO
PRONTA_PARA_IMPLEMENTACAO
EM_IMPLEMENTACAO
AGUARDANDO_VALIDACAO
EM_VALIDACAO
APROVADA
CONCLUIDA
AGUARDANDO_CORRECAO
BLOQUEADA
CONFLITO
FALHA
AGUARDANDO_RECUPERACAO
RECUPERANDO
LOOP_DETECTADO
ESCALADA
CANCELADA








