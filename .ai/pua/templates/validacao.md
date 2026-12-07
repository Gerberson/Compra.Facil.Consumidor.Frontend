---
id: "{{ID}}"
tipo: validacao
status: "{{APROVADO_OU_REPROVADO}}"
req: "{{REQ_ID}}"
tentativa: "{{TENTATIVA}}"
modelo_nivel: "{{MODELO_NIVEL}}"
tags:
  - req/{{REQ_NNN}}
  - tipo/validacao
  - status/{{STATUS_TAG}}
---

# Validação {{ID}}

## Navegação

- [[docs/plans/REQ-{{REQ_NNN}}|Plano da demanda]]
- [[docs/artifacts/validacao/REQ-{{REQ_NNN}}-validacao|Validação da demanda]]
- [[docs/artifacts/validacao/REQ-{{REQ_NNN}}-cobertura|Cobertura de testes]]
- [[docs/artifacts/contratos/REQ-{{REQ_NNN}}/contratos-api|Contrato da API]]
- [[pua/framework/vault-obsidian|Convenção do vault Obsidian]]

---

## Identificação

- ID: {{ID}}
- Demanda: REQ-XXX
- Agente: Validador

---

## Resultado

{{APROVADO_OU_REPROVADO}}

---

## Critérios de aceite

| Critério | Resultado | Evidência |
|---|---|---|
| CA-001 | ATENDIDO | {{EVIDENCIA}} |
| CA-002 | ATENDIDO | {{EVIDENCIA}} |

---

## Decisões

| Decisão | Resultado | Evidência |
|---|---|---|
| {{ID}} | {{RESULTADO}} | {{EVIDENCIA}} |

---

## Contratos

| Contrato | Resultado | Evidência |
|---|---|---|
| {{ID}} | {{RESULTADO}} | {{EVIDENCIA}} |

---

## Testes

{{RESULTADO_TESTES}}

---

## Build

{{RESULTADO_BUILD}}

---

## Regressão

{{RESULTADO_REGRESSAO}}

---

## Problemas

### {{PROBLEMA_ID}}

- Severidade: {{SEVERIDADE}}
- Critério: {{CRITERIO}}
- Descrição: {{DESCRICAO}}
- Evidência: {{EVIDENCIA}}
- Impacto: {{IMPACTO}}
- Responsável pela correção: {{AGENTE}}

---

## Próxima ação

{{PROXIMA_ACAO}}

