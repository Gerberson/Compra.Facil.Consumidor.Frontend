---
id: contrato-api
tipo: template
status: ATIVO
para: contrato-api
tags: [tipo/template, escopo/framework]
---

# Contratos da API — REQ-XXX

> Artefato canônico dos contratos HTTP (request/response) de uma demanda com API.
> Fonte de verdade do contrato, sincronizada com o documento OpenAPI gerado.
> Referências: PROTOCOL-DECISION-002 (contract sync), PROTOCOL-DECISION-013
> (gate estrutural), SKILL-DECISION-022 (estrutura canônica da Skill API).
>
> **Caminho canônico:** `.ai/docs/artifacts/contratos/REQ-XXX/contratos-api.md`

## Seções obrigatórias (gate estrutural)

O contrato só é aceito pelo `HANDOFF_CHECK` quando contém **todas** as seções
abaixo (verificado por `scripts/check-contract.ps1`):

1. `## Identificação`
2. `## 1. Convenções Globais`
3. `## 2. Schemas de Request`
4. `## 3. Schemas de Response`
5. `## 4. Contratos por Endpoint` (cada endpoint com `operationId`)
6. `## 6. Documentação OpenAPI`
7. `## 7. Regras de Contrato`
8. `## Sincronização`

`## 5. Formato de Arquivo` é obrigatória **apenas** quando houver import/export.

Regras adicionais do gate:
- Todo endpoint em `## 4` deve declarar `operationId`.
- Todo status de resposta não-2xx deve ter ao menos um formato de erro documentado.
- A seção `## Sincronização` deve registrar o comando e o resultado.

---

## Identificação

- REQ_ID: REQ-XXX
- TIPO: CONTRATO_API
- Especialidade: especialista-api
- Estado: PROPOSTO | ATIVO | SUBSTITUIDO
- Última sincronização: {{DATA}}
- Evidência de sincronização: {{COMANDO_E_RESULTADO}}

---

## 1. Convenções Globais

| Item | Valor |
|------|-------|
| Base path | {{BASE_PATH}} |
| Formato | `application/json` (camelCase) |
| Enums | Serializados como string |
| Autenticação | {{AUTH}} |
| Paginação | {{PAGINACAO}} |
| Formato de erro | {{FORMATO_DE_ERRO}} |
| Idempotência | {{IDEMPOTENCIA}} |
| Documentação | OpenAPI `{{ROTA_OPENAPI}}` + Swagger UI `{{ROTA_SWAGGER}}` |

### 1.1 Formato de erro

```json
{{EXEMPLO_DE_ERRO}}
```

| Campo | Tipo | Descrição |
|-------|------|-----------|
| {{CAMPO}} | {{TIPO}} | {{DESCRICAO}} |

---

## 2. Schemas de Request

### REQ-SCHEMA-001 — {{NOME}}

```json
{{SCHEMA_JSON}}
```

---

## 3. Schemas de Response

### RES-SCHEMA-001 — {{NOME}}

```json
{{SCHEMA_JSON}}
```

---

## 4. Contratos por Endpoint

### CONTRACT-001 — {{NOME}}

- **Método/Rota:** `{{METODO}} {{ROTA}}`
- **operationId:** `{{OPERATION_ID}}`
- **Header:** {{HEADERS}}
- **Query/Path:** {{PARAMETROS}}
- **Body:** `{{SCHEMA_REQUEST}}`
- **Responses:** {{STATUS_E_SCHEMAS}}
- **Exemplos nomeados:** {{EXEMPLOS}}

---

## 5. Formato de Arquivo (import/export) — quando aplicável

| # | Coluna | Obrigatório | Observação |
|---|--------|-------------|------------|
| 1 | {{COLUNA}} | {{SIM_NAO}} | {{OBSERVACAO}} |

---

## 6. Documentação OpenAPI

| Componente | Arquivo |
|------------|---------|
| Metadados do documento | {{ARQUIVO}} |
| Exemplos por operação | {{ARQUIVO}} |
| Dados de exemplo | {{ARQUIVO}} |

---

## 7. Regras de Contrato

| ID | Regra |
|----|-------|
| R-API-001 | {{REGRA}} |

---

## Sincronização

Executado na Fase 26.5:

```text
Documento gerado: {{ROTA_OPENAPI}} → {{STATUS}}
Contrato comparado: {{DATA}}
Divergências: {{NENHUMA | LISTA}}
Responsável: {{AGENTE}}
```

**Divergência entre o documento OpenAPI e este artefato é problema `VAL-XXX`
severidade ALTO e impede `APROVADO`.**

