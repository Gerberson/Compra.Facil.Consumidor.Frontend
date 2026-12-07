---
id: canonicidade
tipo: protocolo
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/protocolo
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Canonicidade do Framework

> Define **qual documento governa cada assunto** e **quais documentos são derivados**.
>
> Problema que este documento resolve (PROTOCOL-DECISION-027): o mesmo fluxo e as
> mesmas regras estavam definidos em 8 arquivos (`protocolo.md`, `workflow.md`,
> `execucao-final.md`, `runbook.md`, `orquestrador.md`, `pipeline-orquestrador.md`,
> `orquestracao-skills.md`, `mapa-especialidades.md`), com pequenas variações de
> redação. Isso criava risco de divergência e exigia do agente ler tudo para
> saber o que valia.

---

# 1. Hierarquia de autoridade

Quando dois documentos discordarem, prevalece o **canônico** da tabela da
seção 3. Se dois canônicos discordarem, prevalece `.ai/pua/protocol/protocolo.md`
(secao 2 do protocolo: *"Autoridade canônica: este documento"*).

```text
1. protocol/protocolo.md      — PRINCÍPIOS (autoridade máxima)
2. documento canônico do assunto (seção 3)
3. documento derivado (seção 4)  — resumo, exemplo ou delta
4. memória do projeto (KNW)       — conhecimento acumulado
5. código existente               — comportamento observado
```

---

# 2. Regra de leitura mínima

Para executar uma etapa do pipeline, o agente lê **apenas**:

- o canônico do assunto (1 ou 2 documentos), e
- o `SKILL.md` da especialidade acionada (quando for Skill).

Ele **não** precisa ler os derivados — eles existem para consulta pontual,
não para fundamentar decisão. Ver `protocol/entrada.md` secao 8 (contexto mínimo) e
`agents/controle-contexto.md` secao 16.

---

# 3. Documentos canônicos

| Assunto | Documento canônico | Linhas |
|---|---|---|
| Princípios, hierarquia de fontes, vocabulário, responsabilidades, definição de Pronto | `protocol/protocolo.md` | 543 |
| Fases do pipeline (Fase 1..27), fast-path, gates, pacote, handoff check, validação | `protocol/execucao-final.md` | 1.277 |
| Estados da demanda, transições, tokens de saída | `protocol/estados.md` | 338 |
| Execução de Skill (ciclo, entrada, decisão, contrato, regra, handoff) | `protocol/skills.md` | 769 |
| Formato de Handoff entre agentes | `protocol/handoff.md` | 1.053 |
| Permissões, matriz, isolamento, segurança | `protocol/permissoes.md` | 633 |
| Bloco de entrada de agente + intake obrigatório | `protocol/entrada.md` | 262 |
| Regras universais dos agentes (REGRA-001..040) | `protocol/regras.md` | 411 |
| Controle de ciclos (MAX_CICLOS, correção localizada) | `protocol/ciclos.md` | 120 |
| Eventos (schema, tipos, append-only) | `protocol/eventos.md` | 372 |
| Execucao de agente (estados de execucao, retry, idempotencia, persistencia) | `protocol/execucao-agente.md` | 248 |
| Governança de decisões (ciclo de vida, supersessão) | `protocol/decisoes.md` | 188 |
| Níveis de modelo e escalonamento | `protocol/modelos.md` | 142 |
| Comunicação entre agentes (tipos de mensagem, matriz) | `protocol/comunicacao-agentes.md` | 724 |
| **Catálogo de agentes e Skills** (autoridade, prefixos, pesos) | `agents/catalogo-agentes.md` | 1.718 |
| **Roteamento de especialistas** (matriz de roteamento, grafos padrão, paralelismo e sequência) | `agents/roteamento-especialistas.md` | 786 |
| **Responsabilidades por papel** (quem pode fazer o quê, limites, comunicação, rotas de correção) | `agents/matriz-responsabilidades.md` | 178 |
| Canonicidade do framework (qual documento governa cada assunto) | `protocol/canonicidade.md` | 165 |
| **Mapa de caminhos do vault** (raízes de conteúdo, autor de escrita, caminhos legados) | `protocol/caminhos.md` | 120 |
| **Perfil tecnológico** (declaração de equivalente de gates por projeto) | `framework/perfil-tecnologico.md` | 110 |
| Convenção do vault Obsidian (frontmatter, wikilinks, tags, MOCs) | `framework/vault-obsidian.md` | 390 |
| Falhas (estados de falha, fluxos de recuperacao) | `protocol/falhas.md` | 250 |
| Retry (politica de retry por etapa) | `protocol/retry.md` | 150 |
| Saida (formatos de saida entre agentes) | `protocol/saida.md` | 200 |
| **Seleção de especialistas** (matriz, gatilhos, não-seleção) | `agents/regras-selecao-especialistas.md` | 1.816 |
| Comportamento do Orquestrador | `agents/orquestrador.md` | 2.255 |
| Comportamento do Implementador | `agents/implementador.md` | 1.062 |
| Comportamento do Validador | `agents/validador.md` | 1.493 |
| Descoberta do projeto (KNW-first) | `agents/descoberta-projeto.md` | 621 |
| Controle de contexto | `agents/controle-contexto.md` | 515 |
| Memória de projeto (promoção de KNW) | `agents/memoria-projeto.md` | 533 |
| Comportamento de cada Skill | `skills/especialista-<skill>/SKILL.md` (9 Skills) | 774–1.288 |
| Evolução do framework | `framework/evolucao.md` | 1.497 |

---

# 4. Documentos derivados (NÃO governam)

Derivados resumem, ilustram ou registram. Em divergência com o canônico,
**prevalece o canônico**. Derivados não podem criar regra nova.

| Documento derivado | Derivado de | Natureza |
|---|---|---|
| `protocol/workflow.md` | `protocol/execucao-final.md` | Narra o fluxo por estados. **Redundante** — quando reescrito, converte-se em índice do canônico. |
| `agents/pipeline-orquestrador.md` | `protocol/execucao-final.md` | **Redundante** — 50 etapas que reimplementam as 27 fases. Quando reescrito, converte-se em delta (apenas o que o canônico não cobre). |
| `agents/orquestracao-skills.md` | `agents/regras-selecao-especialistas.md` | **Redundante** — grafos e exemplos de seleção. Quando reescrito, converte-se em **catálogo de exemplos** (sem regra nova). |
| `agents/mapa-especialidades.md` | `agents/catalogo-agentes.md` | **Redundante** — mapa por especialidade. Quando reescrito, converte-se em tabela de responsabilidades por especialidade. |
| `agents/matriz-permissoes.md` | `protocol/permissoes.md` | Matriz por agente. |
| `agents/controle-qualidade.md` | `protocol/protocolo.md` + `protocol/execucao-final.md` | Papel de Controle de Qualidade. |
| `agents/observabilidade.md` | `protocol/eventos.md` | Observabilidade e linha do tempo. |
| `agents/governanca-decisoes.md` | `protocol/decisoes.md` | Governança aplicada. |
| `agents/politica-modelos.md` | `protocol/modelos.md` | Política de modelos por agente. |
| gents/executor-agente.md | `protocol/execucao-agente.md` | Execução de agente. |
| `agents/_contrato-especialista.md` | `protocol/skills.md` | Contrato de especialista. |
| `agents/pacote-implementacao.md` | `protocol/execucao-final.md` | Pacote de Implementação. |
| `agents/registro-agentes.md` | `agents/catalogo-agentes.md` | Registro de agentes. |

---

| `agents/executor-agente.md` | `protocol/execucao-agente.md` | Execucao de agente. |
### 4.1 Visao geral e indice (sem canonico de origem unico)

| Documento | Natureza |
|---|---|
| `framework/README-framework.md` | Visao geral do framework e indice de leitura. |
| `framework/runbook.md` | Sumario operacional de 15 passos (derivado de varios canonicos). |
| `framework/onboarding.md` | "PUA em 1 pagina": resumo operacional de entrada (PROTOCOL-DECISION-046). |
| `framework/evolucao.md` | Protocolo de evolucao + indice das decisoes (historico, nao deriva de um canonico). |

# 5. Documentos redundantes — conversão concluída

> **Estado: CONCLUÍDA** (PROTOCOL-DECISION-045, REQ-004 / ARQ-005). Os quatro
> documentos abaixo são **deltas**: contêm apenas o que o canônico não cobre e
> nenhum cria regra nova. Divergência entre delta e canônico é bug, não ambiguidade.

| Documento | Estado | Linhas | O que contém |
|---|---|---|---|
| `agents/pipeline-orquestrador.md` | delta | 193 | Correspondência etapa → fase canônica; ponteiros. |
| `agents/orquestracao-skills.md` | delta | 251 | 6 exemplos worked de grafo de execução (inclui feature frontend). |
| `agents/mapa-especialidades.md` | delta | 78 | Tabela de responsabilidades por especialidade (12 Skills). |
| `protocol/workflow.md` | delta | 120 | Índice por estado → fase canônica; fluxos de desvio. |

A regra da conversão vale permanentemente: **nenhuma linha nova pode criar
regra**. Se o delta precisar criar regra, ela vai para o canônico.

---

# 6. Consequências práticas

1. **Contexto do Orquestrador** deixa de exigir ~7.900 linhas. Leitura mínima:
   `protocolo.md` (543) + `execucao-final.md` (1.277) + `skills.md` (769) +
   `handoff.md` (1.053) + `estados.md` (338) + `permissoes.md` (633) ≈ **4.613**.
   Com `orquestrador.md` (2.255) = **6.868** — e `orquestrador.md` só quando a
   demanda exigir.

2. **Derivados consultáveis porlink.** O agente que precisar do exemplo de
   grafo lê `orquestracao-skills.md`; não precisa re-derivar a regra de seleção.

3. **Divergência detectável.** Com canônico declarado, uma inconsistência entre
   derivado e canônico é um **bug**, não uma ambiguidade. O `check-vault.ps1`
   pode verificar essa consistência no futuro (PROTOCOL-DECISION-029).

---

# 7. Nota sobre divergência de vocabulário

A secao 2.4.2 de `protocol/protocolo.md` define o vocabulário canônico
(estados PT/feminino, tokens PT/masculino, tipos de mensagem EN). Documentos
derivados **não** podem introduzir vocabulário novo. Ao converter um derivado
em delta, qualquer termo novo deve ser elevado a decisão no canônico antes.

---

# Navegação

- [[protocolo|Protocolo Universal de Agentes]]
- [[INDEX|Vault]]
- [[pua/framework/runbook|Runbook]]
- [[pua/agents/catalogo-agentes|Catálogo de agentes e Skills]]
- [[pua/protocol/execucao-final|Protocolo Final de Execução de Demandas]]



