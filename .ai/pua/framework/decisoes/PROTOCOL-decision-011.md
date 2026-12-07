---
id: PROTOCOL-DECISION-011
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-011
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### PROTOCOL-DECISION-011 — Plano de Execução Detalhado

**Protocolo:** `agents/orquestrador.md` (seção 56.5), `templates/plano-execucao.md` (novo), `templates/pacote-implementacao.md` (seção 6.3), `agents/implementador.md` (seção 2, seção 6), `agents/validador.md` (seção 8).

**Problema:** o Implementador recebia múltiplos Handoffs de Skills sem uma sequência procedural consolidada, tendo que reconstruir a ordem de aplicação. Havia também pressão para centralizar as decisões no Orquestrador — o que violaria a separação de responsabilidades (`protocolo.md` seção 2.2, seção 4.1; `skills.md` seção 2, seção 5, seção 30).

**Campo/regra atual:** o Orquestrador consolidava os Handoffs no Pacote de Implementação, sem artefato que descrevesse a sequência executável.

**Nova regra:** após os Handoffs e o `HANDOFF_CHECK_SKILL_MD`, o Orquestrador produz o **Plano de Execução Detalhado** (`.ai/docs/handoffs/REQ-XXX/PLANO-EXECUCAO.md`), **procedural**, que referencia decisões por ID e define a ordem das etapas. O Plano **não** contém decisões técnicas, não lê `SKILL.md` (custo de contexto zero) e é referenciado no Pacote por `PLANO_PATH`. Implementador e Validador usam o Plano como guia de sequência.

**Compatibilidade:** aditivo. Não altera a autoridade das Skills nem o `HANDOFF_CHECK_SKILL_MD`. Um modelo centralizado (Orquestrador decidindo) foi explicitamente rejeitado por violar o framework.

**Impacto:** `agents/orquestrador.md`, `templates/plano-execucao.md`, `templates/pacote-implementacao.md`, `agents/implementador.md`, `agents/validador.md`.

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





