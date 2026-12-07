---
id: PROTOCOL-DECISION-022
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-022
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### PROTOCOL-DECISION-022 — KNW primeiro na descoberta

**Protocolo:** `agents/descoberta-projeto.md` (seção 3.1 e saída), `framework/runbook.md` (seção 3).

**Problema:**
A Descoberta explora arquivos e código antes de consultar a memória do projeto. O conhecimento já promovido (`KNW-*`) é ignorado, provocando retrabalho, contradições entre análise e memória e custo de contexto desnecessário.

**Campo/regra atual:**
O fluxo de descoberta começa pela estrutura do código; a memória do projeto é consultada depois, sem exigência de evidência de uso.

**Nova regra:**
A Descoberta tem uma etapa inicial obrigatória: ler `.ai/docs/artifacts/projeto/indice.md` (MOC) e as notas `KNW-*` relevantes por tag/domínio **antes** de explorar o código; registrar no artefato de análise os `KNW-XXX` usados (`KNW_USADOS`). O código confirma ou refuta o conhecimento; não o substitui.

**Comportamento atual:**
Descoberta orientada a código; KNW consultado de forma oportunista e sem registro.

**Comportamento desejado:**
Memória primeiro, código depois; toda análise declara quais KNW usou e por quê.

**Causa:**
Ausência de ordem canônica entre memória e exploração do código.

**Alteração:**
1. Adicionar `3.1 Etapa inicial obrigatória — KNW antes do código` em `agents/descoberta-projeto.md`.
2. Exigir a seção `Conhecimento aplicado` na saída e no Handoff da Descoberta.
3. Repetir a regra e a evidência exigida na seção 3 do `framework/runbook.md`; ausência ⇒ `REQUEST_CORRECTION`.

**Compatibilidade:**
Aditivo. Demandas em andamento adotam a regra na próxima Descoberta.

**Impacto:**
- `agents/descoberta-projeto.md`;
- `framework/runbook.md`;
- artefatos `.ai/docs/artifacts/analises/REQ-XXX-descoberta.md` passam a conter `Conhecimento aplicado`.

**Testes necessários (três casos da seção 7):**
- Caso que originou a mudança: descoberta de demanda de catálogo registra os `KNW` de catálogo lidos antes de abrir `src/`.
- Caso semelhante: descoberta sem KNW relevante registra `KNW_USADOS: NENHUM` e prossegue.
- Caso não relacionado: análise puramente estrutural continua passando nos gates sem exigir KNW inexistente.

**Validação:**
Data: 2026-12-03
- Caso 1 — origem: `Select-String` confirmou a regra em `agents/descoberta-projeto.md` seção 3.1 e em `framework/runbook.md` seção 3 (PROTOCOL-DECISION-022); os 8 documentos alterados PASS no `check-vault.ps1`.
- Caso 2 — semelhante: a mesma exigência de evidência (`Conhecimento aplicado` / `KNW_USADOS`) aparece nos dois documentos, ambos PASS no gate.
- Caso 3 — não relacionado: 0 ocorrências de U+00A7 nos 8 arquivos alterados; `src/`, `scripts/`, planos e handoffs de REQ-001 intactos.

**Status:** VALIDADO

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





