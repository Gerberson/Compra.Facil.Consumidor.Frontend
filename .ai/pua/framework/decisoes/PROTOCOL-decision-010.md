---
id: PROTOCOL-DECISION-010
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-010
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### PROTOCOL-DECISION-010 — Handoffs organizados por demanda

**Protocolo:** `handoffs/` (estrutura de diretórios).

**Problema:** todos os Handoffs de todas as demandas ficavam no mesmo diretório plano, dificultando localização, auditoria e escala.

**Campo/regra atual:** `.ai/docs/handoffs/HANDOFF-NNN-<origem>-<destino>.md`.

**Nova regra:** a partir de novas demandas, os Handoffs são armazenados em `.ai/docs/handoffs/REQ-XXX/HANDOFF-NNN-<origem>-<destino>.md`. A nomenclatura dos arquivos permanece a atual. Handoffs de REQ-001 permanecem na estrutura plana (não migrados).

**Compatibilidade:** coexistem estrutura plana (REQ-001) e aninhada (REQ-002+). Migração futura pode ser planejada.

**Impacto:** `agents/implementador.md` (seção 28.1), `protocol/handoff.md`, `templates/handoff.md`.

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





