---
id: FRAMEWORK-VAULT-OBSIDIAN
tipo: framework
status: ATIVO
req: null
versao: "1.0.0"
tags:
  - tipo/framework
  - status/ativo
---

# Convenção do Vault Obsidian

> Convenção canônica dos artefatos do PUA (Protocolo Universal de Agentes) no
> formato Obsidian. Aplica-se a todo o vault `.ai/`.
>
> Decisões relacionadas: PROTOCOL-DECISION-020 (formato Obsidian),
> PROTOCOL-DECISION-021 (gate `check-vault.ps1`), PROTOCOL-DECISION-023 (gate de
> KNW) e ORCH-DECISION-006 (atualização de índices no encerramento),
> ORCH-DECISION-008 (demandas relacionadas por tag), registradas em
> [[pua/framework/evolucao|Evolução do framework]].

---

## 1. Escopo e princípios

O vault `.ai/` é a fonte persistente de verdade do framework. Toda nota deve ser
legível por humano e por agente, sem exigir conhecimento implícito do diretório.

Princípios:

1. **Metadados antes do conteúdo.** Toda nota começa com frontmatter YAML.
2. **Relação por link, não por cópia.** Conteúdo é referenciado por ID e wikilink.
3. **Hub explícito por demanda.** O plano é o ponto de entrada da demanda.
4. **Índices vivos.** Os MOCs são atualizados no encerramento de cada demanda.
5. **Compatibilidade.** Notas legadas são normalizadas quando tocadas; não há
   reescrita em massa.

---

## 2. Frontmatter obrigatório

O frontmatter é delimitado por `---` e **deve começar na primeira linha** do
arquivo. Não pode haver título, comentário ou linha em branco antes dele.

### 2.1 Chaves comuns

| Chave | Tipo | Obrigatória | Descrição |
| --- | --- | --- | --- |
| `id` | string | sim | Identificador estável da nota (ex.: `REQ-001`, `HANDOFF-001`, `KNW-001`, `INDEX`). |
| `tipo` | string | sim | Tipo canônico da nota (ver 2.2). |
| `status` | string | sim | Estado canônico em maiúsculas (ver 3). |
| `req` | string ou `null` | sim | Demanda dona da nota. `null` quando a nota é global (índice, framework, protocolo, agente, skill, template). |
| `tags` | lista | sim | Tags no formato `req/<nnn>`, `tipo/<tipo>` e `status/<status minúsculo>`. |

### 2.2 Schema por tipo

| `tipo` | Chaves adicionais obrigatórias | Observações |
| --- | --- | --- |
| `plano` | `criado`, `atualizado` | Hub da demanda. Datas ISO 8601. |
| `relatorio` | `data` | Encerramento da demanda. |
| `handoff` | `origem`, `destino`, `skill_md`, `ciclo`, `tentativa` | `skill_md` recebe caminho ou `N/A`. |
| `evento` | `ts`, `tipo_evento`, `ciclo`, `tentativa`, `estado_anterior`, `estado_atual` | `estado_anterior` pode ser `-`. |
| `fila` | `aberta_em` | Fila de requests da demanda. |
| `decisao` | `prefixo`, `estado`, `handoff_origem` | `prefixo` é o namespace da decisão (`DDD`, `CQRS`, `API`, `DEC`). |
| `contrato` | `versao`, `estado` | Contrato canônico de API ou de integração. |
| `analise` | `escopo` | Descoberta, matriz de cenários ou análise equivalente. |
| `implementacao` | `pacote` | Pacote ou plano de execução. |
| `validacao` | `tentativa`, `modelo_nivel` | `modelo_nivel` usa `ECONOMICO`, `INTERMEDIARIO` ou `AVANCADO`. |
| `conhecimento` | `req_origem` | Conhecimento promovido (KNW). `decisoes` é obrigatório quando o conhecimento deriva de decisões; `substituido_por` é obrigatório quando `status: SUBSTITUIDO` (seção 14.1 de [[pua/agents/memoria-projeto]]). |
| `contexto` | `req` | Contexto consolidado da demanda. `req` é obrigatório mesmo quando global. |
| `skill` | `prefixo`, `versao`, `estado` | Nota de Skill. |
| `protocolo` | `versao` | Nota de protocolo. |
| `agente` | `versao` | Nota de agente. |
| `framework` | `versao` | Nota conceitual do framework. |
| `template` | `para` | Template de artefato. `para` indica o tipo produzido. |
| `indice` | nenhuma | MOC (Map of Content). |

### 2.3 Exemplos

Plano:

```yaml
---
id: REQ-001
tipo: plano
status: CONCLUIDA
req: REQ-001
criado: "2026-12-01T16:00:00-03:00"
atualizado: "2026-12-02T10:30:00-03:00"
tags:
  - req/001
  - tipo/plano
  - status/concluida
---
```

Handoff:

```yaml
---
id: HANDOFF-001
tipo: handoff
status: CONCLUIDO
req: REQ-001
origem: ARQUITETURA
destino: ORQUESTRADOR
skill_md: .ai/pua/skills/especialista-arquitetura-modular/SKILL.md
ciclo: 1
tentativa: 1
tags:
  - req/001
  - tipo/handoff
  - status/concluido
---
```

Evento:

```yaml
---
id: EVT-001
tipo: evento
status: REGISTRADO
req: REQ-001
ts: "2026-12-01T16:00:00-03:00"
tipo_evento: DEMANDA_CRIADA
ciclo: 1
tentativa: 1
estado_anterior: "-"
estado_atual: PENDENTE
tags:
  - req/001
  - tipo/evento
  - status/registrado
---
```

Decisão:

```yaml
---
id: DDD-001
tipo: decisao
status: APROVADA
req: REQ-001
prefixo: DDD
estado: APROVADA
handoff_origem: HANDOFF-002
tags:
  - req/001
  - tipo/decisao
  - status/aprovada
---
```

Índice:

```yaml
---
id: INDEX-PLANS
tipo: indice
status: ATIVO
req: null
tags:
  - tipo/indice
  - status/ativo
---
```

---

## 3. Tags

Toda nota declara exatamente uma tag de cada eixo aplicável:

```text
req/<nnn>        parte numérica de 3 dígitos da demanda (ex.: req/001)
tipo/<tipo>      tipo canônico da nota (ex.: tipo/handoff)
status/<status>  status em minúsculas, sem acento e com hífen (ex.: status/concluido)
dominio/<area>   área funcional da demanda (ex.: dominio/catalogo, dominio/pedido)
```

Regras:

- `req/<nnn>` é obrigatória quando `req` não é `null`.
- `tipo/<tipo>` é obrigatória em todas as notas.
- `status/<status>` é obrigatória em todas as notas e derivada de `status`.
- `dominio/<area>` é obrigatória em notas `tipo/plano` (ORCH-DECISION-008);
  nas demais notas é opcional e, quando presente, deve refletir o domínio do
  plano. `area` é minúscula, sem acento e com hífen (`catalogo`, `pedido`,
  `pagamento`).
- Não inventar tags fora desses quatro eixos sem registrar a extensão nesta
  convenção.
- `status` no frontmatter é canônico em maiúsculas; a tag é sempre minúscula.

Valores de status por tipo:

| Tipo | Status permitidos |
| --- | --- |
| `plano` | `PENDENTE`, `EM_ANALISE`, `PLANEJADA`, `EM_IMPLEMENTACAO`, `EM_VALIDACAO`, `APROVADA`, `CONCLUIDA`, `BLOQUEADA`, `CANCELADA` |
| `relatorio` | `CONCLUIDA`, `CANCELADA` |
| `handoff` | `PENDENTE`, `EM_EXECUCAO`, `CONCLUIDO`, `CONCLUIDO_COM_CONFLITO`, `CONCLUIDO_COM_ACHADOS`, `FALHOU`, `BLOQUEADO` |
| `evento` | `REGISTRADO` |
| `fila` | `ABERTA`, `EM_EXECUCAO`, `CONCLUIDO`, `FALHOU`, `BLOQUEADO` |
| `decisao` | `PROPOSTO`, `APROVADA`, `REVISTA`, `SUBSTITUIDA`, `REJEITADA` |
| `contrato` | `PROPOSTO`, `APROVADO`, `SINCRONIZADO`, `DIVERGENTE` |
| `analise` | `EM_ANDAMENTO`, `CONCLUIDA` |
| `implementacao` | `EM_CONSOLIDACAO`, `PRONTO`, `EM_ANDAMENTO`, `CONCLUIDO`, `FALHOU` |
| `validacao` | `PENDENTE`, `APROVADO`, `REPROVADO`, `BLOQUEADO` |
| `conhecimento` | `ATIVO`, `SUBSTITUIDO`, `ARQUIVADO` |
| `contexto` | `EM_ANDAMENTO`, `CONCLUIDO` |
| `skill` | `ATIVA`, `INATIVA` |
| `protocolo`, `agente`, `framework` | `ATIVO`, `OBSOLETO` |
| `template` | `ATIVO` |
| `indice` | `ATIVO` |

---

## 4. Wikilinks

Formato canônico:

```text
[[caminho/relativo/sem-extensao|Texto exibido]]
```

Regras:

1. Usar caminho relativo à raiz do vault, sem `[[...]]` absoluto, sem extensão
   `.md` e sem barra inicial.
2. Usar o caminho completo sempre que o basename for ambíguo.
3. O link é textual em uma direção; a bidirecionalidade é garantida pelos
   backlinks do Obsidian e pelo link de retorno ao hub/índice.
4. Todo artefato de demanda deve linkar o plano e ser linkado por ele.
5. Não criar links para arquivos inexistentes; o gate `check-vault.ps1` reprova.

Exemplos de basename ambíguo:

```text
[[docs/plans/REQ-001|Plano REQ-001]]
[[docs/runtime/events/REQ-001|Eventos REQ-001]]
[[especialista-ddd/SKILL|SKILL DDD]]
[[pua/templates/handoff|Handoff (template)]]
```

Exemplos de basename único:

```text
[[runbook|Runbook]]
[[estados|Estados canônicos]]
```

---

## 5. Hub de demanda

O plano (`plans/REQ-XXX.md`) é o hub da demanda. Ele deve conter uma seção
`## Navegação` na primeira parte do arquivo, **antes das seções numeradas**, com
links para:

- relatório da demanda;
- handoffs (índice e diretório da demanda);
- pacote de implementação;
- contrato canônico;
- validação;
- cobertura;
- matriz de cenários;
- contexto;
- decisões;
- conhecimento promovido (KNW);
- eventos.

Modelo:

```markdown
## Navegação

- [[docs/plans/INDEX|Índice de demandas]]
- [[docs/plans/REQ-XXX-relatorio|Relatório da demanda]]
- [[docs/handoffs/INDEX|Handoffs]]
- [[docs/artifacts/implementacao/REQ-XXX-IMP-001|Pacote de implementação]]
- [[docs/artifacts/contratos/REQ-XXX/contratos-api|Contrato da API]]
- [[docs/artifacts/validacao/REQ-XXX-validacao|Validação]]
- [[docs/artifacts/validacao/REQ-XXX-cobertura|Cobertura]]
- [[docs/artifacts/analises/REQ-XXX-matriz-cenarios|Matriz de cenários]]
- [[docs/artifacts/contexto/REQ-XXX-contextos|Contexto]]
- [[docs/artifacts/decisoes/REQ-XXX-decisoes|Decisões]]
- [[docs/artifacts/projeto/indice|Conhecimento do projeto]]
- [[docs/runtime/events/REQ-XXX|Eventos]]
```

O hub lista apenas links e um resumo de uma linha por item. Conteúdo é
referenciado por ID, nunca duplicado.

### 5.1 Demandas relacionadas (ORCH-DECISION-008)

Todo plano declara `dominio/<area>` nas tags e contém a seção
`## Demandas relacionadas`, imediatamente após `## Navegação`.

A lista é obtida buscando notas `tipo/plano` que compartilhem ao menos uma tag
`dominio/*` com o plano atual:

```text
tipo/plano + dominio/<area> em comum
```

Cada item traz o wikilink da demanda e o domínio compartilhado. Sem demanda
anterior no domínio, registrar `Demandas relacionadas: NENHUMA`. A relação é
por tag, não por similaridade textual, e não substitui a consulta às notas
`KNW-*`.

---

## 6. Índices MOC

Os índices são notas com `tipo: indice` e função de Map of Content:

| Arquivo | Cobertura |
| --- | --- |
| `.ai/INDEX.md` | Home do vault: Demands, Framework, Skills, Agents, Protocol, Artifacts, Runtime. |
| `.ai/docs/plans/INDEX.md` | Tabela de demandas com status, plano e relatório. |
| `.ai/docs/handoffs/INDEX.md` | Handoffs por demanda, com origem, destino e status. |
| `.ai/docs/artifacts/INDEX.md` | Artefatos por tipo: contrato, implementação, validação, análise, decisões, conhecimento e contexto. |
| `.ai/pua/skills/INDEX.md` | Skills com ID, prefixo, versão e caminho. |
| `.ai/pua/protocol/INDEX.md` | Notas de protocolo. |
| `.ai/pua/agents/INDEX.md` | Notas de agentes. |
| `.ai/pua/framework/INDEX.md` | Notas conceituais do framework. |

Regra de atualização no encerramento de cada demanda (ORCH-DECISION-006):

1. Atualizar `plans/INDEX.md` com o status final.
2. Atualizar `handoffs/INDEX.md` com os handoffs produzidos.
3. Atualizar `artifacts/INDEX.md` com os artefatos produzidos.
4. Atualizar a seção `## Navegação` do plano (hub).
5. Atualizar `.ai/INDEX.md` apenas se houver novo diretório, skill, agente ou
   nota de referência.
6. Executar `check-vault.ps1` e registrar o resultado no evento de encerramento.
7. Encerramento sem índices atualizados é incompleto.

---

## 7. Regras

1. Frontmatter sempre na primeira linha; nenhuma linha antes de `---`.
2. Não usar o caractere U+00A7 em nenhum artefato; escrever "seção".
3. Não duplicar conteúdo entre notas; linkar por ID.
4. Basenames devem ser únicos, exceto `INDEX.md` dos MOCs, que são sempre
   referenciados por caminho.
5. Datas e timestamps em ISO 8601 com offset.
6. Placeholders de template usam `{{...}}` e permanecem explícitos.
7. Toda nota criada ou alterada deve passar no gate `check-vault.ps1`.
8. Configuração do Obsidian é versionada em `.ai/.obsidian/`.

---

## 8. Gate `check-vault.ps1`

Gate estrutural do vault, previsto em PROTOCOL-DECISION-021. Verifica:

| Verificação | Reprova quando |
| --- | --- |
| Frontmatter | Ausente, fora da primeira linha ou YAML inválido. |
| Chaves comuns | Falta `id`, `tipo`, `status`, `req` ou `tags`. |
| Chaves por tipo | Falta chave adicional exigida pelo schema (2.2). |
| Links | Wikilink aponta para nota inexistente. |
| Basenames | Dois artefatos com o mesmo basename fora dos `INDEX.md`. |
| Tags | `tipo/<tipo>` ou `status/<status>` ausente/incoerente; `req/<nnn>` ausente quando `req` não é `null`. |
| KNW | Nota `tipo/conhecimento` sem `req_origem`; `decisoes` ausente quando o conhecimento deriva de decisões; `SUBSTITUIDO` sem `substituido_por` (PROTOCOL-DECISION-023). |
| Símbolo de seção | Ocorrência de U+00A7. |
| Configuração | JSON inválido em `.ai/.obsidian/`. |

Comportamento: imprime PASS/FAIL por verificação e retorna exit code diferente
de zero em qualquer falha. No `HANDOFF_CHECK` e no encerramento, falha gera
`REQUEST_CORRECTION` e impede declarar a demanda concluída.

---

## 9. Configuração do Obsidian

A pasta `.ai/.obsidian/` é versionável e contém apenas configuração mínima:

| Arquivo | Conteúdo |
| --- | --- |
| `app.json` | Local de novas notas, wikilinks e atualização automática de links. |
| `appearance.json` | Tema padrão e tamanho de fonte. |
| `core-plugins.json` | Plugins nativos habilitados (graph, backlink, outgoing-link, tag-pane, properties, templates). |
| `graph.json` | Grupos de cor por tag de tipo. |

Nenhum dado de workspace, cache ou plugin da comunidade é versionado.


