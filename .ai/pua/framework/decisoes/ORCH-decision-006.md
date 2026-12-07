---
id: ORCH-DECISION-006
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/orch-006
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### ORCH-DECISION-006 — Atualização de índices MOC e hub no encerramento

**Protocolo:** `agents/orquestrador.md` (encerramento), `framework/runbook.md` (seção 11 e seção 12) e `framework/vault-obsidian.md` (seção 6).

**Problema:**
Os índices MOC e a seção `## Navegação` do plano só são úteis se refletirem o estado final da demanda. Sem um passo explícito de encerramento, o Orquestrador pode declarar a demanda concluída deixando índices desatualizados e links órfãos.

**Campo/regra atual:**
O encerramento consolida validação, build, testes, eventos e conhecimento, mas não exige atualização dos índices do vault nem do hub da demanda.

**Comportamento atual:**
Índices atualizados de forma oportunista ou não atualizados; o hub pode apontar para artefatos que não existem ou omitir artefatos produzidos.

**Comportamento desejado:**
No encerramento de toda demanda (`CONCLUIDA` ou `CANCELADA`), o Orquestrador atualiza `plans/INDEX.md`, `handoffs/INDEX.md`, `artifacts/INDEX.md`, a seção `## Navegação` do plano e, quando aplicável, `.ai/INDEX.md`; em seguida executa `check-vault.ps1` e registra o resultado no evento de encerramento.

**Causa:**
Ausência de passo obrigatório de manutenção do vault no encerramento.

**Alteração:**
1. Adicionar ao encerramento a sequência de atualização dos índices e do hub.
2. Executar `check-vault.ps1` após a atualização.
3. Falha no gate ou índice desatualizado impede o encerramento e gera `REQUEST_CORRECTION`.
4. Registrar a evidência no evento de encerramento.

**Impactos:**
- `agents/orquestrador.md`;
- `framework/runbook.md`;
- `plans/INDEX.md`, `handoffs/INDEX.md`, `artifacts/INDEX.md` e `.ai/INDEX.md`;
- `plans/REQ-XXX.md` (seção `## Navegação`).

**Testes necessários (três casos da seção 7):**
- Caso que originou a mudança: encerrar uma demanda com artefatos novos e confirmar que os três índices e o hub listam todos eles.
- Caso semelhante: encerrar uma demanda cancelada e confirmar que o status final é refletido no índice e que não há links para artefatos inexistentes.
- Caso não relacionado: executar o encerramento de uma demanda sem artefatos de API e confirmar que o hub omite apenas os links não aplicáveis, sem quebrar o gate.

**Validação:**
Data: 2026-12-03
- Caso 1 — origem (REQ-001): índices `plans/INDEX.md`, `handoffs/INDEX.md` e `artifacts/INDEX.md` atualizados; hub `plans/REQ-001.md` com `## Navegação` apontando relatório, handoffs, contrato, validação, cobertura, matriz, contexto, decisões, KNW e eventos; `check-vault.ps1` PASS.
- Caso 2 — semelhante (REQ-999): os três índices e o hub do vault temporário listam todos os artefatos da demanda fictícia; `check-vault.ps1 -Path <vault-temp>` PASS (20/20, 0 links quebrados).
- Caso 3 — não relacionado: encerramento sem artefatos de API não gera links inexistentes; `check-vault.ps1` PASS e `protocolo.md` permanece canônico.
**Status:** VALIDADO

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





