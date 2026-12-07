---
id: evolucao
tipo: framework
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/framework
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Protocolo de Evolução do Framework

> Documento conceitual. Para a definição canônica, consulte `.ai/pua/protocol/protocolo.md`.
> Em divergência, prevalece `.ai/pua/protocol/protocolo.md`.

## Objetivo

Definir como o framework pode ser modificado sem comprometer seus princípios fundamentais.

---

# 1. ANTES DE ALTERAR

Todo pedido de alteração deve responder:

```text
Qual problema foi observado?

Qual evidência comprova o problema?

Onde o problema ocorre?

É um problema do framework ou de uma demanda específica?

O mecanismo atual já possui solução?

Qual é a menor mudança capaz de resolver?
```

---

# 2. CLASSIFICAÇÃO DA MUDANÇA

Classificar a mudança como:

```text
SKILL
ORQUESTRAÇÃO
PROTOCOLO
HANDOFF
CONTEXTO
MEMÓRIA
RUNTIME
MODELOS
VALIDAÇÃO
GOVERNANÇA
DOCUMENTAÇÃO
```

---

# 3. PRINCÍPIO DA MENOR MUDANÇA

Sempre preferir:

```text
corrigir regra existente
```

antes de:

```text
criar novo mecanismo
```

Preferir:

```text
expandir Skill existente
```

antes de:

```text
criar nova Skill
```

Preferir:

```text
ajustar seleção
```

antes de:

```text
alterar toda a orquestração
```

---

# 4. CRIAÇÃO DE NOVA SKILL

Uma nova Skill exige justificativa.

Registrar:

```text
SKILL-DECISION-XXX

Problema:
Responsabilidade:
Por que Skills existentes não são suficientes:
Nova responsabilidade:
Benefício:
Impacto:
```

---

# 5. ALTERAÇÃO DO ORQUESTRADOR

Toda alteração deve informar:

```text
ORCH-DECISION-XXX

Problema:
Comportamento atual:
Comportamento desejado:
Causa:
Alteração:
Impactos:
Testes necessários:
```

---

# 6. ALTERAÇÃO DE PROTOCOLO

Registrar:

```text
PROTOCOL-DECISION-XXX

Protocolo:
Problema:
Campo/regra atual:
Nova regra:
Compatibilidade:
Impacto:
```

---

# 7. VALIDAÇÃO DA MUDANÇA

Toda mudança estrutural no framework deve ser validada com:

```text
caso que originou a mudança
+
caso semelhante
+
caso não relacionado
```

O objetivo é verificar:

```text
corrigiu o problema?
não quebrou comportamento existente?
não criou complexidade desnecessária?
```

---

# 8. DOCUMENTAÇÃO

Quando o comportamento do framework mudar:

```text
atualizar README.md (raiz)
```

Quando uma regra específica mudar:

```text
atualizar o documento responsável pela regra
```

Exemplos de documentos responsáveis:

- `.ai/pua/protocol/protocolo.md` — regras do protocolo.
- `.ai/pua/protocol/estados.md` — estados da demanda.
- `.ai/pua/agents/orquestrador.md` — comportamento do Orquestrador.
- `.ai/pua/skills/<skill>/SKILL.md` — comportamento de uma Skill específica.

A documentação nunca deve ficar deliberadamente diferente do comportamento real.

---

# 9. CRITÉRIO DE ACEITAÇÃO

Uma evolução está concluída quando:

* problema identificado;
* evidência registrada;
* mudança implementada;
* testes realizados;
* regressões avaliadas;
* documentação atualizada;
* decisão registrada.

---

# 10. PREFIXOS DE ID PARA EVOLUÇÃO DO FRAMEWORK

Decisões de evolução do framework usam prefixos próprios, distintos dos usados
em decisões de demanda:

- `SKILL-DECISION-XXX` — evolução de uma Skill (responsabilidade, escopo, regras).
- `ORCH-DECISION-XXX` — alteração no comportamento do Orquestrador.
- `PROTOCOL-DECISION-XXX` — alteração no protocolo ou nos estados canônicos.

Estes prefixos **não** participam da cadeia de rastreabilidade de demanda
(`REQ → CA → DDD-001 → … → VAL-001`). Eles coexistem com `DEC-XXX` (decisões
de demanda) e `DDD-001` (decisões de Skill em demanda) como um namespace
separado para evolução do framework.

Quando uma decisão de evolução afetar o comportamento de demandas futuras,
registrar a mudança e referenciar o ID da decisão na documentação alterada.

---


## Registro de decisoes de evolucao

> Cada decisao de evolucao vive em uma nota propria em
> [[pua/framework/decisoes/INDEX|framework/decisoes/]]. Consulte o indice por
> assunto; nao por leitura sequencial.

| ID | Titulo | Nota |
|---|---|---|
| `ORCH-DECISION-001` | Intake padronizado de demanda | [[pua/framework/decisoes/ORCH-decision-001|ORCH-DECISION-001]] |
| `ORCH-DECISION-002` | Memória sincronizada com revisões de decisão | [[pua/framework/decisoes/ORCH-decision-002|ORCH-DECISION-002]] |
| `ORCH-DECISION-003` | Execução dos papéis por instâncias isoladas | [[pua/framework/decisoes/ORCH-decision-003|ORCH-DECISION-003]] |
| `ORCH-DECISION-006` | Atualização de índices MOC e hub no encerramento | [[pua/framework/decisoes/ORCH-decision-006|ORCH-DECISION-006]] |
| `ORCH-DECISION-007` | Contexto por notas filtradas | [[pua/framework/decisoes/ORCH-decision-007|ORCH-DECISION-007]] |
| `ORCH-DECISION-008` | Demandas relacionadas por tag | [[pua/framework/decisoes/ORCH-decision-008|ORCH-DECISION-008]] |
| `PROTOCOL-DECISION-001` | Smoke test de runtime obrigatório | [[pua/framework/decisoes/PROTOCOL-decision-001|PROTOCOL-DECISION-001]] |
| `PROTOCOL-DECISION-002` | Gate de sincronização de contratos | [[pua/framework/decisoes/PROTOCOL-decision-002|PROTOCOL-DECISION-002]] |
| `PROTOCOL-DECISION-003` | Checkpoint de separação de papéis na validação | [[pua/framework/decisoes/PROTOCOL-decision-003|PROTOCOL-DECISION-003]] |
| `PROTOCOL-DECISION-004` | Leitura obrigatória da SKILL.md pela Skill | [[pua/framework/decisoes/PROTOCOL-decision-004|PROTOCOL-DECISION-004]] |
| `PROTOCOL-DECISION-005` | Handoff com PADRÕES APLICADOS e metadados da SKILL.md | [[pua/framework/decisoes/PROTOCOL-decision-005|PROTOCOL-DECISION-005]] |
| `PROTOCOL-DECISION-006` | HANDOFF_CHECK_SKILL_MD automático do Orquestrador | [[pua/framework/decisoes/PROTOCOL-decision-006|PROTOCOL-DECISION-006]] |
| `PROTOCOL-DECISION-007` | Pacote de Implementação com padrões e caminhos de SKILL.md | [[pua/framework/decisoes/PROTOCOL-decision-007|PROTOCOL-DECISION-007]] |
| `PROTOCOL-DECISION-008` | Mapeamento padrão→implementação como artefato físico | [[pua/framework/decisoes/PROTOCOL-decision-008|PROTOCOL-DECISION-008]] |
| `PROTOCOL-DECISION-009` | Validador com conformidade SKILL.md | [[pua/framework/decisoes/PROTOCOL-decision-009|PROTOCOL-DECISION-009]] |
| `PROTOCOL-DECISION-010` | Handoffs organizados por demanda | [[pua/framework/decisoes/PROTOCOL-decision-010|PROTOCOL-DECISION-010]] |
| `PROTOCOL-DECISION-011` | Plano de Execução Detalhado | [[pua/framework/decisoes/PROTOCOL-decision-011|PROTOCOL-DECISION-011]] |
| `PROTOCOL-DECISION-012` | Endurecimento do gate do fast-path SIMPLES | [[pua/framework/decisoes/PROTOCOL-decision-012|PROTOCOL-DECISION-012]] |
| `PROTOCOL-DECISION-013` | Gate estrutural de contrato de API | [[pua/framework/decisoes/PROTOCOL-decision-013|PROTOCOL-DECISION-013]] |
| `PROTOCOL-DECISION-014` | Gate estrutural "um tipo por arquivo" | [[pua/framework/decisoes/PROTOCOL-decision-014|PROTOCOL-DECISION-014]] |
| `PROTOCOL-DECISION-015` | Gate "plano de execução × handoffs" | [[pua/framework/decisoes/PROTOCOL-decision-015|PROTOCOL-DECISION-015]] |
| `PROTOCOL-DECISION-017` | Gate de cobertura automatizado | [[pua/framework/decisoes/PROTOCOL-decision-017|PROTOCOL-DECISION-017]] |
| `PROTOCOL-DECISION-019` | Threshold de legado por repositório | [[pua/framework/decisoes/PROTOCOL-decision-019|PROTOCOL-DECISION-019]] |
| `PROTOCOL-DECISION-020` | Artefatos do PUA em formato Obsidian | [[pua/framework/decisoes/PROTOCOL-decision-020|PROTOCOL-DECISION-020]] |
| `PROTOCOL-DECISION-021` | Gate `check-vault.ps1` | [[pua/framework/decisoes/PROTOCOL-decision-021|PROTOCOL-DECISION-021]] |
| `PROTOCOL-DECISION-022` | KNW primeiro na descoberta | [[pua/framework/decisoes/PROTOCOL-decision-022|PROTOCOL-DECISION-022]] |
| `PROTOCOL-DECISION-023` | Backlinks bidirecionais + gate de KNW (O4/O6) | [[pua/framework/decisoes/PROTOCOL-decision-023|PROTOCOL-DECISION-023]] |
| `SKILL-DECISION-001` | Skill API .NET (APIDOTNET) | [[pua/framework/decisoes/SKILL-decision-001|SKILL-DECISION-001]] |
| `SKILL-DECISION-002` | Documentação Swagger/OpenAPI completa com exemplos (APIDOTNET) | [[pua/framework/decisoes/SKILL-decision-002|SKILL-DECISION-002]] |
| `SKILL-DECISION-003` | Unificação de API + APIDOTNET em especialista-api | [[pua/framework/decisoes/SKILL-decision-003|SKILL-DECISION-003]] |
| `SKILL-DECISION-004` | Substituição de SKL-CQRS por especialista-cqrs | [[pua/framework/decisoes/SKILL-decision-004|SKILL-DECISION-004]] |
| `SKILL-DECISION-005` | Substituição de SKL-DDD por especialista-ddd com Domain Notification | [[pua/framework/decisoes/SKILL-decision-005|SKILL-DECISION-005]] |
| `SKILL-DECISION-006` | Criação da Skill especialista-clean-code | [[pua/framework/decisoes/SKILL-decision-006|SKILL-DECISION-006]] |
| `SKILL-DECISION-007` | Substituição de SKL-INFRA por especialista-infraestrutura com boas práticas de banco de dados | [[pua/framework/decisoes/SKILL-decision-007|SKILL-DECISION-007]] |
| `SKILL-DECISION-008` | Unificação de ARQ + MOD em especialista-arquitetura-modular | [[pua/framework/decisoes/SKILL-decision-008|SKILL-DECISION-008]] |
| `SKILL-DECISION-009` | Unificação de TEST + TESTINT em especialista-testes | [[pua/framework/decisoes/SKILL-decision-009|SKILL-DECISION-009]] |
| `SKILL-DECISION-010` | Remoção de SOLID, Design Patterns e DOTNET do framework | [[pua/framework/decisoes/SKILL-decision-010|SKILL-DECISION-010]] |
| `SKILL-DECISION-011` | Recriação de SOLID como especialista-solid | [[pua/framework/decisoes/SKILL-decision-011|SKILL-DECISION-011]] |
| `SKILL-DECISION-012` | Recriação de Design Patterns como especialista-design-patterns | [[pua/framework/decisoes/SKILL-decision-012|SKILL-DECISION-012]] |
| `SKILL-DECISION-013` | especialista-api: padrões OpenAPI no .NET 10 | [[pua/framework/decisoes/SKILL-decision-013|SKILL-DECISION-013]] |
| `SKILL-DECISION-014` | Persistência de Value Objects com estado de validação | [[pua/framework/decisoes/SKILL-decision-014|SKILL-DECISION-014]] |
| `SKILL-DECISION-015` | Corpos de request sempre como DTO nomeado | [[pua/framework/decisoes/SKILL-decision-015|SKILL-DECISION-015]] |
| `SKILL-DECISION-016` | Smoke test de integração como critério de conclusão | [[pua/framework/decisoes/SKILL-decision-016|SKILL-DECISION-016]] |
| `SKILL-DECISION-017` | Padrões de implementação da especialista-api | [[pua/framework/decisoes/SKILL-decision-017|SKILL-DECISION-017]] |
| `SKILL-DECISION-018` | Padrões de implementação da especialista-ddd | [[pua/framework/decisoes/SKILL-decision-018|SKILL-DECISION-018]] |
| `SKILL-DECISION-019` | Padrões de implementação da especialista-cqrs | [[pua/framework/decisoes/SKILL-decision-019|SKILL-DECISION-019]] |
| `SKILL-DECISION-020` | Padrões de implementação da especialista-infraestrutura | [[pua/framework/decisoes/SKILL-decision-020|SKILL-DECISION-020]] |
| `SKILL-DECISION-021` | Padrões de implementação da especialista-testes | [[pua/framework/decisoes/SKILL-decision-021|SKILL-DECISION-021]] |
| `SKILL-DECISION-022` | Estrutura canônica de contrato de API na especialista-api | [[pua/framework/decisoes/SKILL-decision-022|SKILL-DECISION-022]] |
| `SKILL-DECISION-023` | Convenção "um tipo público por arquivo" | [[pua/framework/decisoes/SKILL-decision-023|SKILL-DECISION-023]] |

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/protocol/canonicidade|Canonicidade do framework]]
- [[INDEX|Vault]]



---

### PROTOCOL-DECISION-031 — Template de plano por classificacao da demanda

**Protocolo:** `protocol/execucao-final.md` (secao 9.1.1), `.ai/pua/templates/plano-demanda-fast.md` (novo).

**Problema:** O template do plano tinha 31 secoes e 807 linhas para **toda** demanda, inclusive as SIMPLES. O fast-path (secao 9.1) exige apenas as secoes 1-5 e 28, mas nao havia template correspondente — o Orquestrador preenchia 31 secoes mesmo no fast-path, com 4 secoes quase-vazias (18 Arquivos Alterados, 19 Implementacao, 20 Testes, 25 Ciclos) que sao preenchidas por agentes posteriores. O boilerplate dominava o artefato que deveria registrar decisoes.

**Nova regra:**
1. `.ai/pua/templates/plano-demanda-fast.md` (novo, 227 linhas, 17 secoes) - demandas SIMPLES que passam no gate de 8+1 criterios.
2. `.ai/pua/templates/plano-demanda.md` (807 linhas, 31 secoes) - demandas MEDIA e COMPLEXA.
3. A classificacao e registrada na secao 1 do plano. No fast-path, o plano **deve** listar os 8+1 criterios atendidos — a ausencia dessa lista e lacuna de rastreabilidade.
4. `PLANO-EXECUCAO.md` (PROTOCOL-DECISION-011) permanece como artefato procedural em ambos os casos. O plano de demanda nao substitui a sequencia.

**Compatibilidade:** Aditivo. Nenhuma demanda existente muda de template. O template completo permanece intacto.

**Impacto:** `pua/templates/plano-demanda-fast.md` (novo), `protocol/execucao-final.md` (secao 9.1.1), `plans/INDEX.md`.

---

### PROTOCOL-DECISION-032 — Metas de cobertura como artefato da demanda

**Protocolo:** `scripts/check-coverage.ps1`, `.ai/docs/artifacts/validacao/REQ-XXX-cobertura-metas.md` (novo), `templates/cobertura-metas.md` (novo).

**Problema:** O gate de cobertura usava **defaults globais** fixos (Domain 75/65, Application 75/60, WebAPI 70, Global 75). A fonte da verdade das metas de cada demanda era o Handoff de Testes — um artefato narrativo em tabela Markdown. Consequencia: quando a proxima demanda declarar metas diferentes, o gate nao as leria e reprovaria (ou aprovaria) contra o valor errado. Foi exatamente esse o bug ja corrigido em PROTOCOL-DECISION-025, e ele reapareceria por outro caminho.

**Evidencia:** `HANDOFF-006-TEST-to-ORQ.md` secao 6.4 (TEST-031) declara `Domain 75/65, Application 75/60, WebAPI 70, Infrastructure 55, Global 70`, enquanto a secao 6.1 mantem as metas historicas `90/85` e `80/70` — dois conjuntos de metas no mesmo artefato, distinguished apenas por rotulo.

**Campo/regra atual:** defaults hardcoded no script; o parametro `-Min*` permite sobrescrita manual, mas ninguem sabe o valor correto sem abrir o Handoff.

**Nova regra:**
1. Artefato dedicado `.ai/docs/artifacts/validacao/REQ-XXX-cobertura-metas.md` — **fonte da verdade** das metas da demanda. Schema estavel e tabelado, com colunas `Escopo | Linha | Branch | Classificacao`.
2. O gate le esse artefato e sobrepoe os defaults. Inferencia automatica: a partir do diretorio de medicao `.../validacao/REQ-XXX-coverage`, procura `REQ-XXX-cobertura-metas.md` e `REQ-XXX-coverage-metas.md`.
3. Parametros novos: `-MetasPath` (caminho explicito) e `-IgnorarMetas` (forca os defaults).
4. Sem o artefato, o gate usa os defaults globais — comportamento retrocompativel.
5. Template `templates/cobertura-metas.md` para a Skill de Testes produzir o artefato.

**Compatibilidade:** Aditivo. O REQ-001 foi normalizado (`REQ-001-cobertura-metas.md` criado a partir de TEST-031) e o gate continua PASS.

**Validacao (secao 7):**
- caso que originou: meta `Domain 95` no artefato => gate reprova com `meta 95%` (antes usaria 75%). Restaurado => PASS. ✅
- caso semelhante: REQ-001 com artefato de metas => PASS, 6 escopos conferidos. ✅
- caso nao relacionado: `check-all.ps1` => PASS. ✅

---

### PROTOCOL-DECISION-033 — Declaracao de origem dos documentos derivados

**Protocolo:** `scripts/check-derived-origin.ps1` (novo), `protocol/canonicidade.md`, `agents/*/SKILL.md` nao afetado.

**Problema:** PROTOCOL-DECISION-027 declarou quais documentos sao canonicos e quais sao derivados, mas nao ha como verificar se um derivado **depende** de qual canonico. Sem isso, um derivado pode divergir do canonico sem que nada detecte — a divergencia silenciosa e exatamente o risco que a canonicidade deveria fechar.

**Evidencia:** Teste real: injetar `"Toda demanda nova deve incluir um teste de performance"` em `agents/orquestracao-skills.md` (derivado) => `check-all.ps1` PASS. Nenhum gate detectou.

**Metodo 1 (descartado):** gate por palavra-chave (`## Regra`, `Deve`, `Nao deve`). Produz falso positivo em 4 derivados legitimos (`controle-qualidade`, `governanca-decisoes`, `pacote-implementacao`, `registro-agentes`) que realmente contem regras derivadas. Descartado por secao 1 do `evolucao.md` (nao criar mecanismo com falso positivo).

**Metodo 2 (adotado):** **declaracao explicita de origem.** Todo derivado declara `derivado_de: <canonico>` no frontmatter. O gate verifica que (a) a declaracao existe e (b) aponta para um documento que existe **e** e declarado como canonico na canonicidade.

**Nova regra:**
1. Campo `derivado_de:` no frontmatter de todo documento derivado (13 documentos).
2. `scripts/check-derived-origin.ps1` valida a declaracao e a existencia do canonico de origem.
3. Seccao 4.1 na canonicidade: documentos de **visao geral e indice** (`README-framework.md`, `runbook.md`, `evolucao.md`) nao tem canonico de origem unico e ficam fora do gate.
4. `protocol/execucao-agente.md` passa a ser declarado como **canonico** (estados de execucao, retry, idempotencia, persistencia) — antes so aparecia como origem de referencia.
5. `agents/matriz-responsabilidades.md` e canonico (nao derivado) — corrigido na canonicidade.

**Limite registrado:** este gate **nao** detecta regra nova escrita dentro de um derivado que ja declara a origem. Detectar exigiria comparacao semantica, que produz falso positivo. Fica como pendencia conhecida.

**Compatibilidade:** Aditivo. Nenhum conteudo canonico alterado.

**Validacao (secao 7):**
- caso que originou: derivado `agents/teste-derivado.md` sem `derivado_de` declarado como derivado na canonicidade => gate reprova. ✅
- caso semelhante: 13 derivados com declaracao => PASS. ✅
- caso nao relacionado: `check-all.ps1` => PASS (7/7). ✅

---

### PROTOCOL-DECISION-034 — Gate de integridade do runtime

**Protocolo:** `scripts/check-runtime.ps1` (novo), `runtime/events/README-events.md`, `runtime/queue/README-queue.md`.

**Problema:** O `runtime/` era **documentacao pura** — nenhum gate validava eventos nem fila. Um evento sem `Evidencias` ou uma fila com colunas erradas passava sem nenhum aviso. Alem disso, havia **deriva de schema**: o `README-queue.md` declara 7 colunas (`REQUEST_ID, AGENTE, SKILL, ESTADO, DEPENDS_ON, CREATED_AT, PROXIMA_ACAO`) mas a fila do REQ-001 usava 5 (`ID, Destino, Responsabilidade, Depende de, Status`).

**Evidencia:** `README-queue.md` secao "Schema do arquivo de fila" vs `runtime/queue/REQ-001-queue.md`. `protocol/eventos.md` secao 2 exige 14 campos; a fila de eventos do REQ-001 nao registro `BUILD_EXECUTADO` (exigido pelos "eventos minimos" da secao 7).

**Nova regra:**
1. `scripts/check-runtime.ps1` valida tres dimensoes:
   - **schema de evento** — 12 campos obrigatorios por evento (`Timestamp, Tipo, Origem, Destino, Ciclo, Tentativa, Estado anterior, Estado atual, Referencias, Resumo, Evidencias, Proxima acao`). O ID do evento e o heading `## EVT-XXX` e o REQ esta no frontmatter do arquivo, por isso nao sao exigidos como campos no bloco.
   - **schema da fila** — 6 colunas obrigatorias + uma coluna de acao (`PROXIMA_ACAO` ou `RESPONSABILIDADE`, esta ultima registrada para demandas com todas as requests concluidas).
   - **tipo de evento** — todo `Tipo:` deve pertencer ao enum canonico de 40 tipos.
2. A comparacao ignora acentuacao (eventos historicos usam "Referencias"/"Proxima acao"; o template usa "Referencias"/"Proxima acao").
3. A fila do REQ-001 foi normalizada para o schema declarado, preservando integralmente os dados (as 11 requests, dependencias, estados e historico).
4. `BUILD_EXECUTADO` passa a ser exigido em demanda nova (os "eventos minimos" da secao 7 do `protocol/eventos.md` ja o exigiam — era exigencia nao aplicada).

**Compatibilidade:** Aditivo. O REQ-001 foi normalizado; nenhuma informacao foi perdida.

**Validacao (secao 7):**
- caso que originou: evento sem `Evidencias` => gate reprova com 3 campos ausentes. ✅
- caso semelhante: `Tipo: TIPO_QUE_NAO_EXISTE` => gate reprova com "tipo fora do enum canonico". ✅
- caso nao relacionado: 96 eventos + 1 fila do REQ-001 => PASS. ✅


---

### PROTOCOL-DECISION-035 — Gate de cobertura de declaracao na canonicidade

**Protocolo:** `scripts/check-vault.ps1` (etapa O7), `protocol/canonicidade.md`.

**Problema:** O gate de canonicidade (PROTOCOL-DECISION-029) verificava que todo documento **declarado** existe — mas nao que todo documento do framework **esteja declarado**. Um documento nao declarado nao e validado por nenhum gate: pode divergir do canonico, virar orfao e ninguem percebe.

**Evidencia:** Durante a Onda 4, uma corrupcao de um caractere no caminho declarado (`agents/executor-agente.md` -> `gents/executor-agente.md`) passou sem deteccao: o gate verificou que o caminho declarado existia (nao existia -> deveria falhar), mas o documento deixou de ser reconhecido como declarado e saiu da lista. A busca revelou **8 documentos do framework sem declaracao**: `protocol/canonicidade.md`, `protocol/falhas.md`, `protocol/retry.md`, `protocol/saida.md`, `agents/executor-agente.md`, `agents/matriz-responsabilidades.md`, `agents/roteamento-especialistas.md`, `framework/vault-obsidian.md`.

**Nova regra:** a etapa O7 passa a verificar **cobertura de declaracao**: todo arquivo `.md` em `protocol/`, `agents/`, `skills/` e `framework/` deve estar declarado na canonicidade como canonico, derivado ou de visao geral. Excecoes: `INDEX.md`, `SKILL.md` (declarados por padrao), `references/` (declarados pelo `SKILL.md` que os referencia) e `framework/decisoes/` (notas de decisao, indexadas por `framework/decisoes/INDEX.md`).

**Correcoes de classificacao aplicadas:**
- `agents/roteamento-especialistas.md` — **canonico** (matriz de roteamento, grafos padrao, condicoes de paralelismo e sequencia). Estava declarado como derivado.
- `agents/matriz-responsabilidades.md` — **canonico**. Estava declarado como derivado.
- `protocol/execucao-agente.md` — **canonico** (estados de execucao, retry, idempotencia, persistencia).
- `protocol/falhas.md`, `protocol/retry.md`, `protocol/saida.md` — **canonicos** (nunca declarados).
- `protocol/canonicidade.md` e `framework/vault-obsidian.md` — **canonicos** (nunca declarados).

**Estado final da canonicidade:** 43 canonicos, 13 derivados, 3 de visao geral, 0 nao declarados.

**Compatibilidade:** Aditivo. Nenhum conteudo canonico alterado.

**Validacao (secao 7):**
- caso que originou: `agents/executor-agente.md` corrompido para `gents/executor-agente.md` => gate passa (a corrupcao removeu o documento da lista) => coberto agora pela verificacao de cobertura. ✅
- caso semelhante: 8 documentos sem declaracao => declarados; gate PASS. ✅
- caso nao relacionado: `check-all.ps1` => PASS (7/7). ✅

---

### PROTOCOL-DECISION-036 — Gate de completude de Handoff de Skill

**Protocolo:** `scripts/check-handoff-completeness.ps1` (novo), `protocol/skills.md` secao 20, `protocol/handoff.md` secao 29-30.1.

**Problema:** `protocol/skills.md` secao 20 exige que todo Handoff de Skill contenha `SKILL_MD_PATH`, `SKILL_MD_VERSAO`, `SKILL_MD_REVISADA: true` e `PADROES_APLICADOS`. O `HANDOFF_CHECK_SKILL_MD` e aplicado pelo Orquestrador, mas e **manual** — Handoffs incompletos passavam sem gate.

**Evidencia:** 2 de 6 Handoffs de Skill estavam incompletos: `HANDOFF-002-DDD-to-ORQ.md` sem `PADROES_APLICADOS` (embora tivesse a secao em portugues) e `HANDOFF-019-IMP-cen-faltantes.md` sem nenhum campo `SKILL_MD_*`.

**Nova regra:**
1. `scripts/check-handoff-completeness.ps1` valida os campos obrigatorios e a presenca de `PADROES_APLICADOS` (ou a secao "Padrões aplicados" em portugues).
2. Origens nao-Skill (`IMPLEMENTADOR`/`VALIDADOR`/`ORQUESTRADOR`) usam `N/A` (handoff.md secao 29).
3. `NAO_APLICAVEL` e valido quando a SKILL.md nao cataloga IDs de padrao (ARQ, CLEAN, SOLID, DESIGN).
4. A origem pode vir como `"especialista-testes (implementacao de testes)"` — normalizada antes do match.

**Correcoes aplicadas:** HANDOFF-019 recebeu `skill_md_path`, `skill_md_versao: "2.0.0"` e `skill_md_revisada: true` no frontmatter e o bloco `PADROES_APLICADOS` (T2/T4/T5, com evidencia do proprio conteudo do handoff). HANDOFF-002 ja estava completo (tinha a secao em portugues) — o gate foi ajustado para aceitar as duas formas.

**Compatibilidade:** Aditivo. Nenhuma decisao alterada.

**Validacao (secao 7):**
- caso que originou: HANDOFF-002 sem PADROES_APLICADOS detectado; preenchido => PASS. ✅
- caso semelhante: HANDOFF-019 sem SKILL_MD_* detectado; preenchido => PASS. ✅
- caso nao relacionado: `check-all.ps1` => PASS. ✅

---

### PROTOCOL-DECISION-037 — Gate de validade dos IDs de padrao

**Protocolo:** `scripts/check-pattern-ids.ps1` (novo), `protocol/skills.md` secao 11.

**Problema:** `PADRAO_ORIGEM` deve apontar para um ID de padrao **que existe** na SKILL.md da Skill. IDs inexistentes podem ser citados (ou inventados) e nao haver gate que detecte.

**Distincao critica (descoberta na auditoria):** nem todo ID da forma `PREFIXO-LETRA+NUMERO` e um ID de padrao. `INFRA-R01..R15` sao **regras da demanda**, nao padroes. `ARQ-A1`/`ARQ-D2` sao citados numa observacao que **declara explicitamente que nao existem**. Um gate que validasse qualquer ID por forma produziria falso positivo.

**Nova regra:**
1. So valida IDs em linhas que declaram `PADRAO_ORIGEM`.
2. IDs validos sao extraidos **da SKILL.md** (nao hardcoded), por Skill.
3. `NAO_APLICAVEL` e valido (a SKILL.md nao cataloga IDs).
4. Regras (R) e decisoes (D numerica) nao entram no gate.
5. Um ID real em Skill sem catalogo (ARQ/CLEAN/SOLID/DESIGN) e erro de uso (esperado: `NAO_APLICAVEL`).

**Compatibilidade:** Aditivo.

**Validacao (secao 7):**
- caso que originou: `DDD-D99` (inexistente) => gate reprova. ✅
- caso semelhante: ARQ com `NAO_APLICAVEL` => PASS (sem falso positivo). ✅
- caso nao relacionado: `INFRA-R01` (regra, nao padrao) => PASS. ✅

---

### PROTOCOL-DECISION-038 — Gate de referencia a templates

**Protocolo:** `scripts/check-template-refs.ps1` (novo), `templates/README-templates.md`.

**Problema:** O framework diz "use o template X" em documentos normativos. Se a referencia apontar para um template inexistente, o agente segue um caminho morto — sem nenhum gate detectar.

**Nova regra:** `scripts/check-template-refs.ps1` verifica que toda referencia a template (`templates/<nome>.md` ou `pua/templates/plano-demanda*.md`) aponta para um arquivo existente. Placeholders (`REQ-XXX`, `REQ-{{...}}`, `{{...}}`) nao contam como referencias reais.

**Compatibilidade:** Aditivo.

**Validacao (secao 7):**
- caso que originou: referencia a template inexistente => gate reprova. ✅
- caso semelhante: 115 referencias reais no vault => todas resolvem. ✅
- caso nao relacionado: `check-all.ps1` => PASS. ✅

---

### PROTOCOL-DECISION-039 — Formato compacto de eventos para demandas novas

**Protocolo:** `templates/colecao-eventos.md` (novo), `protocol/eventos.md` secao 2.

**Problema:** Cada evento operacional gerava ~30 linhas (`## EVT-XXX` + 14 campos), totalizando 2.849 linhas para 96 eventos. O formato e **append-only** (obrigatorio), entao nao se pode apagar — mas se pode consolidar.

**Nova regra:** para demandas **novas**, o arquivo de eventos usa formato compacto: **tabela-resumo** (1 linha por evento, todos) + **detalhe completo apenas para eventos com evidencia** (decisao, contrato, validacao, falha ou correcao). O schema de `protocol/eventos.md` secao 2 e preservado — os campos passam a ser colunas da tabela. O historico do REQ-001 permanece como esta (append-only, nao migrado).

**Compatibilidade:** Aditivo. O template `templates/evento.md` (evento individual) permanece para quem precisa do detalhe.

**Impacto esperado:** ~90% menos linhas por demanda (de ~2.850 para ~300), mantendo rastreabilidade.

---

### PROTOCOL-DECISION-040 — Gate de norma global indevida em derivado

**Protocolo:** `scripts/check-derived-globals.ps1` (novo), `protocol/canonicidade.md` secao 4.

**Problema:** Um derivado (canonicidade secao 4) nao pode criar **norma global nova** — ela so pode nascer no canonico (PROTOCOL-DECISION-027). Mas nao havia gate que detectasse a forma mais objetiva: uma **constante global normativa** (`MAIUSCULO_COM_UNDERSCORE = valor`) declarada em um derivado.

**Evidencia (teste):** `MAX_CICLOS = 5` injetado em `agents/orquestracao-skills.md` (derivado de `agents/regras-selecao-especialistas.md`) => PASS sem este gate.

**Nova regra:** o gate detecta constante global (`MAX_|LIMITE|OBRIGATORIO|PROIBIDO|REQUIRED|BLOQUEANTE|GATE`) em derivado. **Citacao valida**: a constante so e permitida se ja existir no canonico de origem **com o mesmo valor**. Constante nova, ou com valor diferente, falha.

**Limite registrado:** detecta apenas a forma "constante global = valor". Nao detecta regra nova em prosa (ex.: "Toda demanda deve X") porque exigiria comparacao semantica, que produz falso positivo. Cobertura parcial, deliberadamente estreita.

**Validacao (secao 7):**
- caso que originou: `MAX_CICLOS = 5` (canonico tem 3) => gate reprova. ✅
- caso semelhante: `MAX_CICLOS = 3` (citacao do canonico) => PASS. ✅
- caso nao relacionado: `check-all.ps1` => PASS (11/11). ✅





---


