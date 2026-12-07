---
id: PROTOCOL-DECISION-043
tipo: decisao
status: ATIVO
req: REQ-004
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-043
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].
> Demanda: [[docs/plans/REQ-004|REQ-004]].

# PROTOCOL-DECISION-043 - Fontes unicas do vault: caminhos, catalogo de Skills e perfil tecnologico

**Protocolo:** estrutura de `.ai/`, caminhos de persistencia, catalogo de Skills, gates.

**Problema:** tres divergencias de "fonte unica" confundiram o agente na aprendizagem
do framework (REQ-004, evidencias em `.ai/docs/artifacts/analises/REQ-004-descoberta.md`):
(a) conviviam tres convencoes de caminho (`.ai/protocol/*`, `.ai/pua/protocol/*`,
`.ai/docs/*`) e `check-runtime.ps1` validava `.ai/runtime/` enquanto o canônico mandava
persistir em `.ai/docs/runtime/`; (b) o catalogo de Skills existia em tres fontes e
divergiu (9 listadas vs 12 na pasta); (c) os gates exigiam ferramentas .NET
nominalmente, inaplicaveis em projetos nao-.NET.

**Evidencia:**
- `check-runtime.ps1`: "Raiz: .ai\runtime" e "Tipos no enum canonico: 0" (README-events ausente).
- `skills/INDEX.md` (9) vs `skills/` (12); grep de ARQFE/IMPFE/VALFE em `agents/` = 0.
- `execucao-final.md` Fase 15/26.5 e `runbook.md` secao 10-12 citando `dotnet test`,
  `dotnet ef`, `/openapi/v1.json` como obrigatoriedade.

**Nova regra:**
1. `protocol/caminhos.md` e o mapa canonico de caminhos (3 raizes de conteudo:
   `.ai/pua/`, `.ai/docs/`, `docs/`). Caminho fora da tabela e erro de referencia;
   caminhos legados (`.ai/protocol/`, `.ai/artifacts/`, `.ai/runtime/`, `skills/` na raiz)
   sao proibidos.
2. Raiz de runtime unica: `.ai/docs/runtime/` (eventos + fila), validada por
   `check-runtime.ps1`; `README-events.md` declara o enum canonico de tipos de evento.
3. `skills/INDEX.md` e o catalogo unico de Skills; gate `check-skill-catalog.ps1`
   (acionado por `check-all.ps1`) reprova Skill sem entrada no indice e entrada sem Skill.
4. Todo projeto declara `perfil-tecnologico.md` (contrato:
   `framework/perfil-tecnologico.md`; declaracao: `.ai/docs/artifacts/projeto/`).
   Gates exigem o equivalente do perfil, nao a ferramenta; sem equivalente declarado
   ⇒ `NAO APLICAVEL` justificado; projeto sem perfil ⇒ `BLOCK` na Fase 5.

**Impacto:** leitura e persistencia deterministicas; gates portaveis; catalogo verificavel.

**Validacao:** `check-all.ps1` PASS (suite completa); caso similar: pasta de Skill sem
indice ⇒ FAIL; caso nao relacionado: demais gates preservados (REQ-004, Ciclo 1).

**Status:** APROVADA (2026-12-07).
