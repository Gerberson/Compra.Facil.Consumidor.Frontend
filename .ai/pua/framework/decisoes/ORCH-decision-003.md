---
id: ORCH-DECISION-003
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/orch-003
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### ORCH-DECISION-003 — Execução dos papéis por instâncias isoladas

**Problema:** Demandas grandes esgotam o contexto da sessão orquestradora e acumulam histórico, havendo risco de perda de instruções, Skills e documentação entre etapas.

**Comportamento atual:** Orquestrador, Skills, Implementador e Validador executados de forma concentrada, apoiados apenas na persistência em `.ai/`.

**Comportamento desejado:** Cada papel é executado por uma instância isolada de contexto, com bloco de entrada mínimo (`.ai/pua/protocol/skills.md` seção 6), leitura da própria `SKILL.md` canônica (PROTOCOL-DECISION-004) e saída obrigatoriamente persistida em `.ai/` (plan, fila, eventos, Handoffs, artefatos). Nenhuma instrução vale sem artefato com ID.

**Causa:** Volume de contexto de demandas complexas acima do suportado por uma sessão única.

**Alteração:**
1. A sessão principal atua exclusivamente como Orquestrador (intake, grafo, consolidação, `HANDOFF_CHECK`, encerramento).
2. Cada Skill selecionada executa em instância própria, em paralelo quando independente; a sequência `DDD → CQRS → API` é preservada.
3. A implementação é particionada por módulo em instâncias do papel Implementador com escopos de escrita disjuntos (`.ai/pua/protocol/permissoes.md` seção 12 e seção 22), consolidadas pelo Orquestrador antes de build, testes e smoke test. REGRA 003 permanece: o papel Implementador é único; as instâncias são executores do mesmo papel.
4. O Validador executa sempre em instância independente da que implementou (PROTOCOL-DECISION-003).
5. Nenhuma instância pode assumir permissão que o papel não possui (`.ai/pua/agents/matriz-permissoes.md`).
6. Compatível com as REGRAS 032/033: nenhuma regra de protocolo passa a depender de ferramenta específica — a instância isolada é mecanismo de execução, não regra do protocolo.

**Impactos:** `.ai/pua/agents/orquestrador.md` (seção 70.1), `.ai/pua/agents/matriz-permissoes.md` (seção 3 e seção 8), `.ai/pua/framework/runbook.md` (seção 7, seção 10 e seção 12). Matriz de permissões, estados da demanda e protocolo inalterados.

**Testes necessários:** Validação pendente (`.ai/pua/framework/evolucao.md` seção 7) — caso que originou (primeira demanda grande executada sob este modelo) + caso semelhante (demanda média) + caso não relacionado (demanda SIMPLES em fast-path), verificando: corrigiu o problema de contexto, não quebrou a separação de papéis e não criou complexidade desnecessária.

---

### Transversal — Campos de transparência obrigatórios no Handoff

**Problema:** Todos os handoffs de REQ-001 omitiram `MODELO_NIVEL`, `TENTATIVA` e `STATUS`, exigidos pelas skills.

**Mudança:** `templates/handoff.md` passa a exigir explicitamente os três campos de transparência.

**Impacto:** `.ai/pua/templates/handoff.md` (alinha com PROTOCOL-DECISION-003).

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





