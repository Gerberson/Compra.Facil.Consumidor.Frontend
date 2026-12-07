---
id: PROTOCOL-DECISION-003
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-003
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### PROTOCOL-DECISION-003 — Checkpoint de separação de papéis na validação

**Protocolo:** `estados.md`, `execucao-final.md` (Fase 18), `agents/validador.md`.

**Problema:** Os papéis foram mesclados num único agente e a validação foi feita sem artefato próprio; a regra "quem implementa não aprova" foi violada sem impedimento estrutural.

**Campo/regra atual:** `APROVADA` exigia apenas o token `APROVADO`, sem exigir relatório persistido nem tratar `NÃO_VALIDÁVEL` operacional.

**Nova regra:** A transição `AGUARDANDO_VALIDACAO → APROVADA` exige relatório de validação persistido com `MODELO_NIVEL`, `TENTATIVA` e `STATUS`, e identificação do Validador distinta da do Implementador. Critério operacional `NÃO_VALIDÁVEL` impede `APROVADO` sem escalada explícita do usuário registrada.

**Compatibilidade:** Retrocompatível; endurece o gate.

**Impacto:** `protocol/estados.md` (seção 2, seção 8), `protocol/execucao-final.md` (seção 22.1), `agents/validador.md` (seção 8.7, seção 30, seção 31).

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





