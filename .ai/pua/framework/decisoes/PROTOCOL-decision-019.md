---
id: PROTOCOL-DECISION-019
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-019
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### PROTOCOL-DECISION-019 — Threshold de legado por repositório

**Protocolo:** `scripts/check-contract.ps1` (gate de contrato), `framework/runbook.md` (seção 11).

**Problema:** O gate tratava `REQ < 13` como LEGADO, mascarando a verificação em repositório novo, cuja primeira demanda é a REQ-001. Na REQ-001 foi necessário usar `-IncludeLegacy` para que o contrato fosse avaliado.

**Campo/regra atual:** `-LegacyThreshold` tinha default fixo 13 e todo contrato com número inferior era ignorado no scan; o override exigia flags como `-IncludeLegacy`.

**Nova regra:** o threshold de legado é automático — se não existir nenhum contrato com número maior ou igual a 13 no repositório, o threshold efetivo é 0 (todos os contratos são avaliados); se existir, mantém 13. O parâmetro `-LegacyThreshold` continua permitindo override explícito. A mensagem do gate deixa de usar o símbolo de seção.

**Compatibilidade:** retrocompatível; repositórios com demandas no patamar 13 ou superior mantêm o comportamento anterior (13). Repositórios novos passam a avaliar todos os contratos sem flag.

**Impacto:** `scripts/check-contract.ps1` (apenas lógica de threshold e mensagem).

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





