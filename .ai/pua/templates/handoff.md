---
id: "{{HANDOFF_ID}}"
tipo: handoff
status: "{{STATUS}}"
req: "{{ID_DA_DEMANDA}}"
origem: "{{AGENTE_ORIGEM}}"
destino: "{{AGENTE_DESTINO}}"
skill_md: "{{SKILL_MD_PATH}}"
ciclo: "{{CICLO}}"
tentativa: "{{TENTATIVA}}"
tags:
  - req/{{REQ_NNN}}
  - tipo/handoff
  - status/{{STATUS_TAG}}
---

# HANDOFF

## Navegação

- [[docs/plans/REQ-{{REQ_NNN}}|Plano da demanda]]
- [[docs/handoffs/INDEX|Índice de handoffs]]
- [[docs/artifacts/decisoes/REQ-{{REQ_NNN}}-decisoes|Decisões]]
- [[docs/artifacts/implementacao/REQ-{{REQ_NNN}}-IMP-001|Pacote de implementação]]
- [[docs/artifacts/validacao/REQ-{{REQ_NNN}}-validacao|Validação]]
- [[pua/framework/vault-obsidian|Convenção do vault Obsidian]]

---

## Identificação

Demanda: {{ID_DA_DEMANDA}}

Etapa concluída: {{ETAPA}}

Origem: {{AGENTE_ORIGEM}}

Destino: {{AGENTE_DESTINO}}

Status: {{STATUS}}

Execução: {{NUMERO_DA_EXECUCAO}}

> Campos de transparência obrigatórios (toda execução de agente/skill):
> - MODELO_NIVEL: ECONOMICO | INTERMEDIARIO | AVANCADO
> - NOME_MODELO: {{NOME_MODELO}}
> - TENTATIVA: {{TENTATIVA}}
> - STATUS: {{STATUS}}

MODELO_NIVEL: {{MODELO_NIVEL}}

NOME_MODELO: {{NOME_MODELO}}

TENTATIVA: {{TENTATIVA}}

STATUS: {{STATUS}}

---

## SKILL.md de origem

> Obrigatório quando a origem for Skill especialista (PROTOCOL-DECISION-004).
> Para ORQUESTRADOR/IMPLEMENTADOR/VALIDADOR: usar `N/A`.

SKILL_MD_PATH: {{SKILL_MD_PATH}}

SKILL_MD_VERSAO: {{SKILL_MD_VERSAO}}

SKILL_MD_REVISADA: {{SKILL_MD_REVISADA}}

---

## Padrões aplicados da SKILL.md

> IDs dos padrões que orientaram esta etapa (PROTOCOL-DECISION-005).
> Se nenhum se aplica: `NAO_APLICAVEL`.

| ID do padrão | Descrição/resumo | Decisão(ões) relacionada(s) |
| ------------ | ---------------- | --------------------------- |
| {{PADRAO_ID}} | {{PADRAO_DESCRICAO}} | {{DECISAO_ID}} |

---

## Mapeamento padrão → implementação

> Obrigatório apenas no Handoff do Implementador (PROTOCOL-DECISION-008).
> Para as demais origens: `N/A`.

MAPEAMENTO_PATH: {{MAPEAMENTO_PATH}}

| Padrão SKILL.md | Arquivo/Seção da implementação | Evidência |
| --------------- | ------------------------------ | --------- |
| {{PADRAO_ID}} | {{ARQUIVO_SECAO}} | {{EVIDENCIA}} |

---

## Objetivo concluído

{{OBJETIVO_CONCLUIDO}}

---

## Artefatos produzidos

{{ARTEFATOS}}

---

## Decisões relevantes

{{DECISOES_RELEVANTES}}

---

## Contratos relevantes

{{CONTRATOS_RELEVANTES}}

---

## Restrições

{{RESTRICOES}}

---

## Dependências

{{DEPENDENCIAS}}

---

## Pendências

{{PENDENCIAS}}

---

## Dúvidas

{{DUVIDAS}}

---

## Conflitos

{{CONFLITOS}}

---

## Bloqueios

{{BLOQUEIOS}}

---

## Próxima ação

{{PROXIMA_ACAO}}

---

## Critério para iniciar a próxima etapa

{{CRITERIO}}

