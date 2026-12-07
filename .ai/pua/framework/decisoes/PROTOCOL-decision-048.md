---
id: PROTOCOL-DECISION-048
tipo: decisao
status: ATIVO
req: REQ-004
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-048
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].
> Demanda: [[docs/plans/REQ-004|REQ-004]].

# PROTOCOL-DECISION-048 - Referencias externas declaradas no plano de demanda

**Protocolo:** entrada de demanda, registro de plano.

**Problema:** uma demanda real citou contratos `REQ-003` e relatorios de backend que
nao existiam no repositorio; a ausencia so foi detectada por leitura manual, depois
do registro do requisito. O template de plano nao exigia origem de artefatos externos.

**Evidencia:** `ignore/Comentarios.md` vs `docs/` (sem REQ-003); `docs/contratos/` vazio.

**Nova regra:**
1. `templates/plano-demanda.md` possui a secao **2.1 Referencias Externas**: todo
   artefato citado no requisito e fora do repositorio e listado com origem
   (caminho/repo), existencia (SIM/NAO) e impacto se ausente.
2. Sem referencias externas: declarar `REFERENCIAS_EXTERNAS: N/A`.
3. Referencia marcada NAO com impacto bloqueante ⇒ `BLOCK` na Fase 2, antes de
   qualquer planejamento.

**Impacto:** ausencia de artefato externo detectavel ja na Fase 1.

**Validacao:** template contem a secao; caso similar: demanda citando contrato externo
⇒ registro obrigatorio na primeira atualizacao do plano (REQ-004, Ciclo 1).

**Status:** APROVADA (2026-12-07).
