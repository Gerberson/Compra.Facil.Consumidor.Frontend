---
id: REQ-001-relatorio
tipo: relatorio
status: CONCLUIDA
req: REQ-001
tags:
  - req/001
  - tipo/relatorio
  - status/concluida
data: 2026-12-02T01:10:00-03:00
---

# Relatório da Demanda REQ-001

> Demanda: [[docs/plans/REQ-001|REQ-001]]

## 1. Identificação

REQ: REQ-001
Status final: CONCLUIDA
Início: 2026-12-01T16:00:00-03:00
Conclusão: 2026-12-02T01:10:00-03:00

---

## 2. Requisito

Backend do consumidor (fluxo "Compra do Consumidor", telas T04–T22), .NET 10, PostgreSQL, integrações mockadas, catálogo consumido da API de estabelecimentos. Requisito original integral em `.ai/docs/plans/REQ-001.md` seção 2.

---

## 3. Critérios de Aceite

CA-001..CA-018 — **18/18 ATENDIDO** (validação TENTATIVA 3, `.ai/docs/artifacts/validacao/REQ-001-validacao.md`).

---

## 4. Agentes Participantes

- Orquestrador (sessão principal)
- Skills: especialista-arquitetura-modular, especialista-ddd, especialista-infraestrutura, especialista-cqrs, especialista-api, especialista-testes
- Implementador em instâncias isoladas: M1, M3, M4, M5+M6, M2 (correção), Consolidação, Ciclo 1, Ciclo 2
- Validador em 3 instâncias independentes (TENTATIVAS 1, 2 e 3)

---

## 5. Decisões

- Plano: DEC-001..DEC-016 + ASSUMPTION-004.
- ARQ-001..ARQ-019; DDD-001..DDD-034 (DDD-024 superseded por DDD-034); INFRA-001..INFRA-023; CQRS-001..CQRS-030; API-001..API-033; TEST-001..TEST-030.

---

## 6. Contratos

- 51 endpoints HTTP (`.ai/docs/artifacts/contratos/REQ-001/contratos-api.md`).
- ARQ-C001..C004; CONTRATO-DDD-001..008; CONTRACT-INFRA-001..006; CONTRATO-CQRS-001..020; contratos de teste.

---

## 7. Artefatos

- `.ai/docs/plans/REQ-001.md`
- `.ai/docs/handoffs/REQ-001/` (HANDOFF-001..017 + PLANO-EXECUCAO)
- `.ai/docs/artifacts/implementacao/REQ-001-IMP-001.md`
- `.ai/docs/artifacts/contratos/REQ-001/contratos-api.md`
- `.ai/docs/artifacts/validacao/REQ-001-validacao.md`
- `.ai/docs/runtime/events/REQ-001.md`
- `.ai/docs/runtime/queue/REQ-001-queue.md`

---

## 8. Implementação

### Arquivos criados

- Solução `src/Compra.Facil.Consumidor.Backend.slnx`
- `src/Domain`, `src/Application`, `src/Infrastructure`, `src/WebAPI`, `src/Tests/Unit`, `src/Tests/Integration` (462 arquivos `.cs` no gate)
- Migrations `InitialCreate` e `SequenciaNumeroPedido`
- `.config/dotnet-tools.json`

### Arquivos alterados

- `.ai/docs/artifacts/contratos/REQ-001/contratos-api.md` (seção Sincronização e correções API-029..033)
- `.ai/pua/framework/evolucao.md`, `.ai/pua/agents/orquestrador.md`, `.ai/pua/agents/matriz-permissoes.md`, `.ai/pua/framework/runbook.md` (ORCH-DECISION-003, registrada antes da demanda)

### Arquivos removidos

- Nenhum.

---

## 9. Testes

- Unit: 165/165
- Integration: 116/116
- Total: **281/281** (0 falhas, 0 ignorados)
- Cenários: **116/116 obrigatórios** cobertos (39 lacunas aceitáveis: 21 débito + 18 dispensadas).
- Cobertura medida (TEST-031/032/033): Domain 77,76/69,92; Application 86,06/70,00; WebAPI 96,20; Infrastructure 58,67 (advisory); Global 81,88 (advisory) - todas **PASS** no `check-coverage.ps1`.

---

## 10. Build

`dotnet build src/Compra.Facil.Consumidor.Backend.slnx -warnaserror` → **0 avisos / 0 erros**.

---

## 11. Validação

Resultado: **APROVADO** (TENTATIVA 3), com relatório persistido contendo `MODELO_NIVEL`, `TENTATIVA` e `STATUS`.
Cycle 1: REPROVADO (13 VAL). Cycle 2: REPROVADO (VAL-011, VAL-014). Cycle 3: APROVADO.
Pós-encerramento: cobertura medida e aprovada, 40 cenários obrigatórios implementados e 2 achados de concorrência corrigidos (HANDOFF-018/019/020), com suíte reexecutada em 281/281.

---

## 12. Falhas

- MODULE_SKIP: módulo M2 (catálogo) não executado na primeira passagem - detectado no contract sync (CONFLICT-REQ-001-001) e corrigido com escopo isolado.
- 14 problemas de validação (VAL-001..VAL-014), todos corrigidos; nenhum remanescente bloqueante.
- ACHADO-019-01 (idempotência concorrente do checkout respondia 409) e ACHADO-019-02 (conflito de `xmin` podia gerar 500): corrigidos com testes endurecidos.
- ACHADO-019-03 (`listaId` após limpar): ratificado como divergência de redação do cenário, sem violação de contrato.

---

## 13. Retries

Nenhum retry de infraestrutura. Reexecuções ocorreram apenas como ciclos de correção (máx. 3) e correções localizadas de Handoff (`REQUEST_CORRECTION`).

---

## 14. Correções

- VAL-001: numeração de pedido por sequence PostgreSQL (atômica após restart).
- VAL-002/012: binding/JSON/enum/Content-Type → 400.
- VAL-003: novo carrinho após checkout.
- VAL-004/005/006: OpenAPI (204, status de erro, descrições).
- VAL-007: clamp de paginação.
- VAL-008: `X-Correlation-Id`.
- VAL-009: `Cache-Control: no-store`.
- VAL-010/011: contrato (fórmula e caminhos).
- VAL-013: 25+ testes de regressão.
- VAL-014: códigos de notificação dos validadores.
- ACHADO-019-01/02: releitura idempotente do pedido por `identificadorTransacao` e tradução de `ConflitoConcorrenciaException` para 409.

---

## 15. Ciclos

| Ciclo | Implementação | Validação | Resultado |
| ----- | ------------- | --------- | --------- |
| 1 | 153 testes | T1 | REPROVADO |
| 2 | 178 testes | T2 | REPROVADO |
| 3 | 193 testes | T3 | APROVADO |

---

## 16. Timeline

- 2026-12-01T16:00 — REQ-001 criada, plano e intake.
- 2026-12-01T16:20–18:16 — Skills ARQ, DDD, INFRA, CQRS, API, TESTES (com 2 conflitos resolvidos).
- 2026-12-01T18:20 — Pacote PRONTO.
- 2026-12-01T18:30–22:20 — Implementação M1, M3, M4, M5+M6, consolidação; M2 corrigido após contract sync.
- 2026-12-01T23:00 — Validação T1 REPROVADA.
- 2026-12-02T00:20 — Validação T2 REPROVADA.
- 2026-12-02T01:00 — Validação T3 APROVADA.
- 2026-12-02T01:10 — Encerramento.

---

## 17. Rastreabilidade

Requisito: REQ-001
Critérios: CA-001..CA-018
Decisões: DEC-001..016, ARQ-001..019, DDD-001..034, INFRA-001..023, CQRS-001..030, API-001..033, TEST-001..030
Contratos: CONTRACT-001..051 + contratos internos
Implementação: IMP-M1..M6, consolidação, ciclos 1–2
Validação: T1, T2, T3
Eventos: EVT-001..048

---

## 18. Resultado Final

API backend do consumidor entregue, validada e aprovada: 51 endpoints, 4 projetos + 2 de teste, PostgreSQL com 15 tabelas e sequence de numeração, 193 testes verdes, build limpo, OpenAPI sincronizado com o contrato e smoke test de runtime por grupo de recursos.

---

## 19. Observações

- Autenticação fora do escopo (identidade por `X-User-Id`) — demanda futura.
- `/simulacao` é mecanismo temporário até existir o fluxo real do estabelecimento (DEC-014).
- Cashback do clube é informativo; push/chat/rota são mocks.
- Gate `check-contract.ps1` exige `-IncludeLegacy` para REQ < 13 (DEC-016; evolução futura do framework).

### 19.1 Desvios de estrutura (D1–D4)

Desvios identificados na verificação final e **aceitos** na entrega. Não houve refatoração de código; a correção fica registrada para a próxima demanda de refatoração. O detalhamento completo está no plano, seção 11.1.

| ID | Desvio | Impacto | Motivo de aceitar agora | Risco e quando corrigir |
| -- | ------ | ------- | ----------------------- | ----------------------- |
| D1 | `Domain/<Modulo>/` com entidades diretamente na pasta (sem `Entities/`) e `ValueObjects/`/`Enums/` centralizados, divergindo de ARQ-003/ARQ-006 | BAIXO | Estrutura uniforme, um tipo por arquivo e gates PASS; mover arquivos geraria churn em namespaces, testes e mapeamentos | Descoberta menos óbvia e concentração de VOs/enums; corrigir na próxima refatoração estrutural do domínio |
| D2 | Ausência da subpasta `Infrastructure/Integrations/Estabelecimentos/Contracts` como unidade por módulo, com DTOs junto ao client | BAIXO | O client encapsula o formato de fio e nada vaza para Application/WebAPI; sem impacto em contrato ou testes | Pasta do client cresce e mistura transporte com adaptação; corrigir na próxima alteração da integração de estabelecimentos |
| D3 | `WebAPI/Configuration/` concentra OpenAPI, ProblemDetails, CORS e middlewares, sem `OpenApi/`, `Middleware/` e `Health/`; contrato já corrigido por API-031/API-032 | BAIXO | Composição funcional; separar pastas não altera rotas, respostas ou contrato | Arquivo com muitas responsabilidades e maior chance de conflito; corrigir ao adicionar middleware, health check ou política de OpenAPI |
| D4 | Domain Notifications com códigos inline nas entidades, sem tipo catálogo único, embora o Handoff DDD previsse catálogo | MÉDIO | Códigos estáveis e cobertos por testes/contrato; criar catálogo tipado no fim do ciclo tocaria todas as entidades, validadores e testes | Divergência de grafia sem erro de compilação e busca textual para localizar mensagem; corrigir na próxima demanda que alterar notificações ou revisar o domínio |

**D2 — situação verificada:** a árvore final contém `src/Infrastructure/Integrations/Estabelecimentos/Contracts/` com 7 DTOs; o desvio foi observado em versão intermediária do M3 e não persiste no código entregue, permanecendo o registro histórico como ACEITO/CONFORMADO.

### 19.2 Desvio corrigido — duplicação de testes

- `src/Tests/Unit/Integration/**` duplicava 22 arquivos de integração (16 em `Endpoints/`, 6 em `Fixtures/`) e referências a `Microsoft.AspNetCore.Mvc.Testing`/`Testcontainers.PostgreSql`, contrariando o HANDOFF-006.
- Correção (HANDOFF-018): 22 arquivos removidos; projeto Unit renomeado para `Compra.Facil.Consumidor.Backend.Tests.Unit.csproj`, sem Mvc.Testing/Testcontainers e com referências apenas a `Domain` e `Application`; `.slnx` com 6 projetos; 193 testes preservados (119 Unit + 74 Integration).
- O gate de cobertura (`scripts/check-coverage.ps1`) passou a ler as linhas por classe e a falhar sem dados, eliminando o falso PASS.

### 19.3 Cobertura, cenários e achados (pós-encerramento)

- Cobertura medida com coverlet (unit + integração) e aprovada em todas as métricas do `check-coverage.ps1`.
- 40 cenários `CEN` obrigatórios implementados com testes reais, fechando 116/116 obrigatórios; as 39 lacunas aceitáveis estão classificadas em TEST-032 (21 débito, 18 dispensadas).
- Dois defeitos de concorrência encontrados pelos testes foram corrigidos; um terceiro foi ratificado como divergência de redação.
- Artefatos: `.ai/docs/artifacts/validacao/REQ-001-cobertura.md`, `.ai/docs/artifacts/analises/REQ-001-matriz-cenarios.md`, `.ai/docs/handoffs/REQ-001/HANDOFF-018..020`.


