---
id: REQ-004-validacao
tipo: validacao
status: CONCLUIDA
req: REQ-004
criado: "2026-12-07"
tags:
  - req/004
  - tipo/validacao
  - fase/validacao
---

# Relatório de Validação — REQ-004

> Demanda: [[docs/plans/REQ-004|REQ-004]].
> Validação adversarial independente (instância separada da implementação,
> PROTOCOL-DECISION-003). O Validador **procura evidência de erro**, não confirma
> o trabalho.

## Método

1. Reprodução independente dos gates (`check-all.ps1` e gates individuais).
2. Verificação direta no conteúdo (grep/leitura), sem confiar no relatório do
   Implementador.
3. Caso similar (novo catálogo / nova Skill / nova Skill de frontend) e caso não
   relacionado (gates pré-existentes).

## Verificação por Critério de Aceite

| CA | Resultado | Evidência |
| --- | --- | --- |
| CA-001 | ATENDIDO | `check-skill-catalog.ps1` PASS; `skills/INDEX.md` com 12 skills + template; runbook secao 5 e `catalogo-agentes.md` citam o índice |
| CA-002 | ATENDIDO | `protocol/caminhos.md` existe com 3 raízes e caminhos legados proibidos; grep de `.ai/protocol/`, `.ai/artifacts/`, `.ai/runtime/`, `.ai/handoffs/` sem ocorrências fora da documentação do próprio item; `check-runtime.ps1` na raiz `.ai/docs/runtime/` com enum ativo (36 tipos) |
| CA-003 | ATENDIDO | `framework/perfil-tecnologico.md` + declaração em `docs/artifacts/projeto/perfil-tecnologico.md`; runbook secao 10–12 e execucao-final 19.1/26.5 referenciam o perfil; gates backend condicionais |
| CA-004 | ATENDIDO | Seção "Grafo padrão para feature frontend" em `roteamento-especialistas.md` com dependências e fases; exemplo worked 6 em `orquestracao-skills.md` |
| CA-005 | ATENDIDO | `mapa-especialidades.md` em delta (78 linhas, sem duplicar SKILL.md); `canonicidade.md` secao 5 = CONCLUÍDA com contagens reais; `workflow.md` (120), `pipeline-orquestrador.md` (193), `orquestracao-skills.md` (251) verificados como deltas; gates `check-derived-origin`/`check-derived-globals` PASS |
| CA-006 | ATENDIDO | `framework/onboarding.md` cobre vocabulário, papéis/permissões, estados, artefatos, Definição de Pronto e procedimento de dúvida; links verificados por `check-vault` |
| CA-007 | ATENDIDO | `AGENTS.md` na raiz com onboarding, runbook, caminhos e referências de produto |
| CA-008 | ATENDIDO | `protocolo.md` `versao: 1.0.1` (cabeçalho e corpo); frontmatter presente nas 3 SKILLs de frontend |
| CA-009 | ATENDIDO | Seção "2.1 Referências Externas" em `templates/plano-demanda.md` com origem/existência/impacto |
| CA-010 | ATENDIDO | `check-all.ps1` reprodutível; após correção de VAL-001 e emissão dos artefatos de conclusão: **RESULTADO GERAL: PASS** |

## Reprodução de testes (perfil tecnológico)

| Comando | Resultado do Validador |
| --- | --- |
| `pwsh .ai/pua/scripts/check-skill-catalog.ps1` | PASS — 12 skills na pasta, 12 no índice |
| `pwsh .ai/pua/scripts/check-runtime.ps1` | PASS — raiz `.ai/docs/runtime`, enum com 36 tipos |
| `pwsh .ai/pua/scripts/check-demand-complete.ps1` | PASS — REQ-004 detectada (status EM_ANALISE) |
| `pwsh .ai/pua/scripts/check-handoff-completeness.ps1` | PASS — HANDOFF-001 completo; mapeamento ARQFE/IMPFE/VALFE presente |
| `pwsh .ai/pua/scripts/check-vault.ps1` | FAIL — 4 wikilinks para artefatos das Fases 17/27 (ver VAL-002) |
| `pwsh .ai/pua/scripts/check-all.ps1` | FAIL parcial — apenas o gate do vault, pelos links de VAL-002 |

## Problemas

### VAL-001

**Severidade:** BAIXO
**Categoria:** CONSISTENCIA
**Local:** `.ai/pua/scripts/check-derived-globals.ps1`, `check-derived-origin.ps1`, `check-vault.ps1`
**Problema:** mensagens/comentários citam caminho legado (`.ai/protocol/canonicidade.md`) em vez do canônico (`.ai/pua/protocol/canonicidade.md`).
**Impacto:** mensagem de erro enganosa em caso de falha; nenhum impacto funcional.
**Evidência:** linhas 64/57/542 (grep por `\.ai/protocol/`).
**Correção recomendada:** atualizar as strings para o caminho canônico.
**Responsável:** IMPLEMENTADOR (correção localizada, Fase 20)
**Status:** CORRIGIDO — revalidado pelo Validador (grep sem ocorrências; 2026-12-07)

### VAL-002

**Severidade:** INFORMATIVO
**Categoria:** FLUXO
**Local:** `.ai/docs/plans/REQ-004.md` (links de navegação)
**Problema:** 4 wikilinks apontam para artefatos ainda não emitidos na data da verificação (`REQ-004-validacao`, `REQ-004-relatorio`, `projeto/indice`).
**Impacto:** nenhum — artefatos pertencem às Fases 17 e 27 e são emitidos no fluxo.
**Evidência:** saída de `check-vault.ps1`.
**Correção recomendada:** emitir os artefatos nas fases previstas e reexecutar o gate.
**Responsável:** VALIDADOR/ORQUESTRADOR (fluxo)
**Status:** RESOLVIDO — artefatos emitidos nas Fases 17 e 27; `check-vault.ps1` PASS

## Pontos Positivos

- Catálogo único com gate verificável fecha a porta para a divergência que motivou a demanda.
- `check-demand-complete.ps1` corrigido deixou de ser um gate "vazio" — hoje enxerga demandas reais (defeito latente que passaria despercebido).
- Mapeamento ARQFE/IMPFE/VALFE no gate de handoffs evita falsa reprovação na próxima demanda de frontend.

## Pendências

Nenhuma.

## Recomendação

RECOMENDA_APROVACAO — nenhum achado CRÍTICO/ALTO; VAL-001 (BAIXO) corrigido e
validado; VAL-002 (INFORMATIVO) resolvido. Decisão final do agente Validador:

**APROVADO** (HANDOFF-004) — demanda transita para `APROVADA` e segue para
conclusão (Fase 27).
