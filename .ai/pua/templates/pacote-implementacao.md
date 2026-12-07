---
id: "{{ID}}"
tipo: implementacao
status: "{{ESTADO}}"
req: "{{REQ_ID}}"
pacote: "{{ID}}"
tags:
  - req/{{REQ_NNN}}
  - tipo/implementacao
  - status/{{STATUS_TAG}}
---

# Pacote de Implementação {{ID}}

## Navegação

- [[docs/plans/REQ-{{REQ_NNN}}|Plano da demanda]]
- [[docs/handoffs/INDEX|Índice de handoffs]]
- [[docs/artifacts/implementacao/REQ-{{REQ_NNN}}-IMP-001|Pacote de implementação]]
- [[docs/artifacts/contratos/REQ-{{REQ_NNN}}/contratos-api|Contrato da API]]
- [[docs/artifacts/validacao/REQ-{{REQ_NNN}}-validacao|Validação]]
- [[docs/handoffs/REQ-{{REQ_NNN}}/PLANO-EXECUCAO|Plano de execução]]
- [[pua/framework/vault-obsidian|Convenção do vault Obsidian]]

---

## Identificação

- Pacote: {{ID}}
- Demanda: REQ-XXX
- Versão: {{VERSAO}}
- Estado: EM_CONSOLIDACAO
- Orquestrador: {{ORQUESTRADOR}}

---

# 1. Objetivo

{{OBJETIVO}}

---

# 2. Requisito

{{REQUISITO}}

---

# 3. Critérios de Aceite

- CA-001: {{CRITERIO}}
- CA-002: {{CRITERIO}}
- CA-003: {{CRITERIO}}

---

# 4. Escopo

## Incluído

- {{ITEM}}

## Fora do escopo

- {{ITEM}}

---

# 5. Decisões

- {{ID}} — {{RESUMO}}

---

# 6. Contratos

- {{ID}} — {{RESUMO}}

---

# 6.1 Padrões das SKILLs aplicáveis

> PROTOCOL-DECISION-007. IDs de padrões das SKILL.md que o Implementador deve
> aplicar.

- {{PADRAO_SKILL}} — {{DESCRICAO}}

---

# 6.2 SKILL.md acionadas

> Caminhos das SKILL.md lidas pelas Skills que produziram os Handoffs.

- `{{SKILL_MD_PATH}}` (versão {{SKILL_MD_VERSAO}})

---

# 6.3 Plano de Execução

> PROTOCOL-DECISION-011. Artefato procedural produzido pelo Orquestrador.

PLANO_PATH: `.ai/docs/handoffs/REQ-XXX/PLANO-EXECUCAO.md`

O Plano referencia os Handoffs Skill por ID e define a sequência executável para
o Implementador. Não reproduz decisões.

---

# 7. Regras de negócio

- {{REGRA}}

---

# 8. Restrições

- {{RESTRICAO}}

---

# 9. Dependências

- {{DEPENDENCIA}}

---

# 10. Arquivos relevantes

- `{{ARQUIVO}}`

---

# 11. Testes esperados

- {{TESTE}}

---

# 12. Riscos

- {{RISCO}}

---

# 13. Dúvidas

- {{DUVIDA}}

---

# 14. Bloqueios

- {{BLOQUEIO}}

---

# 15. Critérios de conclusão

- Código implementado.
- Testes executados.
- Build executado.
- Critérios de aceite atendidos.
- Contratos respeitados.
- Validação aprovada.

---

# 16. Handoffs relacionados

- {{HANDOFF}}

---

# 17. Prontidão

- Especialistas concluídos: {{SIM_NAO}}
- Handoffs válidos: {{SIM_NAO}}
- Conflitos resolvidos: {{SIM_NAO}}
- Bloqueios resolvidos: {{SIM_NAO}}
- Decisões completas: {{SIM_NAO}}
- Contratos completos: {{SIM_NAO}}
- Critérios definidos: {{SIM_NAO}}

## Resultado

{{PRONTO_OU_NAO_PRONTO}}

---

# 18. Próxima ação

{{PROXIMA_ACAO}}

