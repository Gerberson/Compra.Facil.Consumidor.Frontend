---
id: runbook
tipo: framework
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/framework
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Runbook — Execução de Demanda (PUA)

Fluxo canônico completo, do recebimento do requisito à conclusão. Fontes: `execucao-final.md`, `workflow.md`, `protocolo.md`, `estados.md`, `ciclos.md`, `falhas.md`, `permissoes.md`.

---

## 1. Recebimento

| Ação | Detalhes |
|------|----------|
| Gerar ID | `REQ-XXX` sequencial |
| Criar plano | `.ai/docs/plans/REQ-XXX.md` (template `pua/templates/plano-demanda.md`) |
| Registrar evento | `EVT-001 DEMANDA_CRIADA` em `.ai/docs/runtime/events/REQ-XXX.md` |
| Estado | `PENDENTE` |
| Requisito | **Imutável.** Nenhum agente altera o original. |

Falha comum: pular criação do plano. Persistência é obrigatória — sem ela, não há recuperação após interrupção.

---

## 2. Entendimento (Orquestrador)

Definir:

- objetivo, escopo (dentro/fora), CAs (`CA-001`, `CA-002`...), dependências, restrições, riscos, dúvidas
- ambiguidade crítica → `BLOCK` — demanda não avança com suposição

Critérios de aceite: `EXPLICITO` (do requisito) ou `DERIVADO` (marcado como tal). Cada CA deve ser específico, verificável, rastreável ao requisito.

Estado: `EM_ANALISE` → `PLANEJADA`

---

## 3. Descoberta (proporcional ao risco)

| Demanda | Descoberta |
|---------|------------|
| SIMPLES | Mínima — só arquivos diretamente afetados |
| MÉDIA | Estrutura, módulos, dependências, arquivos relevantes |
| COMPLEXA | Projetos, camadas, domínio, aplicação, API, infra, testes, convenções, pontos de extensão, riscos |

A Descoberta **não decide** a solução — só fornece evidências para os especialistas. Se existir Mapa do Projeto recente (`.ai/docs/artifacts/projeto/`), reutilizar, mas verificar no código.

### KNW primeiro (PROTOCOL-DECISION-022)

Antes de explorar arquivos ou código, ler `.ai/docs/artifacts/projeto/indice.md` (MOC) e
as notas `KNW-*` relevantes por tag/domínio da demanda. A exploração do código só
começa depois dessa leitura.

Evidência obrigatória no artefato `.ai/docs/artifacts/analises/REQ-XXX-descoberta.md`:
seção `Conhecimento aplicado` listando os `KNW-XXX` usados e o motivo da seleção
(`KNW_USADOS: NENHUM` quando não houver). O código confirma o conhecimento; não o
substitui. Ausência da seção ⇒ `REQUEST_CORRECTION`.

---

## 4. Classificação

| Classe | Características | Pipeline |
|--------|----------------|----------|
| **SIMPLES** | Escopo pequeno, ≤3 arquivos, baixo risco, sem mudança de contrato/domínio/módulo, sem regressão, sem conflito com decisão existente, CAs deriváveis diretamente | Fast-path (se passar gate de 8 critérios — seção 9.1) |
| **MÉDIA** | Múltiplos componentes, algumas dependências, 1+ Skills | Pipeline completo seletivo |
| **COMPLEXA** | Múltiplos módulos, impacto arquitetural, alto risco, várias Skills | Pipeline completo |

### Fast-path SIMPLES (gate de 8 critérios)

Só se **todos** abaixo forem verdade:

1. Demanda SIMPLES
2. Arquivos afetados ≤ 3
3. Sem mudança de contrato de API
4. Sem novo comportamento de domínio
5. Sem dependência entre módulos
6. Sem risco de regressão
7. Sem conflito com decisão existente
8. CAs deriváveis diretamente do requisito

Pipeline reduzido:

```
ORQUESTRADOR (plan mínimo: seções 1–5 e 28)
    ↓
IMPLEMENTADOR (contexto direto, sem Pacote formal)
    ↓
VALIDADOR
    ↓
APROVADA → CONCLUIDA
```

Artifacts mínimos: plan com seções 1–5 e 28, `EVT-001 DEMANDA_CRIADA` + `EVT-002 DEMANDA_CONCLUIDA`, Handoff de Implementação + Validação (compacto). **Sem** Pacote de Implementação formal, sem handoffs consolidados de Skills.

Se **qualquer** critério falhar → pipeline completo, mesmo sendo SIMPLES.

---

## 5. Seleção de Skills

Consultar: `catalogo-agentes.md`, `regras-selecao-especialistas.md`, `roteamento-especialistas.md`.

**Nunca executar todas as Skills.** Selecionar só as necessárias.

### Dependências entre Skills

```
DDD → especialista-cqrs → especialista-api
especialista-arquitetura-modular
Todas as Skills → Testes
```

Skills independentes (ex.: DDD + API + Infraestrutura) podem executar **em paralelo**.

### Skills disponíveis

> **Catálogo canônico:** [[pua/skills/INDEX|índice de Skills]] (gate
> `check-skill-catalog.ps1`). A tabela abaixo é derivada — em divergência,
> prevalece o índice.

| Prefixo | Skill | Responsabilidade |
|---------|-------|------------------|
| DDD | especialista-ddd | Domínio, entidades, Value Objects, regras de negócio, invariantes, Domain Notifications |
| CQRS | especialista-cqrs | Commands, Queries, Handlers, fluxo de aplicação |
| API | especialista-api | APIs HTTP em C# .NET 10: contrato HTTP + implementação ASP.NET Core |
| ARQ | especialista-arquitetura-modular | Arquitetura modular, módulos, coesão, acoplamento, baixo acoplamento |
| SOLID | especialista-solid | Princípios SOLID para qualidade estrutural de classes |
| DESIGN | especialista-design-patterns | Design Patterns para problemas recorrentes de design |
| CLEAN | especialista-clean-code | Clean Code adaptativo à tecnologia do projeto |
| INFRA | especialista-infraestrutura | Persistência, banco de dados, boas práticas de BD, ORM, integrações |
| TEST | especialista-testes | Testes unitários e de integração tecnologia-adaptativa (estratégia + cenários + cobertura + mecânica) |
| ARQFE | especialista-arquiteto-frontend | Especificação técnica de frontend (arquitetura da feature, componentes, UI/UX, estados, responsividade, acessibilidade, testes) |
| IMPFE | especialista-implementador-frontend | Plano de implementação frontend (arquivos, props, hooks, serviços, mapeamento API→UI, sequência) |
| VALFE | especialista-validador-frontend | Validação adversarial de frontend (relatório estruturado; não aprova) |

### Regras de execução

- Toda Skill recebe `REQUEST_ID` + contexto mínimo + responsabilidade explícita
- Skills **não modificam código**
- Saída: decisões (`PREFIXO-001`), contratos, regras, riscos, conflitos, Handoff
- Contexto insuficiente → `CONTEXT_REQUEST` (nunca inventar)

---

## 6. Grafo de Execução

Orquestrador constrói grafo por demanda:

```
              ┌── DDD ──────┐
REQUISITO ────┼── API ──────┼──> CONSOLIDAÇÃO
              └── TESTES ───┘
```

Com dependência:
```
DDD → especialista-cqrs → especialista-api
```

Independentes em paralelo, dependentes em sequência. Persistir Requests na fila: `.ai/docs/runtime/queue/REQ-XXX-queue.md`.

**Estados da fila:** `PENDENTE → EM_EXECUCAO → CONCLUIDO | FALHOU | BLOQUEADO`. Retries geram nova linha (ex.: `REQ-001-R3b`), preservando a anterior.

---

## 7. Execução das Skills

> ORCH-DECISION-003: cada Skill executa em instância de contexto isolada, recebe apenas o bloco de entrada mínimo da seção 6 de `protocol/skills.md`, lê integralmente sua `SKILL.md` canônica e persiste o Handoff em `.ai/docs/handoffs/REQ-XXX/`. Skills independentes podem rodar em paralelo.

Cada Skill segue:

```
REQUEST → VALIDAR ENTRADA → ANALISAR → DECIDIR → REGISTRAR → VALIDAR SAÍDA → HANDOFF
```

Estados de saída: `CONCLUIDO | BLOQUEADO | CONFLITO | CONTEXTO_INSUFICIENTE | FALHOU`

Handoff deve conter: decisões, contratos, regras, riscos, conflitos, bloqueios, próxima ação. **Sem chain-of-thought.**

---

## 8. Consolidação (Orquestrador)

Após receber todos os Handoffs:

- Analisar conflitos, duplicidade, contradições, lacunas
- Conflito → `CONFLITO` — nunca arbitrar; registrar e encaminhar para resolução
- Verificar prontidão: `REQUIREMENT_OK && CA_OK && DECISIONS_OK && CONTRACTS_OK && RULES_OK && SCOPE_OK && DEPENDENCIES_OK && CONFLICTS_RESOLVED && BLOCKS_RESOLVED && CONTEXT_OK`

Estado: `AGUARDANDO_CONSOLIDACAO` → `PRONTA_PARA_IMPLEMENTACAO`

---

## 9. Pacote de Implementação

Criar em `.ai/docs/artifacts/implementacao/REQ-XXX-IMP-NNN.md` (template `pacote-implementacao.md`).

Deve conter: requisito, CAs, escopo, fora do escopo, decisões, contratos, regras, restrições, dependências, arquivos relevantes, testes esperados, riscos, critérios de conclusão.

**Somente enviar ao Implementador quando `PRONTO`.** Se faltar informação → `BLOQUEADA`.

---

## 10. Implementação

Fluxo:

```
PACOTE → ANALISAR CÓDIGO → IMPLEMENTAR → TESTES → BUILD → SMOKE TEST → HANDOFF
```

### Regras

- **Único agente que modifica código**
- **Particionamento por módulo** (ORCH-DECISION-003): quando a implementação for dividida, cada instância do Implementador recebe escopo de escrita disjunto; arquivos compartilhados (solution, DI, contratos) pertencem à instância de consolidação; build, testes e smoke test ocorrem após a consolidação, com Handoff único
- Mudança mínima — não refatorar fora do escopo
- Respeitar decisões e contratos; conflito → reportar ao Orquestrador (nunca alterar silenciosamente)
- Testes obrigatórios para comportamento novo/alterado
- Build quebrado impede conclusão
- **Smoke test de runtime obrigatório** (PROTOCOL-DECISION-001): conforme o **perfil tecnológico** do projeto (`framework/perfil-tecnologico.md` + declaração em `.ai/docs/artifacts/projeto/perfil-tecnologico.md`) — tipicamente: subir a aplicação, `GET /openapi/v1.json` → 200 com exemplos (quando houver API), exercitar ≥1 leitura + ≥1 escrita por grupo, aplicar migrations. Sem equivalente declarado ⇒ `NÃO APLICÁVEL` justificado. Evidências no Handoff
- **Não pode declarar aprovação** — só `IMPLEMENTADO`

### Saída

Handoff `IMPLEMENTACAO` com: arquivos alterados, comportamento implementado, decisões/contratos aplicados, testes (resultado), build (resultado), **evidências de smoke test**, problemas, próxima ação.

---

## 11. HANDOFF_CHECK (Orquestrador)

Permissão distinta de `VALIDATE`. Verifica completude estrutural do Handoff:

- Request correspondente
- Agente correto
- Responsabilidade correta
- Resultado declarado
- Evidências mínimas
- Artefatos referenciados
- Bloqueios/conflitos identificados
- Próxima ação definida
- Resultado da suíte de testes do **perfil tecnológico** declarado (total, passaram, falharam — ex.: `dotnet test`)
- **Evidências do smoke test de runtime** conforme o perfil tecnológico (startup, contrato de API quando aplicável, leitura+escrita, migrations) — ausência ⇒ `REQUEST_CORRECTION`
- OpenAPI/Swagger UI verificado (quando o perfil tecnológico declarar API): endpoints com `WithName()` + `WithSummary()` + `WithDescription()` + `Produces<T>` + parâmetros tipados
- **Gate de contrato de API** (PROTOCOL-DECISION-013) — CONDICIONAL quando houver API: `pwsh scripts/check-contract.ps1` sobre `.ai/docs/artifacts/contratos/REQ-XXX/contratos-api.md`; ausente ou inválido ⇒ `REQUEST_CORRECTION`
- **Gate de estrutura de arquivos** (PROTOCOL-DECISION-014) — CONDICIONAL conforme o perfil tecnológico: `pwsh scripts/check-type-file-match.ps1` deve retornar `PASS` (um tipo público por arquivo, nome igual ao arquivo) quando a regra estiver declarada
- **Gate do vault** (PROTOCOL-DECISION-021): `pwsh scripts/check-vault.ps1` deve retornar `PASS` (frontmatter, wikilinks e tags válidos em `.ai/`); falha ⇒ `REQUEST_CORRECTION`
- **Gate plano de execução × handoffs** (PROTOCOL-DECISION-015): cada etapa do `PLANO-EXECUCAO.md` tem handoff correspondente e cada contrato da demanda tem implementação mapeada em `HANDOFF-NNN-IMP-map.md`; lacuna ⇒ `REQUEST_CORRECTION` (ou `BLOQUEADA` quando impedir a execução)

Se incompleto → retorna ao Implementador para correção. **Não substitui validação funcional.**

---

## 12. Validação (Validador)

> ORCH-DECISION-003: o Validador executa em instância independente da que implementou (PROTOCOL-DECISION-003). A instância recebe requisito, CAs, decisões, contratos, regras, implementação, testes, build, arquivos alterados e Handoff — nunca o histórico da implementação.

Recebe: requisito, CAs, decisões, contratos, regras, implementação, testes, build, arquivos alterados, Handoff.

### Adversarial

Deve **tentar encontrar problemas**, não confirmar o trabalho. Pergunta: "Qual a evidência de que está errado?"

### Validação por critério

| Resultado | Significado |
|-----------|-------------|
| `ATENDIDO` | Evidência suficiente de comportamento correto |
| `NÃO ATENDIDO` | Evidência de que o requisito não foi cumprido |
| `NÃO VALIDÁVEL` | Não foi possível obter evidência suficiente |
| `NÃO APLICÁVEL` | Critério não se aplica |

### Saída

- `APROVADO` — só o Validador emite; demanda → `APROVADA`
- `REPROVADO` — com problemas (`VAL-001`...), severidade, evidência, responsável

### Execução de testes pelo Validador

O Validador DEVE executar a suíte de testes do **perfil tecnológico**
independentemente. Não confiar apenas no relatório do Implementador.

Referência .NET (quando o perfil declarar):

```
dotnet test --filter "Category=Unit"          → 100% passou
dotnet test --filter "Category=Integration"    → 100% passou
dotnet test                                    → 100% passou
```

### Verificação de OpenAPI/Swagger (quando houver API)

O Validador DEVE confirmar:

1. Swagger UI disponível (`/swagger`) e OpenAPI em `/openapi/v1.json`
2. Endpoints com `WithName()`, `WithSummary()`, `WithDescription()`, `Produces<T>` e parâmetros tipados
3. Exemplos nomeados de request/response no JSON OpenAPI
4. Verificação de runtime de `/openapi/v1.json` → 200
5. **Contract sync check** (PROTOCOL-DECISION-002): documento OpenAPI comparado ao artefato canônico `.ai/docs/artifacts/contratos/REQ-XXX/contratos-api.md`; divergência ⇒ `VAL-XXX` ALTO
6. **Estrutura do contrato** (PROTOCOL-DECISION-013): `pwsh scripts/check-contract.ps1 -Path .ai/docs/artifacts/contratos/REQ-XXX/contratos-api.md` deve retornar `PASS`
7. Padrões .NET 10 (SKILL-DECISION-013): nunca `WithOpenApi`
8. **Estrutura de arquivos** (PROTOCOL-DECISION-014): `pwsh scripts/check-type-file-match.ps1` deve retornar `PASS`; senão ⇒ `VAL-XXX` ALTO

### Smoke test (verificação operacional — PROTOCOL-DECISION-001)

O Validador DEVE reproduzir o smoke test do Implementador (não confiar apenas no relatório):

1. Subir a aplicação; confirmar startup sem erro fatal
2. Para banco: migrations aplicadas e `dotnet ef migrations list` sem pendências (equivalente do perfil tecnológico)
3. Exercitar ≥1 endpoint de leitura e ≥1 de escrita por grupo de recursos (ou o smoke test declarado no perfil)

Critério operacional marcado `NÃO VALIDÁVEL` **impede** `APROVADO` sem escalada explícita do usuário registrada como decisão (PROTOCOL-DECISION-003).

### Severidade

`CRÍTICO | ALTO | MÉDIO | BAIXO | INFORMATIVO`

Crítico/ALTO impedem aprovação. Baixo não, mas deve ser registrado.

---

## 13. Correção Localizada

Após `REPROVADO`:

```
VALIDADOR → ORQUESTRADOR → (SKILL RESPONSÁVEL) → IMPLEMENTADOR → VALIDADOR
```

**Nunca reiniciar todo o pipeline.** Só o caminho afetado:

| Problema | Rota |
|----------|------|
| Erro de implementação puro | → Implementador |
| Regra de negócio | → DDD → Implementador → Validador |
| Fluxo de aplicação | → especialista-cqrs → Implementador → Validador |
| Contrato HTTP | → especialista-api → Implementador → Validador |
| Qualidade de código | → especialista-clean-code → Implementador → Validador |
| Arquitetura | → Arquitetura → afetados → Implementador → Validador |

---

## 14. Controle de Ciclos

```
CICLO 1: Implementador → Validador
CICLO 2: Correção → Implementador → Validador
CICLO 3: Correção → Implementador → Validador
```

### `MAX_CICLOS = 3`

Sem progresso após 3 ciclos → `LOOP_DETECTADO`. Orquestrador investiga causa raiz (requisito, decisão, contexto, implementação, modelo). Se não houver caminho seguro → `BLOQUEADA`.

Orquestrador pode aumentar limite com justificativa objetiva registrada.

### Retry

- **3 tentativas** por etapa
- Só para falha transitória (timeout, interrupção, erro de ferramenta)
- **Nunca** para: decisão incorreta, requisito ambíguo, conflito, contexto insuficiente
- Cada retry = nova linha na fila, preservando a anterior

---

## 15. Conclusão

Demanda `APROVADA` → Orquestrador executa:

1. Relatório final: `.ai/docs/plans/REQ-XXX-relatorio.md` (template `relatorio-demanda.md`)
2. **Promover conhecimento** `KNW-XXX` em `.ai/docs/artifacts/projeto/indice.md` — **obrigatório, não opcional**
3. Evento `EVT DEMANDA_CONCLUIDA` em `.ai/docs/runtime/events/REQ-XXX.md`
4. Plan marcado `CONCLUIDA` (seção "Estado Atual")
5. Requests pendentes na fila encerradas ou canceladas

Estado: `APROVADA → CONCLUIDA`

Sem todos os 5 itens, a demanda **não está pronta**.

---

## Regras Transversais

### Hierarquia de fontes de verdade (seção 2.4.1)

1. Requisito original (imutável)
2. Critérios de Aceite (CA-XXX)
3. Decisões APROVADAS
4. Contratos
5. Restrições explícitas
6. Regras de negócio formalizadas
7. Código existente (comportamento observado, não intenção)
8. Convenções do projeto
9. Inferências necessárias (último recurso, sempre registradas)

Fonte inferior nunca contradiz superior. Conflito no mesmo nível → registrar e escalar.

### Vocabulário (distinções críticas)

| Classe | Idioma | Exemplos |
|--------|--------|----------|
| Estado da demanda | PT, feminino | `APROVADA`, `CONCLUIDA`, `BLOQUEADA` |
| Token de saída (mensagem) | PT, masculino | `APROVADO`, `REPROVADO`, `BLOQUEIO` |
| Tipo de mensagem | EN | `REQUEST`, `RESPONSE`, `HANDOFF` |

**Não intercambiáveis.** `APROVADA ≠ APROVADO`, `BLOQUEADA ≠ BLOQUEIO ≠ BLOQUEADO`.

### Modelos

Níveis lógicos: `ECONOMICO | INTERMEDIARIO | AVANCADO`

- Começar pelo menor nível suficiente
- Escalar por evidência, nunca por preferência
- Ordem de investigação antes de escalar: contexto → instrução → responsabilidade → retry → troca de modelo no mesmo nível → upgrade
- Falha localizada → escalar só o agente afetado, não toda a demanda

### Persistência

- **Nunca confiar na memória de conversa**
- Plano: `.ai/docs/plans/REQ-XXX.md`
- Eventos: `.ai/docs/runtime/events/REQ-XXX.md` (append-only)
- Fila: `.ai/docs/runtime/queue/REQ-XXX-queue.md`
- Artefatos: `.ai/docs/artifacts/` (decisões, contratos, implementação, validação)
- Tudo com IDs rastreáveis

### Permissões

| Agente | Modifica código? | Aprova? |
|--------|-----------------|---------|
| Orquestrador | NÃO | NÃO |
| Skills | NÃO | NÃO |
| Implementador | **SIM** (único) | NÃO |
| Validador | NÃO | **SIM** (único) |

### Eventos

- Schema fixo: `EVT-XXX`, timestamp ISO 8601 com fuso, tipo (enum), origem, destino, ciclo, tentativa, estado anterior/atual, referências, resumo, evidências, próxima ação
- **Append-only** — nunca modificar eventos históricos
- **Sem chain-of-thought** — só fatos e evidências
- Eventos mínimos obrigatórios por demanda: `DEMANDA_CRIADA`, `ESTADO_ALTERADO` (cada transição), `AGENTE_SELECIONADO/INICIADO/CONCLUIDO`, `DECISAO_CRIADA`/`CONTRATO_CRIADO`, `HANDOFF_CRIADO/RECEBIDO`, `PACOTE_PRONTO`, `IMPLEMENTACAO_INICIADA/CONCLUIDA`, `TESTE_EXECUTADO`/`BUILD_EXECUTADO`, `VALIDACAO_INICIADA/CONCLUIDA`, `APROVADO`/`REPROVADO`, `DEMANDA_CONCLUIDA`

### Framework Evolution

- Não modificar o framework para corrigir caso isolado
- Mudanças exigem: evidência de problema real, decision ID (`SKILL-DECISION-`/`ORCH-DECISION-`/`PROTOCOL-DECISION-`), validação completa (caso original + similar + não relacionado), documentação atualizada

---

## Fluxo Visual

```
REQUISITO
    ↓
REQ-XXX + PLANO + EVT-001
    ↓
EM_ANALISE → Entendimento → CAs
    ↓
PLANEJADA → Descoberta → Classificação
    ↓
AGUARDANDO_ESPECIALISTAS → Seleção de Skills → Grafo
    ↓
EM_ANALISE_ESPECIALIZADA → Skills executam (paralelo/sequência)
    ↓
AGUARDANDO_CONSOLIDACAO → Orquestrador consolida
    ↓
PRONTA_PARA_IMPLEMENTACAO → Pacote de Implementação
    ↓
EM_IMPLEMENTACAO → Implementador → Testes → Build
    ↓
AGUARDANDO_VALIDACAO → HANDOFF_CHECK
    ↓
EM_VALIDACAO → Validador
    ↓
 ┌── APROVADA ──→ CONCLUIDA (relatório + KNW + eventos)
 ↓
REPROVADA → AGUARDANDO_CORRECAO → correção localizada → EM_IMPLEMENTACAO
    ↓
    (max 3 ciclos → LOOP_DETECTADO → BLOQUEADA)
```

---

*Canônico: `.ai/pua/protocol/protocolo.md`. Em divergência, protocolo.md vence.*






