---
id: SKILL-DECISION-022
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/skill-022
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### SKILL-DECISION-022 — Estrutura canônica de contrato de API na especialista-api

**Problema:** Os contratos de API eram criados fora do padrão do template `.ai/pua/templates/contrato-api.md`, contendo apenas resumos (rota, status) sem schemas de request/response, `operationId`, formato de erro ou evidência de sincronização. O contrato não servia como guia eficiente de consumo da API.

**Evidência:** `.ai/docs/artifacts/contratos/REQ-013/contratos-api.md` e `REQ-014/contratos-api.md` divergiam do template (sem schemas, sem `operationId`, sem formato de erro).

**Mudança:** Adicionada à `especialista-api` a seção "Contrato de API Canônico (obrigatório)", definindo o caminho canônico `.ai/docs/artifacts/contratos/REQ-XXX/contratos-api.md`, o template `.ai/pua/templates/contrato-api.md` e as 8 seções obrigatórias (Identificação, Convenções Globais, Schemas de Request, Schemas de Response, Contratos por Endpoint com `operationId`, Documentação OpenAPI, Regras de Contrato, Sincronização). O critério de conclusão da Skill passa a exigir o contrato canônico válido.

**Impacto:** `.ai/pua/skills/especialista-api/SKILL.md` (seção Contratos, seção Contrato de API Canônico, seção Artefatos, seção Critério de conclusão); `.ai/pua/templates/contrato-api.md` (seções obrigatórias + caminho).

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





