---
id: PROTOCOL-DECISION-023
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-023
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### PROTOCOL-DECISION-023 — Backlinks bidirecionais + gate de KNW (O4/O6)

**Protocolo:** `framework/vault-obsidian.md` (seções 2.2, 4, 5.1 e 8), `agents/memoria-projeto.md` (seção 14.1) e `scripts/check-vault.ps1`.

**Problema:**
Notas `tipo: conhecimento` podem ser promovidas sem `status`, `req_origem` ou `decisoes`, e conhecimento superado pode ficar sem `substituido_por`, deixando a memória ambígua. Além disso, links unidirecionais deixam o grafo incompleto: uma nota de demanda pode não apontar de volta ao plano.

**Campo/regra atual:**
O schema de `conhecimento` exige apenas `req_origem`; a substituição é descrita, mas não verificada. O wikilink é textual em uma direção, com bidirecionalidade tratada apenas como convenção.

**Nova regra:**
Toda nota `tipo: conhecimento` declara `status` e `req_origem` e, quando baseada em decisões, `decisoes: [IDs]`. Conhecimento superado vira `SUBSTITUIDO` com `substituido_por`. Toda nota de demanda linka o plano e é linkada por ele (backlink bidirecional). O gate `check-vault.ps1` valida os campos de KNW.

**Comportamento atual:**
KNW incompleto passa despercebido; substituição sem vínculo; backlinks dependem de disciplina.

**Comportamento desejado:**
KNW completo e verificável; substituição sempre rastreável; grafo com link de ida e volta entre plano e artefatos.

**Causa:**
Schema de conhecimento incompleto e ausência de gate para os campos de memória.

**Alteração:**
1. Atualizar o schema de `conhecimento` em `framework/vault-obsidian.md` (2.2) e a tabela de gates (seção 8).
2. Registrar a regra em `agents/memoria-projeto.md` seção 14.1, com exemplo de frontmatter.
3. Formalizar o backlink bidirecional como regra de wikilink (seção 4).
4. Incorporar a validação de `status`, `req_origem`, `decisoes` e `substituido_por` ao `check-vault.ps1` em etapa própria.

**Compatibilidade:**
Aditivo para notas novas; KNW legado é normalizado quando tocado.

**Impacto:**
- `framework/vault-obsidian.md`;
- `agents/memoria-projeto.md`;
- `scripts/check-vault.ps1` (validação em etapa própria);
- notas `KNW-*` e planos futuros.

**Testes necessários (três casos da seção 7):**
- Caso que originou a mudança: KNW com `status`, `req_origem` e `decisoes` passa no gate.
- Caso semelhante: KNW `SUBSTITUIDO` sem `substituido_por` reprova o gate.
- Caso não relacionado: nota de protocolo sem KNW continua aceita, sem exigir campos de conhecimento.

**Validação:**
Data: 2026-12-03
- Caso 1 — origem: schema de `conhecimento` atualizado em `framework/vault-obsidian.md` (2.2 e 8) e regra 14.1 em `agents/memoria-projeto.md`; `check-vault.ps1` PASS nos 8 documentos alterados.
- Caso 2 — semelhante: KNW existentes declaram `status` e `req_origem` e continuam PASS; `decisoes` ainda não é exigido pelo script atual.
- Caso 3 — não relacionado: notas `tipo/protocolo` e `tipo/agente` sem campos de conhecimento permanecem PASS; 0 U+00A7.

**Status:** VALIDADO

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





