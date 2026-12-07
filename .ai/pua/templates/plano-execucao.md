---
id: "{{REQ_ID}}-PLANO-EXECUCAO"
tipo: implementacao
status: ATIVO
req: "{{REQ_ID}}"
pacote: "{{IMP_ID}}"
tags:
  - req/{{REQ_NNN}}
  - tipo/implementacao
  - status/ativo
---

# Plano de Execução Detalhado — {{REQ_ID}}

> Artefato **procedural** produzido pelo Orquestrador **após** receber os Handoffs
> das Skills (PROTOCOL-DECISION-011). Não contém decisões técnicas — referencia
> os Handoffs por ID. **Custo de contexto: zero** (o Orquestrador não lê `SKILL.md`).

## Navegação

- [[docs/plans/REQ-{{REQ_NNN}}|Plano da demanda]]
- [[docs/handoffs/INDEX|Índice de handoffs]]
- [[docs/artifacts/implementacao/REQ-{{REQ_NNN}}-IMP-001|Pacote de implementação]]
- [[docs/artifacts/validacao/REQ-{{REQ_NNN}}-validacao|Validação]]
- [[pua/framework/vault-obsidian|Convenção do vault Obsidian]]

---

## 1. Identificação

- Demanda: {{REQ_ID}}
- Classificação: {{SIMPLES | MEDIA | COMPLEXA}}
- Plano gerado em: {{TIMESTAMP}}
- Handoffs Skill referenciados: {{HANDOFF_IDS}}
- Pacote: {{IMP_ID | N/A}}

---

## 2. Sequência executável para o Implementador

> Cada etapa referencia o Handoff de origem e as decisões aplicáveis por ID.
> Não reproduzir decisões — apenas referenciar.

### Etapa 1 — {{DOMINIO}} (ref. HANDOFF-NNN-XXX-to-ORQ)

- Handoff: `.ai/docs/handoffs/{{REQ_ID}}/HANDOFF-NNN-XXX-to-ORQ.md`
- Decisões aplicáveis: {{IDS_DAS_DECISOES}}
- Arquivos-alvo esperados: {{CAMINHOS | N/A}}
- Observações operacionais: {{RESUMO | N/A}}

### Etapa 2 — {{APLICACAO}} (ref. HANDOFF-NNN-XXX-to-ORQ)

- Handoff: `.ai/docs/handoffs/{{REQ_ID}}/HANDOFF-NNN-XXX-to-ORQ.md`
- Decisões aplicáveis: {{IDS_DAS_DECISOES}}
- Arquivos-alvo esperados: {{CAMINHOS | N/A}}
- Observações operacionais: {{RESUMO | N/A}}

### Etapa 3 — {{INFRAESTRUTURA}} (ref. HANDOFF-NNN-XXX-to-ORQ)

- Handoff: `.ai/docs/handoffs/{{REQ_ID}}/HANDOFF-NNN-XXX-to-ORQ.md`
- Decisões aplicáveis: {{IDS_DAS_DECISOES}}
- Arquivos-alvo esperados: {{CAMINHOS | N/A}}
- Observações operacionais: {{RESUMO | N/A}}

### Etapa 4 — {{API}} (ref. HANDOFF-NNN-XXX-to-ORQ)

- Handoff: `.ai/docs/handoffs/{{REQ_ID}}/HANDOFF-NNN-XXX-to-ORQ.md`
- Decisões aplicáveis: {{IDS_DAS_DECISOES}}
- Arquivos-alvo esperados: {{CAMINHOS | N/A}}
- Observações operacionais: {{RESUMO | N/A}}

### Etapa 5 — {{TESTES}} (ref. HANDOFF-NNN-XXX-to-ORQ)

- Handoff: `.ai/docs/handoffs/{{REQ_ID}}/HANDOFF-NNN-XXX-to-ORQ.md`
- Decisões aplicáveis: {{IDS_DAS_DECISOES}}
- Arquivos-alvo esperados: {{CAMINHOS | N/A}}
- Observações operacionais: {{RESUMO | N/A}}

> Adicionar/remover etapas conforme as Skills efetivamente selecionadas.

---

## 3. Testes esperados

> Referência ao Handoff de Testes — não reproduzir cenários completos.

- Handoff: `.ai/docs/handoffs/{{REQ_ID}}/HANDOFF-NNN-TESTES-to-ORQ.md`
- Categorias: {{UNIT | INTEGRATION | SMOKE}}
- Cobertura mínima exigida: {{DESCRICAO}}

---

## 4. Smoke test esperado

> Ref. PROTOCOL-DECISION-001 (`agents/implementador.md` seção 17.1).

- Startup: OK esperado
- `GET /openapi/v1.json`: 200 (quando houver API)
- Leitura: ≥1 endpoint
- Escrita: ≥1 endpoint
- Migrations: aplicadas

---

## 5. Pontos de atenção consolidados

> Apenas referência a Handoff ou KNW — não duplicar decisão.

- {{ITEM | ref. HANDOFF_ID | ref. KNW_ID}}
- {{RISCO (RISK-XXX) | ref. Handoff}}

---

## 6. Próxima ação

- Implementador gera `MAPEAMENTO_PADRAO → IMPLEMENTACAO` em
  `.ai/docs/handoffs/{{REQ_ID}}/HANDOFF-NNN-IMP-map.md` (PROTOCOL-DECISION-008).
- Implementador executa as etapas na ordem acima; ao precisar do detalhe de uma
  decisão, consultar o Handoff referenciado.
- Implementador produz Handoff `IMPLEMENTACAO` com `MAPEAMENTO_PATH` e
  evidências do smoke test.


