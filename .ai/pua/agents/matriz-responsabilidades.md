---
id: matriz-responsabilidades
tipo: agente
status: ATIVO
versao: "1.0.0"
area: governanca
tags:
  - tipo/agente
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Canonicidade: [[pua/protocol/canonicidade|Canonicidade]]

# Matriz Canônica de Responsabilidades

> Tabela única de **quem pode fazer o quê**. Substitui a necessidade de
> reconstruir os limites de papel lendo 6 documentos (`orquestrador.md`,
> `implementador.md`, `validador.md`, `permissoes.md`, `matriz-permissoes.md`,
> `regras.md`).
>
> Autoridade: `protocol/permissoes.md` (canônico) + `protocol/protocolo.md` secao 4 e secao 11.

---

# 1. Princípio

> **Quem decide não implementa. Quem implementa não aprova. Quem aprova não corrige.**
> — `protocol/permissoes.md` secao 11

---

# 2. Matriz

| | Orquestrador | Skill especialista | Implementador | Validador | Controle de Qualidade |
|---|---|---|---|---|---|
| **ID** | AGT-ORQ | SKL-* | AGT-IMP | AGT-VAL | AGT-CQ |
| Ler (`READ`) | ✔ | ✔ | ✔ | ✔ | ✔ |
| Analisar (`ANALYZE`) | ✔ | ✔ | ✔ | ✔ | ✔ |
| Propor (`PROPOSE`) | ✔¹ | ✔ | ✔¹ | **NÃO** | **NÃO** |
| Criar artefato (`CREATE_ARTIFACT`) | ✔ | ✔ | ✔ | ✔ | ✔ |
| **Modificar código** (`MODIFY_CODE`) | **NÃO** | **NÃO** | **SIM — único** | **NÃO** | **NÃO** |
| Executar comandos (`EXECUTE`) | ✔¹ | ✔¹ | ✔ | ✔ | ✔ |
| `HANDOFF_CHECK` | ✔ — **único** | **NÃO** | **NÃO** | **NÃO** | **NÃO** |
| `VALIDATE` | **NÃO** | **NÃO** | **NÃO** | ✔ — **único** | ✔² |
| **`APPROVE`** | **NÃO** | **NÃO** | **NÃO** | ✔ — **único** | **NÃO** |

¹ Apenas dentro da própria responsabilidade operacional.
² Valida conformidade do **processo**, não substitui a validação funcional do software.

---

# 3. Limites por papel

## Orquestrador (AGT-ORQ)

| Pode | Não pode |
|---|---|
| Criar demandas, planos e grafos | Implementar ou corrigir código |
| Selecionar Skills e montar contexto | Declarar aprovação final |
| Criar Requests, encaminhar, consolidar | Substituir decisão de especialista autorizado |
| Controlar estados, ciclos, retries, escalonamento | Alterar requisito para a implementação passar |
| Detectar conflitos e bloqueios | Remover critérios de aceite |
| Acionar Implementador e Validador | Ignorar conflito ou bloqueio |

## Skill especialista (SKL-*)

| Pode | Não pode |
|---|---|
| Analisar e decidir **dentro da especialidade** | Modificar código ou testes |
| Definir regras, contratos e invariantes | Alterar requisito, decisão ou contrato aprovado |
| Identificar riscos, conflitos, bloqueios | Assumir responsabilidade de outra Skill |
| Produzir Handoff com `PADRAO_ORIGEM` | Aprovar implementação |
| Emitir `BLOCK` / `CONFLICT` / `CONTEXT_REQUEST` | Implementar (nem "propor implementação") |

Prefixo de decisão: `<PREFIXO>-XXX` (DDD, CQRS, API, ARQ, CLEAN, SOLID, DESIGN, INFRA, TEST).

## Implementador (AGT-IMP)

| Pode | Não pode |
|---|---|
| Criar, alterar e remover código **no escopo do Pacote** | Alterar requisito |
| Criar e alterar testes | Alterar decisão aprovada silenciosamente |
| Executar testes, build, smoke test | Alterar contrato por conveniência |
| Corrigir problemas da própria implementação | Remover/enfraquecer teste para obter aprovação |
| Decidir detalhes locais de implementação | Declarar a própria implementação aprovada |
| Emitir `BLOCK` / `CONFLICT` quando falta decisão | Redefinir regra de negócio, arquitetura ou contrato |

## Validador (AGT-VAL)

| Pode | Não pode |
|---|---|
| Analisar código, testes e artefatos | Modificar código ou testes |
| Executar testes, build, smoke test | Corrigir problemas |
| Verificar cada CA individualmente | Alterar requisito, decisão ou contrato |
| Classificar severidade e emitir `VAL-XXX` | Implementar a correção |
| **Emitir `APROVADO` / `REPROVADO`** | Aprovar com critério `NÃO_VALIDÁVEL` sem escalada |

## Controle de Qualidade (AGT-CQ)

| Pode | Não pode |
|---|---|
| Verificar rastreabilidade, Handoffs, ciclos, conformidade do processo | Implementar ou corrigir código |
| Produzir achados processuais | Alterar decisões ou requisitos |
| Encaminhar falhas ao responsável | Substituir o Validador |

---

# 4. Quem aciona quem (matriz de comunicação)

| Origem | Destino | Permitido |
|---|---|---|
| Orquestrador | Especialista | `REQUEST` |
| Especialista | Orquestrador | `RESPONSE` / `DECISION` / `CONTRACT` / `BLOCK` / `CONFLICT` |
| Especialista | Especialista | Somente autorizado pelo Orquestrador |
| Orquestrador | Implementador | `REQUEST` / `HANDOFF` |
| Implementador | Orquestrador | `RESPONSE` / `BLOCK` / `CONFLICT` / `HANDOFF` |
| Orquestrador | Validador | `REQUEST` / `HANDOFF` |
| Validador | Orquestrador | `VALIDATION` / `CORRECTION` / `BLOCK` / `CONFLICT` |
| **Validador** | **Implementador** | **Não diretamente** — passa pelo Orquestrador |

> O Validador **não comanda** o Implementador. O Orquestrador é o controlador do
> processo (`protocol/comunicacao-agentes.md`, "Matriz de Comunicação").

---

# 5. Fluxo de correção localizada

```text
VALIDADOR
    ↓
ORQUESTRADOR                    ← única porta de entrada
    ↓
ESPECIALISTA DONO DO PROBLEMA   ← somente se o problema for de decisão
    ↓
ORQUESTRADOR
    ↓
IMPLEMENTADOR
    ↓
VALIDADOR
```

| Problema | Rota |
|---|---|
| Erro puramente de implementação | → Implementador |
| Regra de negócio | → DDD → Implementador → Validador |
| Fluxo Command/Query | → CQRS → Implementador → Validador |
| Contrato HTTP | → API → Implementador → Validador |
| Estrutural de classes | → SOLID → Implementador → Validador |
| Padrão de design | → DESIGN → Implementador → Validador |
| Arquitetura / módulo | → ARQ → afetados → Implementador → Validador |
| Persistência / integração | → INFRA → Implementador → Validador |
| Qualidade de código | → CLEAN → Implementador → Validador |
| Estratégia de testes | → TEST → Implementador → Validador |

Nunca reiniciar o pipeline inteiro. `MAX_CICLOS = 3` (`protocol/ciclos.md`).

---

# 6. Gate por papel

| Papel | Gate que ele **passa** | Gate que ele **executa** |
|---|---|---|
| Skill | `HANDOFF_CHECK` (Orquestrador) + `HANDOFF_CHECK_SKILL_MD` | — |
| Implementador | `HANDOFF_CHECK` (Orquestrador) | smoke test de runtime, `dotnet test`, build |
| Validador | `APROVADO` → estado `APROVADA` | `dotnet test` independente, smoke reproduzido, contract sync, matriz `PADRÃO \| EVIDÊNCIA \| STATUS` |
| Orquestrador | `PRONTA_PARA_IMPLEMENTACAO`, `PACOTE_PRONTO` | `check-all.ps1` antes de concluir |

---

# Navegação

- [[pua/protocol/permissoes|Permissões, segurança e isolamento]]
- [[pua/protocol/protocolo|Protocolo Universal de Agentes]]
- [[pua/agents/catalogo-agentes|Catálogo de agentes e Skills]]
- [[pua/agents/orquestrador|Orquestrador]]
- [[pua/agents/implementador|Implementador]]
- [[pua/agents/validador|Validador]]



