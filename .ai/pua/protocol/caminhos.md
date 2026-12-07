---
id: caminhos
tipo: protocolo
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/protocolo
  - escopo/framework
---

> Referência do framework · Protocolo: [[pua/protocol/protocolo|Protocolo]] · Índice: [[pua/protocol/INDEX|INDEX]]

# Mapa de Caminhos do Vault

> **DOCUMENTO CANÔNICO** (canonicidade: [[pua/protocol/canonicidade|Canonicidade]]).
> Fonte única de verdade sobre **onde vive cada conteúdo**, quem escreve e quem lê.
> Qualquer documento que cite um caminho deve citar este mapa, não redefinir caminhos.
> Decisão: PROTOCOL-DECISION-043.

---

## 1. Princípio

Existem três raízes de conteúdo e apenas três:

| Raiz | Conteúdo | Portabilidade |
| --- | --- | --- |
| `.ai/pua/` | Framework (protocolos, agentes, skills, templates, scripts) | Portátil — copia-se para outro projeto sem levar artefatos de demanda |
| `.ai/docs/` | Artefatos de demanda e runtime do vault | Não portátil — pertence ao projeto |
| `docs/` | Documentação do produto (protótipos, design system, contratos de backend, relatórios) | Não portátil — pertence ao produto |

**Regra:** nenhuma outra raiz de conteúdo é válida. Caminhos citados fora desta
tabela são erro de referência.

---

## 2. Tabela canônica de caminhos

| Caminho | Conteúdo | Escreve | Lê |
| --- | --- | --- | --- |
| `.ai/pua/protocol/` | Normas canônicas do protocolo | Evolução do framework (decision ID) | Todos os agentes |
| `.ai/pua/agents/` | Comportamento de papéis, roteamento, catálogo | Evolução do framework | Orquestrador |
| `.ai/pua/skills/<skill>/SKILL.md` | Contrato canônico de cada Skill | Evolução do framework | A própria Skill (obrigatório antes de decidir) |
| `.ai/pua/skills/INDEX.md` | **Catálogo único de Skills** | Evolução do framework | Orquestrador (seleção) |
| `.ai/pua/framework/` | Operação: runbook, onboarding, perfil tecnológico, evolução, decisões | Evolução do framework | Todos os agentes |
| `.ai/pua/framework/decisoes/` | Decision IDs de evolução (`PROTOCOL-`/`ORCH-`/`SKILL-DECISION-`) | Evolução do framework | Todos os agentes |
| `.ai/pua/templates/` | Modelos de artefatos | Evolução do framework | Agentes que produzem artefatos |
| `.ai/pua/scripts/` | Gates executáveis | Evolução do framework | Implementador/Validador (execução) |
| `.ai/docs/plans/` | Planos `REQ-XXX.md` e relatórios `REQ-XXX-relatorio.md` | Orquestrador | Todos os agentes |
| `.ai/docs/artifacts/analises/` | Descoberta e análises | Orquestrador/Especialistas | Todos os agentes |
| `.ai/docs/artifacts/decisoes/` | Decisões de demanda (`ARQFE-`, `IMPFE-`, `VALFE-`, `ARQ-`, ...) | Skills | Orquestrador/Implementador/Validador |
| `.ai/docs/artifacts/contratos/` | Contratos por demanda | Skills/Orquestrador | Implementador/Validador |
| `.ai/docs/artifacts/implementacao/` | Pacotes `REQ-XXX-IMP-NNN.md` | Orquestrador | Implementador |
| `.ai/docs/artifacts/validacao/` | Relatórios de validação e cobertura | Validador | Orquestrador |
| `.ai/docs/artifacts/projeto/` | Memória do projeto (`KNW-XXX`, `indice.md`, `perfil-tecnologico.md`) | Orquestrador (Fase 26) | Todos os agentes (KNW primeiro) |
| `.ai/docs/handoffs/REQ-XXX/` | Handoffs `HANDOFF-NNN-<SKILL>-to-<DESTINO>.md` | Todo agente ao concluir | Destinatário |
| `.ai/docs/runtime/events/` | Eventos `REQ-XXX.md` (append-only) + `README-events.md` (enum de tipos) | Todo agente | Validador/Orquestrador |
| `.ai/docs/runtime/queue/` | Filas `REQ-XXX-queue.md` | Orquestrador | Todos os agentes |
| `docs/` | Documentação do produto | Demanda de produto | Skills (contexto) |
| `AGENTS.md` (raiz) | Ponto de entrada de qualquer agente | Evolução do framework | Todo agente ao iniciar |

---

## 3. Runtime — raiz única

A raiz de runtime é **`.ai/docs/runtime/`** (eventos + fila). Os gates
(`check-runtime.ps1`) validam exatamente esta raiz. `README-events.md` em
`.ai/docs/runtime/events/` declara o enum canônico de tipos de evento consumido
pelo gate.

---

## 4. Caminhos legados proibidos

| Caminho legado | Substituído por |
| --- | --- |
| `.ai/protocol/*` | `.ai/pua/protocol/*` |
| `.ai/artifacts/*` | `.ai/docs/artifacts/*` |
| `.ai/handoffs/*` | `.ai/docs/handoffs/*` |
| `.ai/runtime/*` | `.ai/docs/runtime/*` |
| `skills/` (raiz do repositório) | `.ai/pua/skills/` |

Referência a caminho legado é **bug de referência**: corrigir no documento ou
reportar ao Orquestrador. Nunca criar a pasta legada.

---

## 5. Regras de escrita

1. Framework (`.ai/pua/`) só é alterado por demanda de evolução com decision ID.
2. Artefatos de demanda nunca são gravados em `.ai/pua/`.
3. Eventos são append-only.
4. Toda pasta nova deve ser registrada nesta tabela no mesmo commit.
5. Demandas não documentadas em `docs/plans/` não existem para o protocolo.

---

## Navegação

- [[pua/protocol/canonicidade|Canonicidade]]
- [[pua/framework/onboarding|Onboarding]]
- [[pua/framework/runbook|Runbook]]
