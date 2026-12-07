---
id: REQ-004-decisoes
tipo: decisao
status: CONCLUIDA
req: REQ-004
criado: "2026-12-07"
tags:
  - req/004
  - tipo/decisao
---

# Decisões Consolidadas — REQ-004

> Demanda: [[docs/plans/REQ-004|REQ-004]].
> Consolidação (Fase 11) das decisões do HANDOFF-001. Decision IDs de evolução do
> framework registrados em [[pua/framework/decisoes/INDEX|decisões de evolução]].

## Decisões da Skill (ARQ-XXX)

| ID | Decisão | CA | Decision ID de evolução | Status |
| --- | --- | --- | --- | --- |
| ARQ-001 | Mapa de caminhos canônico + runtime unificado em `.ai/docs/runtime/` | CA-002 | [[pua/framework/decisoes/PROTOCOL-decision-043|PROTOCOL-DECISION-043]] | APROVADA |
| ARQ-002 | Catálogo único de Skills (`skills/INDEX.md`) + gate `check-skill-catalog.ps1` | CA-001 | [[pua/framework/decisoes/PROTOCOL-decision-043|PROTOCOL-DECISION-043]] | APROVADA |
| ARQ-003 | Perfil tecnológico + gates adaptativos | CA-003 | [[pua/framework/decisoes/PROTOCOL-decision-043|PROTOCOL-DECISION-043]] | APROVADA |
| ARQ-004 | Grafo padrão do pipeline frontend | CA-004 | [[pua/framework/decisoes/PROTOCOL-decision-044|PROTOCOL-DECISION-044]] | APROVADA |
| ARQ-005 | Derivados convertidos em delta | CA-005 | [[pua/framework/decisoes/PROTOCOL-decision-045|PROTOCOL-DECISION-045]] | APROVADA |
| ARQ-006 | Onboarding "PUA em 1 página" | CA-006 | [[pua/framework/decisoes/PROTOCOL-decision-046|PROTOCOL-DECISION-046]] | APROVADA |
| ARQ-007 | `AGENTS.md` na raiz | CA-007 | [[pua/framework/decisoes/PROTOCOL-decision-046|PROTOCOL-DECISION-046]] | APROVADA |
| ARQ-008 | Versão única + frontmatter do vault | CA-008 | [[pua/framework/decisoes/PROTOCOL-decision-047|PROTOCOL-DECISION-047]] | APROVADA |
| ARQ-009 | `REFERENCIAS_EXTERNAS` no template de plano | CA-009 | [[pua/framework/decisoes/PROTOCOL-decision-048|PROTOCOL-DECISION-048]] | APROVADA |

## Contratos

| ID | Contrato | Status |
| --- | --- | --- |
| CONTRACT-001 | Gates executáveis: `check-all.ps1` aciona todos os gates (incl. `check-skill-catalog.ps1`); gates backend condicionais ao perfil tecnológico | APROVADO |

## Conflitos

| ID | Assunto | Resolução | Status |
| --- | --- | --- | --- |
| CONFLICT-001 | Runtime em `.ai/docs/runtime/` (canônico) vs `.ai/runtime/` (script) | Prevalece o canônico; script corrigido (ARQ-001) | RESOLVIDO |
