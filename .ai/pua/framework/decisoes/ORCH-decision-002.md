---
id: ORCH-DECISION-002
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/orch-002
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### ORCH-DECISION-002 — Memória sincronizada com revisões de decisão

**Problema:** O KNW-001 ficou desatualizado após revisões de decisão (`-R1`), citando decisões superadas (OwnsOne, ProblemDetails).

**Comportamento atual:** Memória atualizada ao final, sem vínculo obrigatório com revisões.

**Comportamento desejado:** Toda revisão de decisão promovida a KNW exige reconciliação do KNW na mesma alteração, verificada na Fase 26.

**Causa:** Ausência de regra de sincronização.

**Alteração:** Novo seção 13.1 em `agents/memoria-projeto.md` e seção 30.1 em `protocol/execucao-final.md`.

**Impactos:** Memória de projeto permanece coerente com o estado vigente.

**Testes necessários:** Revisar uma decisão vinculada a um KNW e confirmar que o KNW é atualizado/substituído.

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





