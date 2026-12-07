---
id: "HANDOFF-001"
tipo: handoff
status: "CONCLUIDO"
req: REQ-004
origem: "ARQ"
tentativa: "1"
criado: "2026-12-07"
tags:
  - req/004
  - tipo/handoff
  - skill/arq
---

# HANDOFF

> Demanda: [[docs/plans/REQ-004|REQ-004]].

## Identificação

REQ_ID: REQ-004
REQUEST_ID: REQ-004-R2
SKILL: especialista-arquitetura-modular
TIPO: DECISAO
STATUS: CONCLUIDO

MODELO_NIVEL: INTERMEDIARIO
TENTATIVA: 1
STATUS: CONCLUIDO

## SKILL.md de origem

SKILL_MD_REVISADA: true
SKILL_MD_PATH: .ai/pua/skills/especialista-arquitetura-modular/SKILL.md
SKILL_MD_VERSAO: 2.0.0

## Padrões aplicados da SKILL.md

PADROES_APLICADOS: NAO_APLICAVEL — a SKILL.md de `especialista-arquitetura-modular`
não cataloga IDs de padrão (diferente de TEST/CLEAN/SOLID/DESIGN); seus critérios
aplicáveis são os princípios de coesão/acoplamento (seção "Princípios de
arquitetura modular"), citados individualmente em cada decisão.

## Objetivo concluído

Definir a estrutura arquitetural da evolução do framework PUA: módulos (vault),
fronteiras, direção de dependências, contratos internos e regras de coesão para os
9 itens de melhoria aprovados em REQ-004.

## Artefatos produzidos

- Este Handoff (decisões ARQ-001..ARQ-009).

## Decisões relevantes

### ARQ-001 — Mapa de caminhos canônico (CA-002)

ID: ARQ-001
PADRAO_ORIGEM: N/A (princípio de fronteira de módulo)
DECISAO: Criar `.ai/pua/protocol/caminhos.md` como único documento que declara
cada caminho do vault (conteúdo, autor de escrita, leitores). Corrigir as
referências legadas `.ai/protocol/*` e `.ai/artifacts/*` nas SKILLs de frontend.
Unificar a raiz de runtime em `.ai/docs/runtime/` (prevalece o canônico
`runbook.md`/`protocolo.md`), corrigindo `check-runtime.ps1` e criando
`.ai/docs/runtime/events/README-events.md` com o enum canônico de tipos.
JUSTIFICATIVA: três convenções de caminho convivem (evidência em
`REQ-004-descoberta.md`); um agente não consegue saber onde persistir sem perguntar.
EVIDENCIA: grep em SKILLs de frontend; `check-runtime.ps1` "Raiz: .ai\runtime";
"Tipos no enum canonico: 0".
IMPACTO: base para os itens 1, 3 e 9; remove o CONFLICT-001 do plano.
DEPENDENCIAS: nenhuma.
RISCOS: gates apontando para raiz antiga — mitigado por não existir `.ai/runtime/`.
Módulos afetados: `protocol/` (novo doc), `scripts/`, `skills/*/SKILL.md`.

### ARQ-002 — Catálogo único de Skills (CA-001)

ID: ARQ-002
PADRAO_ORIGEM: N/A (princípio de coesão: uma responsabilidade por módulo)
DECISAO: `skills/INDEX.md` torna-se o catálogo único (12 skills + template, com ID,
prefixo, versão e link). `runbook.md` secao 5 e `catalogo-agentes.md` passam a citar o
índice. Novo gate `check-skill-catalog.ps1` cobre toda pasta `skills/*/SKILL.md` e é
acionado por `check-all.ps1`.
JUSTIFICATIVA: lista duplicada em 3 lugares já divergiu (9 vs 12 skills).
EVIDENCIA: `skills/INDEX.md` vs conteúdo de `skills/`; grep 0 ocorrências de
ARQFE/IMPFE/VALFE em `agents/`.
IMPACTO: impedimento estrutural para novas Skills; zero ambiguidade de catálogo.
DEPENDENCIAS: ARQ-001 (caminho canônico do índice).
RISCOS: gate rígido atrasar criação de Skill — aceitável; é o objetivo.

### ARQ-003 — Perfil tecnológico e gates adaptativos (CA-003)

ID: ARQ-003
PADRAO_ORIGEM: N/A (princípio de fronteira: contrato interno entre framework e projeto)
DECISAO: Criar `.ai/pua/framework/perfil-tecnologico.md` como contrato de
declaração por projeto (smoke test, testes, migrations, OpenAPI, estrutura de
arquivos → equivalente concreto). `runbook.md` e `execucao-final.md` passam a
referenciar o perfil em vez de exigir `dotnet` nominalmente; gates backend-cênt
ricos ficam condicionais conforme o perfil.
JUSTIFICATIVA: framework é portátil e independente de ferramenta (protocolo.md secao 1),
mas os gates atuais são .NET implícitos.
EVIDENCIA: `execucao-final.md` Fase 15/26.5 (`dotnet ef`, `/openapi/v1.json`);
`runbook.md` secao 10–12; `check-type-file-match.ps1` (regra C#).
IMPACTO: permite executar o pipeline em frontend sem falsa pendência.
DEPENDENCIAS: ARQ-001.
RISCOS: enfraquecer gates — mitigado por exigir declaração obrigatória do perfil.

### ARQ-004 — Grafo padrão do pipeline frontend (CA-004)

ID: ARQ-004
PADRAO_ORIGEM: N/A (princípio de dependência entre módulos)
DECISAO: Registrar em `roteamento-especialistas.md` (canônico de grafos) o grafo
padrão `ARQFE → IMPFE → IMPLEMENTADOR → VALFE → VALIDADOR`, com encaixe nas
Fases 9/15/17 e dependência explícita (IMPFE após ARQFE; VALFE após IMPLEMENTADOR).
JUSTIFICATIVA: o encadeamento só existia dentro das SKILLs; o PUA não modelava a
etapa de planejamento de implementação.
EVIDENCIA: seções "Alimenta"/"Pode executar em paralelo" das 3 SKILLs de frontend.
IMPACTO: seleção de Skills determinística para demandas de frontend.
DEPENDENCIAS: ARQ-002.
RISCOS: nenhum relevante.

### ARQ-005 — Derivados convertidos em delta (CA-005)

ID: ARQ-005
PADRAO_ORIGEM: N/A (PROTOCOL-DECISION-027)
DECISAO: Converter `workflow.md`, `pipeline-orquestrador.md`,
`orquestracao-skills.md` e `mapa-especialidades.md` estritamente em deltas
(exemplos operacionais e ponteiros), sem criar regra; atualizar
`canonicidade.md` secao 5 ao estado final.
JUSTIFICATIVA: redundância com canônicos obriga leitura ampla para saber o que vale.
EVIDENCIA: `canonicidade.md` secao 5 (conversão pendente); `mapa-especialidades.md`
17,1 KB reimplementando `catalogo-agentes.md`.
IMPACTO: leitura mínima do orquestrador reduzida; divergência vira bug detectável.
DEPENDENCIAS: ARQ-002, ARQ-004 (para os ponteiros corretos).
RISCOS: perda de informação útil — mitigado por preservar exemplos e linkar o canônico.

### ARQ-006 — Onboarding "PUA em 1 página" (CA-006)

ID: ARQ-006
PADRAO_ORIGEM: N/A (princípio de coesão documental)
DECISAO: Criar `.ai/pua/framework/onboarding.md` com vocabulário (classes de
tokens), papéis/permissões, máquina de estados, inventário de artefatos,
Definição de Pronto e ordem de leitura.
JUSTIFICATIVA: o conhecimento de entrada está disperso em 6+ arquivos; foi a causa
direta das dúvidas de aprendizagem.
EVIDENCIA: relato do usuário + descoberta (itens 1–9).
IMPACTO: próxima aprendizagem começa por um único documento.
DEPENDENCIAS: ARQ-001 (caminhos), ARQ-003 (perfil).
RISCOS: duplicar regra — mitigado por o onboarding ser derivado (ponteiro aos canônicos).

### ARQ-007 — AGENTS.md na raiz (CA-007)

ID: ARQ-007
PADRAO_ORIGEM: N/A
DECISAO: Criar `AGENTS.md` na raiz (~20 linhas) apontando para o onboarding, o
runbook e o mapa de caminhos; registrar a navegação no INDEX do framework.
JUSTIFICATIVA: o changelog do `protocolo.md` já afirma a referência; o arquivo não existe.
EVIDENCIA: listagem da raiz do repositório (sem AGENTS.md/README.md).
IMPACTO: descoberta do protocolo em 1 leitura por qualquer agente.
DEPENDENCIAS: ARQ-006.
RISCOS: nenhum.

### ARQ-008 — Versão única e frontmatter do vault (CA-008)

ID: ARQ-008
PADRAO_ORIGEM: N/A
DECISAO: Alinhar a versão declarada de `protocolo.md` ao changelog (1.0.1) e
adicionar frontmatter válido do vault às 3 SKILLs de frontend.
JUSTIFICATIVA: `check-vault.ps1` reprova o vault inteiro por 3 arquivos.
EVIDENCIA: baseline `check-all.ps1` → FAIL (147 PASS / 3 FAIL).
IMPACTO: gate do vault PASS; registro de versão confiável.
DEPENDENCIAS: nenhuma.
RISCOS: nenhum.

### ARQ-009 — REFERENCIAS_EXTERNAS no template de plano (CA-009)

ID: ARQ-009
PADRAO_ORIGEM: N/A
DECISAO: Adicionar a seção `REFERENCIAS_EXTERNAS` em `templates/plano-demanda.md`
exigindo origem declarada (caminho/repo/status de existência) para todo artefato
citado fora do repositório.
JUSTIFICATIVA: demanda real citou contratos `REQ-003` inexistentes; a ausência só
foi detectada por leitura manual.
EVIDENCIA: `ignore/Comentarios.md` vs `docs/` (sem REQ-003).
IMPACTO: ausência detectável já na Fase 1.
DEPENDENCIAS: ARQ-001.
RISCOS: nenhum.

## Contratos relevantes

CONTRACT-001 (plano REQ-004): gates executáveis — `check-all.ps1` aciona todos os
gates, incluindo `check-skill-catalog.ps1`; gates de backend condicionais ao perfil.

## Restrições

- Nenhuma linha nova pode criar regra fora de decision ID.
- Framework portátil não recebe artefatos de demanda.
- Gates existentes não podem perder cobertura.

## Dependências

- ARQ-001 executa antes (etapa 1 da implementação).

## Pendências

- Nenhuma.

## Dúvidas

- Nenhuma.

## Conflitos

- CONFLICT-001 (plano REQ-004) — resolvido por ARQ-001: prevalece
  `.ai/docs/runtime/` (canônico); script corrigido.

## Bloqueios

- Nenhum.

## Próxima ação

ORQUESTRADOR consolida, verifica prontidão e emite o Pacote de Implementação
para o IMPLEMENTADOR.

## Critério para iniciar a próxima etapa

Handoff completo (campos SKILL_MD_* presentes, decisões com PADRAO_ORIGEM,
sem bloqueios críticos) e CONFLICT-001 resolvido.
