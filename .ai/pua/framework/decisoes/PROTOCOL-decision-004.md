---
id: PROTOCOL-DECISION-004
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-004
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### PROTOCOL-DECISION-004 — Leitura obrigatória da SKILL.md pela Skill

**Protocolo:** `protocol/skills.md` (seção 3, seção 11, seção 29), `protocol/handoff.md` (seção 30.1), `agents/catalogo-agentes.md` (seção 1.1), `agents/descoberta-projeto.md` (seção 20).

**Problema:** Skills eram executadas sem que o agente lesse a `SKILL.md` canônica. As decisões saíam apenas do contexto recebido (Handoffs anteriores), ignorando os "Padrões de Implementação" das SKILLs. Na REQ-001, isso gerou 12 violações de padrões (VO com `HasConversion`, entidade sem `Notificavel`, interfaces fora de `Domain/Interfaces`, filtro derivado em SQL, ausência de exemplos múltiplos no OpenAPI, corpo de lote cru, etc.).

**Campo/regra atual:** o ciclo da Skill (RECEBER → VALIDAR ENTRADA → ANALISAR CONTEXTO → …) não previa ler a SKILL.md; as decisões exigiam ID/justificativa/impacto, mas não referência ao padrão de origem.

**Nova regra:** inserido o passo `LER SKILL.md CANÔNICA` no ciclo da Skill. Cada decisão passa a exigir `PADRAO_ORIGEM` (ID do padrão da SKILL.md, ou `NAO_APLICAVEL`). A transparência passa a exigir `SKILL_MD_REVISADA`, `SKILL_MD_PATH`, `SKILL_MD_VERSAO` e `PADROES_APLICADOS`. Introduzido seção 30.1 no handoff e seção 1.1 no catálogo (leitura obrigatória).

**Compatibilidade:** aditivo. Handoffs legados (REQ-001) não são reescritos; passa a valer para demandas novas.

**Impacto:** `protocol/skills.md`, `protocol/handoff.md`, `agents/catalogo-agentes.md`, `agents/descoberta-projeto.md`, `templates/handoff.md`.

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





