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

# Plano da Demanda — Fast-path SIMPLES

> Template para demandas classificadas como **SIMPLES** que passam no gate
> de 8+1 criterios (`protocol/execucao-final.md` secao 9.1).
>
> Se **qualquer** criterio do gate falhar, use `pua/templates/plano-demanda.md` (completo).
>
> Regra: nao registrar raciocinio interno dos agentes. Registrar somente
> decisoes, fatos, evidencias, resultados e pendencias.

## Navegacao

- [[docs/plans/INDEX|Indice de demandas]]
- [[pua/protocol/canonicidade|Canonicidade do framework]]
- [[docs/runtime/events/REQ-{{NUMERO}}|Eventos]]

---

# 1. Identificacao

**ID:** REQ-{{NUMERO}}

**Titulo:** {{TITULO}}

**Status:** PENDENTE

**Classificacao:** SIMPLES

**Gate do fast-path:** 8+1 criterios aplicaveis — listar em `Gate` abaixo.

**Criado em:** {{DATA}}

---

# 2. Requisito Original

{{REQUISITO_EXATO_FORNECIDO_PELO_USUARIO}}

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

# 5. Criterios de Aceite

## CA-001

**Descricao:**

{{CRITERIO}}

**Origem:**

EXPLICITO | DERIVADO

**Status:**

PENDENTE

---

## CA-002

**Descricao:**

{{CRITERIO}}

**Origem:**

EXPLICITO | DERIVADO

**Status:**

PENDENTE

---

# 6. Arquivos Afetados

## Alterar

* {{ARQUIVO}}

## Criar

* {{ARQUIVO}}

---

# 7. Decisoes

## DEC-001

**Titulo:** {{TITULO}}

**Decisao:** {{DECISAO}}

**Motivo:** {{MOTIVO}}

**Impacto:** {{IMPACTO}}

**Status:** APROVADA

---

# 8. Plano de Implementacao

| # | Etapa | Responsavel | Dependencias | Status |
|---|-------|-------------|---------------|--------|
| 1 | {{TAREFA}} | IMPLEMENTADOR | - | PENDENTE |

> A sequencia procedural detalhada vive em
> `.ai/docs/handoffs/REQ-{{NUMERO}}/PLANO-EXECUCAO.md` (PROTOCOL-DECISION-011).

---

# 9. Implementacao

**Status:** PENDENTE

**Resumo:** {{RESUMO}}

---

# 10. Testes

| Teste | Resultado |
|-------|-----------|
| {{TESTE}} | PASSOU / FALHOU |

---

# 11. Build

**Comando:** `{{COMANDO}}`

**Resultado:** PASSOU / FALHOU

---

# 12. Smoke test de runtime

**Evidencias obrigatorias (PROTOCOL-DECISION-001):**

| Item | Resultado |
|------|-----------|
| Startup da aplicacao | OK / FALHOU |
| `GET /openapi/v1.json` | 200 / N/A / FALHOU |
| Leitura exercitada | {{ENDPOINT}} -> {{STATUS}} |
| Escrita exercitada | {{ENDPOINT}} -> {{STATUS}} |
| Migrations | aplicadas / pendentes / N/A |

---

# 13. Validacao

**Status:** PENDENTE

| Criterio | Resultado | Evidencia |
|----------|-----------|-----------|
| CA-001 | ATENDIDO / NAO ATENDIDO / NAO VALIDAVEL / NAO APLICAVEL | {{EVIDENCIA}} |

**Validador (distinto do Implementador):** {{VALIDATOR_ID}}

**MODELO_NIVEL:** {{MODELO_NIVEL}}

**TENTATIVA:** {{TENTATIVA}}

---

# 14. Problemas de Validacao

Nenhum.

---

# 15. Conhecimento promovido

| KNW | Assunto | Evidencia |
|-----|---------|-----------|
| KNW-{{NUMERO}} | {{ASSUNTO}} | {{EVIDENCIA}} |

> Obrigatorio para `CONCLUIDA` (`protocol/protocolo.md` secao 7.1).

---

# 16. Estado Atual

**Estado:**

PENDENTE

Lista canonica: `protocol/estados.md`.

---

# 17. Proxima Acao

{{PROXIMA_ACAO}}



