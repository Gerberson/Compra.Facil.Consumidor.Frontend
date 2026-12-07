---
id: ORCH-DECISION-001
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/orch-001
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### ORCH-DECISION-001 — Intake padronizado de demanda

**Problema:** O levantamento inicial foi improvisado; informações de escopo relevantes (CRUD próprio de entidade filha, comportamento de exclusão com vínculos, formato de arquivos) surgiram apenas durante a execução.

**Comportamento atual:** Perguntas ad-hoc, dependentes do caso.

**Comportamento desejado:** Bloco fixo de intake cobrindo stack, escopo, banco, autenticação, idioma, entidades/relacionamentos, exclusão com vínculos, arquivos e integrações.

**Causa:** Ausência de roteiro de coleta no Orquestrador.

**Alteração:** Novo seção 7.1 em `agents/orquestrador.md` e seção 15.1 em `protocol/entrada.md`. Pergunta crítica não respondida ⇒ `QUESTION-XXX`/`BLOQUEADA`.

**Impactos:** Demanda inicia melhor delimitada; menos escopo tardio.

**Testes necessários:** Aplicar em uma nova demanda e verificar se decisões de vínculo/exclusão surgem no intake, não na implementação.

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





