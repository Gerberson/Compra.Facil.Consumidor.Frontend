---
id: PROTOCOL-DECISION-014
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-014
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### PROTOCOL-DECISION-014 — Gate estrutural "um tipo por arquivo"

**Protocolo:** `framework/runbook.md` (seção 11, seção 12), `protocol/execucao-final.md` (seção 20), `agents/orquestrador.md` (seção 70), `agents/validador.md`.

**Problema:** A convenção "um tipo por arquivo" não tinha verificação automática; arquivos agregadores e nomes divergentes voltariam a surgir.

**Campo/regra atual:** o `HANDOFF_CHECK` verificava completude do Handoff e contrato de API, mas não a estrutura de arquivos de código.

**Nova regra:** Gate `scripts/check-type-file-match.ps1` verifica que cada `.cs` de `src/` contém exatamente um tipo público com nome igual ao arquivo. Exceções: migrations EF Core (`<Timestamp>_<Name>.cs` com tipo `<Name>`), `*.Designer.cs`, `AppDbContextModelSnapshot.cs`, `GlobalUsings.cs`, bin/obj. No `HANDOFF_CHECK` (e na validação), falha ⇒ `REQUEST_CORRECTION`/`VAL-XXX`. Teste `TypeFileMatchTests` replica a regra no pipeline de testes.

**Compatibilidade:** Aditivo; aplica-se a todo o `src/`.

**Impacto:** `scripts/check-type-file-match.ps1` (novo), `src/Tests/Unit/TypeFileMatchTests.cs` (novo), `framework/runbook.md`, `protocol/execucao-final.md`, `agents/orquestrador.md`, `agents/validador.md`.

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





