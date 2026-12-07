---
id: controle-qualidade
tipo: template
status: ATIVO
para: controle-qualidade
tags: [tipo/template, escopo/framework]
---

# Controle de Qualidade {{ID}}

## Identificação

- ID: CQ-XXX
- Demanda: REQ-XXX
- Data: {{DATA}}
- Estado: {{ESTADO}}

---

# Resultado

{{CONFORME_OU_NAO_CONFORME}}

---

# 1. Requisito

- Resultado: {{RESULTADO}}
- Evidência: {{EVIDENCIA}}

---

# 2. Critérios de aceite

| Critério | Resultado | Evidência |
|---|---|---|
| CA-001 | {{RESULTADO}} | {{EVIDENCIA}} |
| CA-002 | {{RESULTADO}} | {{EVIDENCIA}} |

---

# 3. Especialistas

| Especialista | Necessário | Executado | Resultado |
|---|---|---|---|
| DDD | {{SIM_NAO}} | {{SIM_NAO}} | {{RESULTADO}} |
| CQRS | {{SIM_NAO}} | {{SIM_NAO}} | {{RESULTADO}} |
| API | {{SIM_NAO}} | {{SIM_NAO}} | {{RESULTADO}} |

---

# 4. Handoffs

| Handoff | Origem | Destino | Estado | Resultado |
|---|---|---|---|---|
| {{ID}} | {{ORIGEM}} | {{DESTINO}} | {{ESTADO}} | {{RESULTADO}} |

---

# 5. Decisões

| Decisão | Responsável | Utilizada | Rastreável |
|---|---|---|---|
| {{ID}} | {{AGENTE}} | {{SIM_NAO}} | {{SIM_NAO}} |

---

# 6. Contratos

| Contrato | Responsável | Aplicado | Rastreável |
|---|---|---|---|
| {{ID}} | {{AGENTE}} | {{SIM_NAO}} | {{SIM_NAO}} |

---

# 7. Pacote de Implementação

- Existe: {{SIM_NAO}}
- Estado correto: {{SIM_NAO}}
- Escopo definido: {{SIM_NAO}}
- Decisões presentes: {{SIM_NAO}}
- Contratos presentes: {{SIM_NAO}}
- Testes esperados: {{SIM_NAO}}

---

# 8. Implementação

- Corresponde ao pacote: {{SIM_NAO}}
- Escopo respeitado: {{SIM_NAO}}
- Testes executados: {{SIM_NAO}}
- Build executado: {{SIM_NAO}}

---

# 9. Validação

- Validação realizada: {{SIM_NAO}}
- Critérios avaliados: {{SIM_NAO}}
- Evidências presentes: {{SIM_NAO}}
- Resultado: {{RESULTADO}}

---

# 10. Não conformidades

## {{ID}}

- Severidade: {{SEVERIDADE}}
- Etapa: {{ETAPA}}
- Problema: {{PROBLEMA}}
- Evidência: {{EVIDENCIA}}
- Impacto: {{IMPACTO}}
- Responsável: {{RESPONSAVEL}}
- Ação: {{ACAO}}

---

# 11. Riscos

- {{RISCO}}

---

# 12. Resultado final

{{RESULTADO}}

---

# 13. Próxima ação

{{PROXIMA_ACAO}}