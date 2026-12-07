---
id: ORCH-DECISION-007
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/orch-007
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### ORCH-DECISION-007 — Contexto por notas filtradas

**Protocolo:** `protocol/entrada.md` (seção 8.1), `protocol/skills.md` (seção 6) e `agents/orquestrador.md` (seção 70.1).

**Problema:**
O Request cola o conteúdo do contexto, duplicando notas do vault e inflando o contexto enviado às instâncias. A seleção por frontmatter já existe no vault, mas não é usada na entrada dos agentes.

**Campo/regra atual:**
`CONTEXTO` é descrito como conteúdo mínimo colado no Request; a instância não é instruída a ler notas selecionadas.

**Nova regra:**
`CONTEXTO` pode ser uma lista de caminhos de notas filtradas por frontmatter (`req/`, `tipo/`, `prefixo/`). A instância lê integralmente as notas listadas, o Request registra a lista e o filtro, e o contexto mínimo permanece obrigatório. Nota inexistente ⇒ `CONTEXT_REQUEST`.

**Comportamento atual:**
Conteúdo reproduzido no Request; risco de cópia divergente da nota canônica.

**Comportamento desejado:**
Nota como fonte; Request carrega apenas caminhos e filtro, preservando rastreabilidade.

**Causa:**
Contrato de entrada não previa seleção por metadados do vault.

**Alteração:**
1. Criar a subseção `8.1 Contexto por notas filtradas` em `protocol/entrada.md`.
2. Registrar em `protocol/skills.md` seção 6 que `CONTEXTO` aceita lista de notas.
3. Ajustar a obrigação 1 da seção 70.1 do Orquestrador: bloco de notas filtradas exige registrar a lista no Request.

**Compatibilidade:**
Aditivo; o formato de conteúdo colado continua válido.

**Impacto:**
- `protocol/entrada.md`;
- `protocol/skills.md`;
- `agents/orquestrador.md`;
- Requests futuros com `CONTEXTO` por caminhos.

**Testes necessários (três casos da seção 7):**
- Caso que originou a mudança: Request de Skill lista `prefixo/DDD` e a instância lê as notas sem conteúdo colado.
- Caso semelhante: Request misto (conteúdo + lista) mantém o contexto mínimo.
- Caso não relacionado: Request sem notas filtradas continua aceito no formato anterior.

**Validação:**
Data: 2026-12-03
- Caso 1 — origem: `Select-String` confirmou a subseção 8.1 em `protocol/entrada.md`, a nota da seção 6 em `protocol/skills.md` e o ajuste da seção 70.1 em `agents/orquestrador.md` (ORCH-DECISION-007).
- Caso 2 — semelhante: o formato antigo (conteúdo colado) permanece descrito como válido nos três documentos.
- Caso 3 — não relacionado: nenhuma alteração em Requests existentes; `check-vault.ps1` PASS nos 8 documentos alterados; 0 U+00A7.

**Status:** VALIDADO

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





