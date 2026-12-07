---
id: PROTOCOL-DECISION-007
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-007
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### PROTOCOL-DECISION-007 — Pacote de Implementação com padrões e caminhos de SKILL.md

**Protocolo:** `agents/orquestrador.md` (seção 56), `templates/pacote-implementacao.md`.

**Problema:** o Pacote listava decisões/contratos/regras, mas não os padrões das SKILLs a aplicar, deixando o Implementador sem o vínculo explícito à SKILL.md.

**Campo/regra atual:** Pacote continha requisito, critérios, escopo, decisões, contratos, regras, restrições, dependências, arquivos, testes, riscos, dúvidas, bloqueios, critérios de conclusão.

**Nova regra:** o Pacote passa a conter `PADROES_DAS_SKILLS_A_APLICAR` (seção 6.1) e `SKILL_MD_PATHS` (seção 6.2). O Implementador deve lê-los como pré-condição.

**Compatibilidade:** aditivo.

**Impacto:** `agents/orquestrador.md` (seção 56), `templates/pacote-implementacao.md`, `agents/implementador.md` (seção 2, seção 6).

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





