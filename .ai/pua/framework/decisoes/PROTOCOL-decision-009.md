---
id: PROTOCOL-DECISION-009
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-009
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### PROTOCOL-DECISION-009 — Validador com conformidade SKILL.md

**Protocolo:** `agents/validador.md` (seção 8, seção 13.8, seção 31).

**Problema:** a validação cobria critérios, decisões, contratos, testes, build, smoke e contract sync, mas não a conformidade com as SKILLs — as 12 violações da REQ-001 passaram pela validação.

**Campo/regra atual:** seção 31 listava 13 condições; nenhuma sobre SKILL.md.

**Nova regra:** o Validador lê a SKILL.md de cada Skill acionada, carrega o `MAPEAMENTO_PATH`, produz a matriz `PADRÃO | EVIDÊNCIA | STATUS` (seção 13.8) e adiciona "Conformidade com SKILL.md" às condições de aprovação (seção 31). Padrão não aplicado sem justificativa ⇒ `VAL-XXX` ALTO. Verificação **manual** (sem script).

**Compatibilidade:** aditivo; endurece o gate para demandas novas.

**Impacto:** `agents/validador.md` (seção 8, seção 13.8, seção 31).

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





