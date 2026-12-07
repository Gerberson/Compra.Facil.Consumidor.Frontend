---
id: execucao-final
tipo: protocolo
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/protocolo
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Protocolo Final de Execução de Demandas

## 1. Objetivo

Definir o fluxo operacional completo para executar uma demanda desde o recebimento do requisito até sua aprovação final.

Este protocolo integra:

- requisitos;
- critérios de aceite;
- Orquestrador;
- descoberta;
- seleção de Skills;
- contexto;
- Requests;
- execução;
- Handoffs;
- decisões;
- contratos;
- pacote de implementação;
- Implementador;
- testes;
- build;
- Validador;
- correções;
- falhas;
- ciclos;
- observabilidade;
- governança;
- política de modelos;
- permissões;
- memória de projeto.

---

# 2. Princípio

Toda demanda deve possuir:

```text
REQ-XXX
```

e um plano persistente:

```text
.ai/docs/plans/REQ-XXX.md
```

O plano é o estado persistente da demanda.

O runtime pode ser interrompido sem perder o estado da execução.

---

# 3. Fontes de verdade

A hierarquia canônica é definida em `.ai/pua/protocol/protocolo.md` seção 2.4.1:

```text
REQUISITO
    >
CRITÉRIOS DE ACEITE
    >
DECISÕES APROVADAS
    >
CONTRATOS
    >
RESTRIÇÕES EXPLÍCITAS
    >
REGRAS DE NEGÓCIO FORMALIZADAS
    >
CÓDIGO EXISTENTE (COMPORTAMENTO OBSERVADO)
    >
CONVENÇÕES DO PROJETO
    >
INFERÊNCIAS NECESSÁRIAS (REGISTRADAS)
```

Nenhum agente deve contrariar uma fonte superior sem produzir uma nova decisão formal.

---

# 4. Estados da demanda

Estados principais:

```text
PENDENTE
EM_ANALISE
PLANEJADA
AGUARDANDO_ESPECIALISTAS
EM_ANALISE_ESPECIALIZADA
AGUARDANDO_CONSOLIDACAO
PRONTA_PARA_IMPLEMENTACAO
EM_IMPLEMENTACAO
AGUARDANDO_VALIDACAO
EM_VALIDACAO
APROVADA
CONCLUIDA
AGUARDANDO_CORRECAO
BLOQUEADA
CONFLITO
FALHA
AGUARDANDO_RECUPERACAO
RECUPERANDO
LOOP_DETECTADO
ESCALADA
CANCELADA
```

A lista canônica completa e suas transições estão definidas em `.ai/pua/protocol/estados.md`.

Transições inválidas não devem ser executadas.

Em caso de divergência, prevalece `.ai/pua/protocol/protocolo.md`.

---

# 5. Fase 1 — Recebimento

Ao receber uma demanda:

1. gerar REQ-XXX;
2. preservar o requisito original;
3. criar plano;
4. registrar evento;
5. definir estado `PENDENTE`.

Não alterar o requisito original.

---

# 6. Fase 2 — Entendimento

O Orquestrador deve:

1. entender o objetivo;
2. identificar escopo;
3. identificar fora do escopo;
4. identificar critérios de aceite;
5. identificar dependências;
6. identificar restrições;
7. identificar dúvidas;
8. identificar riscos.

Se houver ambiguidade crítica:

```text
BLOCK
```

A demanda não deve avançar utilizando suposições não autorizadas.

---

# 7. Fase 3 — Critérios de aceite

Cada comportamento verificável deve possuir um critério.

Formato:

```text
CA-001
CA-002
CA-003
```

Cada CA deve ser:

* específico;
* verificável;
* relacionado ao requisito;
* utilizado durante a validação.

Não criar critérios que alterem o requisito.

---

# 8. Fase 4 — Descoberta do projeto

Executar descoberta proporcional à demanda.

Identificar somente o necessário:

* solução;
* projetos;
* módulos;
* camadas;
* arquivos relevantes;
* dependências;
* domínio;
* aplicação;
* API;
* infraestrutura;
* testes;
* convenções;
* pontos de extensão;
* riscos.

Não analisar o projeto inteiro sem necessidade.

---

# 9. Fase 5 — Classificação

Classificar a demanda:

```text
SIMPLES
MEDIA
COMPLEXA
```

### SIMPLES

Características:

* escopo pequeno;
* baixo risco;
* poucas dependências;
* comportamento conhecido;
* alteração localizada.

### MEDIA

Características:

* múltiplos componentes;
* algumas dependências;
* necessidade de análise estrutural;
* mais de uma Skill potencialmente envolvida.

### COMPLEXA

Características:

* múltiplos módulos;
* impacto arquitetural;
* múltiplas especialidades;
* decisões relevantes;
* alto risco;
* integração complexa;
* grande potencial de regressão.

A profundidade deve ser proporcional ao risco.

---

## 9.1 Fast-path SIMPLES (gate obrigatório)

Para demandas classificadas como SIMPLES, o Orquestrador pode usar o fast-path
que pula Pacote de Implementação consolidado, Handoffs multi-especialistas e
events detalhados, desde que **todos** os critérios do gate abaixo sejam
atendidos:

1. Demanda classificada SIMPLES.
2. Arquivos afetados ≤ 3.
3. Sem mudança de contrato de API.
4. Sem novo comportamento de domínio.
5. Sem dependência entre módulos.
6. Sem risco de regressão identificado.
7. Sem conflito com decisão existente.
8. Critérios de aceite deriváveis diretamente do requisito.
9. A demanda **NÃO** cria nem altera regras de negócio (entidades, agregados,
   value objects, invariantes, Domain Notifications, contratos de domínio). Se
   criar/alterar qualquer desses elementos, o fast-path é proibido — pipeline
   completo obrigatório, mesmo sendo classificada SIMPLES
   (PROTOCOL-DECISION-012).

Se todos os critérios forem atendidos:

Pipeline reduzido:

```text
ORQUESTRADOR (plan mínimo: seções 1–5 e 28 do template)
    ↓
IMPLEMENTADOR (recebe contexto direto, sem Pacote formal)
    ↓
VALIDADOR
    ↓
APROVADA → CONCLUIDA
```

Artifacts mínimos:

- `.ai/docs/plans/REQ-XXX.md` com seções 1–5 e 28 preenchidas.
- `.ai/docs/runtime/events/REQ-XXX.md` com `EVT-001 DEMANDA_CRIADA` e `EVT-002 DEMANDA_CONCLUIDA`.
- Handoff `IMPLEMENTACAO` + Handoff `VALIDACAO` (formato compacto).
- Sem `Pacote de Implementação` formal; sem handoffs consolidados de Skills.

### 9.1.1 Template de plano por classificacao

O template do plano depende da classificacao da demanda:

| Classificacao | Template | Secoes |
|---|---|---|
| SIMPLES (gate de 8+1 criterios aprovado) | `.ai/pua/templates/plano-demanda-fast.md` | 17 |
| MEDIA / COMPLEXA | `.ai/pua/templates/plano-demanda.md` | 31 |

A classificacao e registrada no plano (secao 1 do template). Se o fast-path for
usado, o plano deve listar os 8+1 criterios satisfied — a ausencia dessa lista
e lacuna de rastreabilidade.

O `PLANO-EXECUCAO.md` (PROTOCOL-DECISION-011) permanece como o artefato
procedural em ambos os casos; o plano de demanda **nao** substitui essa sequencia.

Se **qualquer** critério do gate falhar, a demanda usa o pipeline completo
normal, mesmo sendo classificada como SIMPLES.

O Orquestrador deve registrar no plan a decisão de fast-path e o motivo.

---

## 9.2 Proporcionalidade

Mesmo no pipeline completo, o Orquestrador deve selecionar o menor conjunto de
Skills capaz de tratar os riscos relevantes. Não executar Skills por padrão.

---

# 10. Fase 6 — Seleção de Skills

Consultar:

```text
.ai/pua/agents/catalogo-agentes.md
.ai/pua/agents/regras-selecao-especialistas.md
.ai/pua/agents/roteamento-especialistas.md
```

Selecionar somente as Skills necessárias.

Não executar todas as Skills por padrão.

---

# 11. Fase 7 — Grafo de execução

Definir:

* Skills necessárias;
* dependências;
* ordem;
* paralelismo;
* contexto necessário;
* próximo agente.

Exemplo:

```text
             ┌── API ───────┐
REQUISITO ───┼── DDD ───────┼──> CONSOLIDAÇÃO
             └── TESTES ────┘
```

Quando houver dependência:

```text
DDD
 ↓
CQRS
 ↓
API
```

Skills independentes podem executar em paralelo.

---

# 12. Fase 8 — Preparação do contexto

Para cada Skill, fornecer somente:

* requisito;
* critérios relevantes;
* escopo;
* contexto necessário;
* decisões relevantes;
* contratos relevantes;
* regras;
* restrições;
* arquivos relevantes;
* dependências.

Não enviar contexto irrelevante.

Se faltar informação:

```text
CONTEXT_REQUEST
```

---

# 13. Fase 9 — Execução das Skills

Toda Skill deve seguir:

```text
REQUEST
   ↓
VALIDAR ENTRADA
   ↓
ANALISAR
   ↓
PRODUZIR DECISÕES
   ↓
PRODUZIR CONTRATOS
   ↓
PRODUZIR REGRAS
   ↓
IDENTIFICAR RISCOS
   ↓
VALIDAR SAÍDA
   ↓
HANDOFF
```

Skills não implementam código.

---

# 14. Fase 10 — Recebimento dos Handoffs

O Orquestrador deve verificar:

* status;
* decisões;
* contratos;
* regras;
* riscos;
* bloqueios;
* conflitos;
* evidências;
* próxima ação.

Um Handoff inválido deve ser rejeitado para correção.

---

# 15. Fase 11 — Consolidação

O Orquestrador deve consolidar:

```text
REQUISITO
+
CRITÉRIOS
+
DECISÕES
+
CONTRATOS
+
REGRAS
+
RESTRIÇÕES
+
DEPENDÊNCIAS
+
TESTES
+
RISCOS
```

Não criar uma nova arquitetura durante a consolidação.

A consolidação organiza decisões existentes.

---

# 16. Fase 12 — Conflitos

Quando houver decisões conflitantes:

1. identificar conflito;
2. preservar as decisões originais;
3. identificar autoridades;
4. registrar evidências;
5. encaminhar ao responsável;
6. criar nova decisão quando resolvido.

Nunca escolher arbitrariamente.

---

# 17. Fase 13 — Verificação de prontidão

Antes de implementar:

```text
REQUIREMENT_OK
CA_OK
DECISIONS_OK
CONTRACTS_OK
RULES_OK
SCOPE_OK
DEPENDENCIES_OK
CONFLICTS_RESOLVED
BLOCKS_RESOLVED
CONTEXT_OK
PLANO_HANDOFFS_OK (PROTOCOL-DECISION-015)
```

Somente quando todos os itens necessários estiverem atendidos:

```text
PRONTA_PARA_IMPLEMENTACAO
```

## 17.1 Gate plano de execução × handoffs (PROTOCOL-DECISION-015)

Antes de emitir `PACOTE_PRONTO`, o Orquestrador verifica:

1. cada etapa do `PLANO-EXECUCAO.md` possui handoff correspondente;
2. todos os contratos da demanda têm implementação mapeada no artefato
   `.ai/docs/handoffs/REQ-XXX/HANDOFF-NNN-IMP-map.md` (PROTOCOL-DECISION-008).

Lacuna em qualquer item ⇒ `REQUEST_CORRECTION` e o pacote não é emitido. Se a
lacuna impedir a execução e não houver decisão registrada que a supra, a demanda
vai para `BLOQUEADA`.

---

# 18. Fase 14 — Pacote de Implementação

Criar um único:

```text
PACOTE DE IMPLEMENTAÇÃO
```

O pacote deve conter:

* requisito;
* critérios;
* escopo;
* fora do escopo;
* decisões;
* contratos;
* regras;
* restrições;
* dependências;
* arquivos relevantes;
* testes esperados;
* riscos;
* dúvidas;
* bloqueios;
* critérios de conclusão;
* Handoffs.

O Implementador recebe o pacote consolidado.

---

# 19. Fase 15 — Implementação

Somente o Implementador pode modificar código.

Fluxo:

```text
PACOTE
   ↓
IMPLEMENTADOR
   ↓
CÓDIGO
   ↓
TESTES
   ↓
BUILD
   ↓
HANDOFF
```

O Implementador deve:

* analisar o código existente;
* respeitar decisões;
* respeitar contratos;
* respeitar escopo;
* implementar mudança mínima;
* criar/alterar testes;
* executar testes;
* executar build;
* executar o **smoke test de runtime** (seção 19.1);
* registrar problemas.

## 19.1 Smoke test de runtime (obrigatório — PROTOCOL-DECISION-001)

Antes de declarar `IMPLEMENTADO`, o Implementador DEVE executar a aplicação e
registrar evidências de runtime. Build e testes unitários **não** são suficientes.

Checklist mínimo:

1. A aplicação inicia sem erro fatal.
2. `GET /openapi/v1.json` retorna 200 e contém exemplos (quando houver API).
3. Ao menos 1 endpoint de leitura e 1 de escrita exercitados por grupo de recursos.
4. Quando houver banco de dados: migrations aplicadas (`dotnet ef database update`)
   e ausência de migrations pendentes (`dotnet ef migrations list`).

> **Perfil tecnológico** (PROTOCOL-DECISION-043): os itens acima são a referência
> .NET. O que vale é o equivalente declarado em
> `.ai/docs/artifacts/projeto/perfil-tecnologico.md` (contrato:
> `framework/perfil-tecnologico.md`). Item sem equivalente declarado ⇒
> `NÃO APLICÁVEL` justificado no Handoff.

As evidências (comandos executados e resultado) DEVEM constar no Handoff de
Implementação e no evento `IMPLEMENTACAO_CONCLUIDA`. Sem as evidências, o
`HANDOFF_CHECK` retorna `REQUEST_CORRECTION` e o estado **não** transita para
`AGUARDANDO_VALIDACAO`.

---

# 20. Fase 16 — HANDOFF_CHECK da implementação

O Orquestrador executa `HANDOFF_CHECK` (permissão distinta de `VALIDATE`) para
verificar a completude estrutural do Handoff do Implementador.

Deve conter:

* arquivos alterados;
* comportamento implementado;
* testes;
* build;
* problemas;
* decisões aplicadas;
* contratos aplicados;
* riscos;
* próxima ação.

Verificações adicionais obrigatórias (quando aplicável):

* **migrations**: arquivos de migration existem em `Migrations/`
  e `EnsureCreatedAsync` não aparece no codebase;
* **DI sem duplicação**: `AddDbContext` aparece exatamente uma vez;
* **estrutura de pastas**: todos os projetos estão em `src/`
  conforme a SKILL.md relevante da especialidade acionada;
* **startup**: o Implementador declarou ter verificado que a
  aplicação inicia sem erro (a verificação funcional é do
  Validador, mas o HANDOFF_CHECK deve confirmar que o
  Implementador testou o startup);
* **smoke test de runtime**: o Handoff contém as evidências do
  seção 19.1 (startup, `/openapi/v1.json` quando houver API, 1 leitura
  + 1 escrita por grupo, migrations aplicadas). Ausência ⇒
  `REQUEST_CORRECTION`.
* **contrato canônico de API** (PROTOCOL-DECISION-013): quando houver API, o
  artefato `.ai/docs/artifacts/contratos/REQ-XXX/contratos-api.md` deve existir e
  passar em `pwsh scripts/check-contract.ps1`. Ausência ou falha ⇒
  `REQUEST_CORRECTION`.
* **estrutura de arquivos** (PROTOCOL-DECISION-014): `pwsh scripts/check-type-file-match.ps1`
  deve retornar `PASS` (um tipo público por arquivo, nome igual ao arquivo).
  Falha ⇒ `REQUEST_CORRECTION`.
* **vault Obsidian** (PROTOCOL-DECISION-021): `pwsh scripts/check-vault.ps1`
  deve retornar `PASS` (frontmatter obrigatório, wikilinks resolvidos e tags
  válidas em `.ai/`). Falha ⇒ `REQUEST_CORRECTION`.
* **plano de execução × handoffs** (PROTOCOL-DECISION-015): cada etapa do
  `PLANO-EXECUCAO.md` tem handoff correspondente e cada contrato da demanda tem
  implementação mapeada em `HANDOFF-NNN-IMP-map.md`. Lacuna ⇒ `REQUEST_CORRECTION`.
* **cobertura medida** (PROTOCOL-DECISION-017): quando a estratégia de testes
  declarar metas, o artefato de medição produzido por `scripts/check-coverage.ps1`
  deve existir. Ausência ⇒ `REQUEST_CORRECTION`.

Se estiver incompleto (faltando campos obrigatórios, evidência mínima ou
próxima ação), o Orquestrador retorna a Request ao Implementador:

```text
REQUEST_CORRECTION
```

`HANDOFF_CHECK` NÃO substitui a validação funcional do Validador.

---

# 21. Fase 17 — Validação

O Validador recebe:

* requisito;
* critérios;
* decisões;
* contratos;
* regras;
* implementação;
* testes;
* build;
* arquivos alterados;
* Handoff.

O Validador deve verificar cada CA individualmente.

---

# 22. Fase 18 — Resultado da validação

Cada critério deve receber:

```text
ATENDIDO
NÃO_ATENDIDO
NÃO_VALIDÁVEL
NÃO_APLICÁVEL
```

A validação final pode ser:

```text
APROVADO
REPROVADO
BLOQUEADO
```

Somente o Validador pode produzir:

```text
APROVADO
```

## 22.1 Checkpoint de separação de papéis (PROTOCOL-DECISION-003)

A transição `AGUARDANDO_VALIDACAO → APROVADA` exige:

1. Relatório de validação **persistido** (`.ai/docs/artifacts/validacao/` ou
   `.ai/docs/artifacts/decisoes/REQ-XXX-validacao.md`) com os campos de transparência
   `MODELO_NIVEL`, `TENTATIVA` e `STATUS`.
2. Identificação do Validador distinta da do Implementador.

Sem o relatório persistido, o evento `APROVADO` é inválido e o estado não
transita. Critérios operacionais `NÃO_VALIDÁVEL` impedem `APROVADO` sem
escalada explícita do usuário registrada como decisão.

## 22.2 Gates antes de APROVADO

Além dos critérios de aceite, a transição para `APROVADA` exige:

1. **Plano de execução × handoffs** (PROTOCOL-DECISION-015): o gate da Fase 13
   permanece válido na entrega — cada etapa do plano tem handoff correspondente
   e todos os contratos têm implementação mapeada. Lacuna ⇒ `REPROVADO` com
   `VAL-XXX` ALTO.
2. **Cobertura medida** (PROTOCOL-DECISION-017): quando o `PLANO-EXECUCAO.md` ou
   o Handoff de Testes declarar metas, o Validador executa
   `pwsh scripts/check-coverage.ps1 -Path .ai/docs/artifacts/validacao/REQ-XXX-coverage`
   e registra a saída em artefato de validação. Meta bloqueante não atingida
   impede `APROVADO`, salvo decisão registrada do Orquestrador (regra
   anti-inflação TEST-R017).

---

# 23. Fase 19 — Reprovação

Quando houver reprovação:

1. registrar problema;
2. classificar severidade;
3. identificar causa;
4. identificar responsabilidade;
5. definir ação;
6. encaminhar ao Orquestrador.

Não reiniciar toda a demanda automaticamente.

---

# 24. Fase 20 — Correção localizada

O Orquestrador deve selecionar somente os agentes necessários para corrigir o problema.

Exemplo:

```text
Validador
   ↓
Problema DDD
   ↓
DDD
   ↓
Implementador
   ↓
Validador
```

Outro exemplo:

```text
Validador
   ↓
Problema API
   ↓
API
   ↓
Implementador
   ↓
Validador
```

Problemas localizados não devem provocar nova execução de todas as Skills.

---

# 25. Fase 21 — Controle de ciclos

Cada ciclo possui:

```text
CICLO
TENTATIVA
```

Exemplo:

```text
CICLO 1
  Implementação
  Validação

CICLO 2
  Correção
  Implementação
  Validação
```

Se o mesmo problema persistir sem progresso após `MAX_CICLOS = 3` ciclos (ver `.ai/pua/protocol/ciclos.md`):

```text
LOOP_DETECTADO
```

A execução deve ser interrompida para investigação. Se não houver caminho seguro, transitar para `BLOQUEADA`.

---

# 26. Fase 22 — Limite de execução

Retries automáticos devem ser limitados.

Retry é adequado para:

* timeout;
* falha transitória;
* falha temporária de infraestrutura;
* interrupção;
* erro operacional recuperável.

Retry não resolve:

* requisito ambíguo;
* conflito;
* falta de contexto;
* decisão incorreta;
* responsabilidade errada.

---

# 27. Fase 23 — Escalonamento de modelo

Utilizar:

```text
ECONOMICO
INTERMEDIARIO
AVANCADO
```

Começar pelo menor nível suficiente.

Escalonar somente quando houver evidência.

Ordem:

```text
CONTEXTO
   ↓
INSTRUÇÃO
   ↓
RESPONSABILIDADE
   ↓
RETRY
   ↓
TROCA DE MODELO
   ↓
UPGRADE
   ↓
BLOQUEIO
```

Não utilizar modelo avançado apenas por preferência.

---

# 28. Fase 24 — Segurança

Aplicar:

```text
.ai/pua/protocol/permissoes.md
.ai/pua/agents/matriz-permissoes.md
```

Regras principais:

```text
Especialista → NÃO modifica código
Implementador → modifica código
Validador → NÃO modifica código
Validador → APROVA
```

Quem não possui autorização não executa a operação.

Em caso de dúvida:

```text
BLOCK
```

---

# 29. Fase 25 — Observabilidade

Registrar eventos relevantes.

Exemplos:

```text
DEMANDA_CRIADA
AGENTE_SELECIONADO
REQUEST_CRIADA
REQUEST_ENVIADA
RESPONSE_RECEBIDA
HANDOFF_CRIADO
DECISAO_CRIADA
CONTRATO_CRIADO
PACOTE_PRONTO
IMPLEMENTACAO_INICIADA
IMPLEMENTACAO_CONCLUIDA
TESTE_EXECUTADO
BUILD_EXECUTADO
VALIDACAO_INICIADA
VALIDACAO_CONCLUIDA
FALHA
RETRY
CORRECAO_SOLICITADA
APROVADO
REPROVADO
```

Não registrar chain-of-thought.

---

# 30. Fase 26 — Memória de projeto

Ao concluir a demanda, avaliar se existe conhecimento reutilizável.

Pode promover:

* arquitetura;
* domínio;
* contratos;
* padrões;
* convenções;
* restrições;
* problemas conhecidos.

Não registrar histórico bruto como memória.

A memória deve representar conhecimento reutilizável.

## 30.1 Sincronização com revisões (ORCH-DECISION-002)

Se alguma decisão da demanda foi revisada (`XXX-001-R1`), o conhecimento
promovido (`KNW-XXX`) correspondente DEVE refletir a decisão vigente. Nenhuma
revisão pode permanecer apenas no plano/artefato sem reconciliação do KNW.

Verificar antes de concluir: existe `KNW` citando decisão superada? Se sim,
atualizar (ou substituir) e registrar a origem.

---

# 30.5 Fase 26.5 — Verificação de OpenAPI/Swagger UI e contratos (obrigatório quando houver API)

Gate obrigatório antes de transitar para `APROVADA`. A ausência de evidência
**impede** a aprovação (não é opcional).

1. Endpoints usam `WithName()`, `WithSummary()`, `WithDescription()` e parâmetros
   tipados (`[FromBody]`, `[FromQuery]`, `IFormFile`) — **nunca** `HttpContext` manual.
2. `Produces<T>()` presente em todo endpoint (schemas de response documentados).
3. Verificação de runtime: `/openapi/v1.json` → 200 e contém exemplos nomeados de
   request e response.
4. **Contract sync check** (PROTOCOL-DECISION-002): comparar o documento OpenAPI
   gerado com o artefato canônico `.ai/docs/artifacts/contratos/REQ-XXX/contratos-api.md`.
   Divergência ⇒ problema `VAL-XXX` severidade ALTO.
5. Documentação OpenAPI segue os padrões .NET 10 de `SKILL-DECISION-013`
   (nunca `WithOpenApi`, que é obsoleto).
6. **Gate estrutural do contrato** (PROTOCOL-DECISION-013): executar
   `pwsh scripts/check-contract.ps1 -Path .ai/docs/artifacts/contratos/REQ-XXX/contratos-api.md`;
   resultado diferente de `PASS` ⇒ `VAL-XXX` ALTO.
7. **Gate de cobertura** (PROTOCOL-DECISION-017): quando a estratégia de testes
   declarar metas, executar `pwsh scripts/check-coverage.ps1 -Path
   .ai/docs/artifacts/validacao/REQ-XXX-coverage` e anexar a saída ao relatório de
   validação. Meta bloqueante não atingida ⇒ `VAL-XXX` ALTO, salvo decisão
   registrada do Orquestrador.

Para demandas sem API, esta fase é `NÃO APLICÁVEL`. A existência de API é
declarada pelo **perfil tecnológico** do projeto (`.ai/docs/artifacts/projeto/perfil-tecnologico.md`,
contrato em `framework/perfil-tecnologico.md` — PROTOCOL-DECISION-043).

---

# 31. Fase 27 — Conclusão

A demanda somente pode ser concluída quando:

```text
REQUISITO_ATENDIDO
+
CRITERIOS_ATENDIDOS
+
DECISOES_VALIDAS
+
CONTRATOS_VALIDOS
+
CONTRATOS_SINCRONIZADOS (quando houver API — PROTOCOL-DECISION-002)
+
TESTES_OK
+
SMOKE_TEST_OK (PROTOCOL-DECISION-001)
+
BUILD_OK
+
VALIDACAO_APROVADA
```

Então:

```text
APROVADA
```

---

# 32. Pós-conclusão

Após aprovação:

1. registrar evento APROVADO;
2. atualizar plano;
3. atualizar relatório;
4. registrar Handoff final;
5. promover conhecimento reutilizável;
6. encerrar Requests pendentes;
7. encerrar sessão;
8. preservar rastreabilidade.

---

# 33. Regra de interrupção

Se a execução for interrompida:

1. carregar sessão;
2. carregar plano;
3. carregar estado atual;
4. carregar Requests;
5. carregar Responses;
6. carregar Handoffs;
7. carregar eventos relevantes;
8. identificar última etapa concluída;
9. continuar da próxima ação.

Não reiniciar a demanda inteira.

---

# 34. Regra de recuperação

Sempre preferir:

```text
CONTINUAR
```

em vez de:

```text
RECOMEÇAR
```

quando houver estado persistido suficiente.

---

# 35. Regra de escopo

Nenhum agente deve ampliar escopo automaticamente.

Se surgir necessidade fora do escopo:

```text
BLOCK
```

ou:

```text
CONFLICT
```

e encaminhar ao Orquestrador.

---

# 36. Regra de responsabilidade

```text
ORQUESTRADOR
    = coordena

SKILL
    = analisa e decide dentro da especialidade

IMPLEMENTADOR
    = implementa

VALIDADOR
    = valida e aprova

CONTROLE DE QUALIDADE
    = verifica o processo
```

Nenhum agente deve assumir a responsabilidade de outro.

---

# 37. Regra de convergência

Todas as decisões devem convergir para:

```text
PACOTE DE IMPLEMENTAÇÃO
```

O pacote deve convergir para:

```text
IMPLEMENTAÇÃO
```

A implementação deve convergir para:

```text
VALIDAÇÃO
```

A validação deve convergir para:

```text
APROVADO
```

ou:

```text
CORREÇÃO
```

---

# 38. Fluxo oficial

```text
REQUISITO
   ↓
REQ-XXX
   ↓
PLANO
   ↓
CRITÉRIOS
   ↓
DESCOBERTA
   ↓
CLASSIFICAÇÃO
   ↓
SELEÇÃO DE SKILLS
   ↓
GRAFO
   ↓
CONTEXTO
   ↓
SKILLS
   ↓
HANDOFFS
   ↓
CONSOLIDAÇÃO
   ↓
CONFLITOS/LACUNAS
   ↓
PACOTE
   ↓
IMPLEMENTADOR
   ↓
IMPLEMENTAÇÃO
   ↓
TESTES
   ↓
BUILD
   ↓
VALIDADOR
   ↓
┌─────────────────┐
│                 │
│    APROVADO     │
│                 │
└────────┬────────┘
         │
         ▼
     CONCLUSÃO


Se REPROVADO:

VALIDADOR
   ↓
PROBLEMA
   ↓
CLASSIFICAÇÃO
   ↓
ROTEAMENTO
   ↓
SKILL NECESSÁRIA
   ↓
IMPLEMENTADOR
   ↓
VALIDADOR
   ↓
APROVADO
```

---

# 39. Regra final

O sistema não deve otimizar para executar o maior número de agentes.

Deve otimizar para:

```text
MENOR CUSTO
+
MENOR CONTEXTO
+
MENOR RETRABALHO
+
MAIOR RASTREABILIDADE
+
MAIOR QUALIDADE
```

A execução deve ser proporcional ao risco da demanda.

---

# 40. Critério final de sucesso

Uma demanda está concluída quando um agente externo consegue verificar:

```text
O que foi pedido?
        ↓
O que precisava ser atendido?
        ↓
Quais decisões foram tomadas?
        ↓
Quais contratos foram definidos?
        ↓
O que foi implementado?
        ↓
Quais testes foram executados?
        ↓
O build passou?
        ↓
Quem validou?
        ↓
Por que foi aprovado?
```

Sem depender do histórico interno de pensamento de nenhum modelo.





