---
id: PROTOCOL-DECISION-008
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-008
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### PROTOCOL-DECISION-008 — Mapeamento padrão→implementação como artefato físico

**Protocolo:** `agents/implementador.md` (seção 28.1, seção 23), `templates/handoff.md`.

**Problema:** o Implementador declarava `IMPLEMENTADO` sem confrontar a implementação com os padrões das SKILLs; não havia artefato que evidenciasse a conformidade.

**Campo/regra atual:** o Handoff `IMPLEMENTACAO` listava arquivos, testes, build, decisões e contratos aplicados.

**Nova regra:** antes de declarar `IMPLEMENTADO`, o Implementador relê cada SKILL.md de `SKILL_MD_PATHS` e produz o artefato físico `.ai/docs/handoffs/REQ-XXX/HANDOFF-NNN-IMP-map.md` com a tabela `Padrão SKILL.md | Arquivo/Seção | Evidência`. O Handoff `IMPLEMENTACAO` referencia via `MAPEAMENTO_PATH`. Sem o mapa, o `HANDOFF_CHECK` retorna `REQUEST_CORRECTION`.

**Compatibilidade:** aditivo; obrigatório para demandas novas.

**Impacto:** `agents/implementador.md` (seção 2, seção 6, seção 23, seção 28.1), `templates/handoff.md`.

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





