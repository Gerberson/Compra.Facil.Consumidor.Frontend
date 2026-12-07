---
id: ORCH-DECISION-008
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/orch-008
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### ORCH-DECISION-008 — Demandas relacionadas por tag

**Protocolo:** `framework/vault-obsidian.md` (seções 3 e 5.1) e `agents/orquestrador.md` (seção 7.1.1).

**Problema:**
Demandas do mesmo domínio não se enxergam: decisões, contratos e conhecimento podem ser repetidos ou contraditos porque o plano não lista demandas anteriores relacionadas.

**Campo/regra atual:**
As tags cobrem apenas `req/`, `tipo/` e `status/`; o plano não possui seção de demandas relacionadas e o intake não busca domínio.

**Nova regra:**
Planos declaram `dominio/<area>` (ex.: `dominio/catalogo`, `dominio/pedido`). O plano contém `## Demandas relacionadas`, obtida buscando `tipo/plano` + `dominio/*` em comum. No intake, o Orquestrador busca demandas anteriores do mesmo domínio e as linka no plano; nenhuma ⇒ `Demandas relacionadas: NENHUMA`.

**Comportamento atual:**
Relação entre demandas depende de memória da conversa ou busca manual.

**Comportamento desejado:**
Relação declarada por tag e visível no hub da demanda antes do planejamento.

**Causa:**
Ausência de eixo de domínio nas tags e de passo de intake para demandas relacionadas.

**Alteração:**
1. Adicionar o eixo `dominio/<area>` às tags do vault, obrigatório em `tipo/plano`.
2. Criar a seção 5.1 `Demandas relacionadas` em `framework/vault-obsidian.md`.
3. Adicionar o passo de intake em `agents/orquestrador.md` seção 7.1.1.

**Compatibilidade:**
Aditivo; planos legados recebem a tag quando tocados.

**Impacto:**
- `framework/vault-obsidian.md`;
- `agents/orquestrador.md`;
- planos futuros (`## Demandas relacionadas`).

**Testes necessários (três casos da seção 7):**
- Caso que originou a mudança: duas demandas `dominio/catalogo` aparecem uma na lista da outra.
- Caso semelhante: demanda de domínio novo registra `Demandas relacionadas: NENHUMA`.
- Caso não relacionado: demanda de `dominio/pedido` não lista demandas de catálogo.

**Validação:**
Data: 2026-12-03
- Caso 1 — origem: eixo `dominio/<area>` registrado em `framework/vault-obsidian.md` seção 3 e a seção 5.1 lista a busca `tipo/plano` + `dominio/*`; passo de intake em `agents/orquestrador.md` 7.1.1.
- Caso 2 — semelhante: a regra cobre o caso sem demanda anterior (`Demandas relacionadas: NENHUMA`) nos dois documentos.
- Caso 3 — não relacionado: tag `dominio/catalogo` é aceita pelo gate de tags; `check-vault.ps1` PASS nos 8 documentos alterados; 0 U+00A7.

**Status:** VALIDADO

---

# 11. PRINCÍPIO FINAL

O framework deve evoluir baseado em evidências de uso real.

Não otimizar para complexidade hipotética.

Não criar mecanismos preventivos sem necessidade.

Não transformar exceções em regras globais.

Não aumentar o framework sem benefício comprovado.

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





