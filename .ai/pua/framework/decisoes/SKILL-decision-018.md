---
id: SKILL-DECISION-018
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/skill-018
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### SKILL-DECISION-018 — Padrões de implementação da especialista-ddd

**Problema:** Faltava orientação concreta sobre quando um VO acumula notificações, como modelar entidades/agregados e propriedades derivadas.

**Evidência:** REQ-001 (VO imutável vs com validação; referência entre agregados; propriedade calculada `NivelEstoque`).

**Mudança:** Adicionados 5 padrões: VO imutável puro vs VO com validação; entidade com VOs do zero; agregado com referência a outro agregado; regra de negócio com Domain Notification; propriedade calculada.

**Impacto:** `.ai/pua/skills/especialista-ddd/SKILL.md`.

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





