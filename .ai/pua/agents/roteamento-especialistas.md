---
id: roteamento-especialistas
tipo: agente
status: ATIVO
versao: "1.0.0"
area: roteamento
tags:
  - tipo/agente
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Sistema de Roteamento e Grafo de Execução

## Objetivo

Definir como o Orquestrador transforma uma demanda em um grafo de execução de especialistas.

O roteamento deve:

- selecionar somente especialistas necessários;
- respeitar dependências;
- executar especialistas independentes em paralelo quando possível;
- executar especialistas dependentes em sequência;
- evitar processamento redundante;
- reduzir custo;
- reduzir tempo;
- preservar qualidade;
- permitir correção localizada após validação.

---

# Princípio fundamental

O pipeline NÃO é uma fila fixa.

Não utilizar obrigatoriamente:

DDD → CQRS → especialista-api → especialista-infraestrutura → especialista-testes

A execução deve ser determinada pela demanda.

O sistema deve funcionar como um grafo:
```text

                    ┌── DDD ───────┐
                    │              │
REQUISITO → ANÁLISE ├── API ───────┼──→ CONSOLIDAÇÃO
                    │              │
                    ├── INFRA ─────┤
                    │              │
                    └── TESTES ────┘
                                   │
                                   ▼
                             IMPLEMENTADOR
                                   │
                                   ▼
                               VALIDADOR

Somente os nós necessários devem ser executados.
```

---

# Conceitos

## Nó

Um agente especialista ou etapa do processo.

Exemplos:

- DDD
- CQRS
- especialista-api
- Infraestrutura
- Testes
- especialista-arquitetura-modular
- especialista-clean-code
- especialista-solid
- especialista-design-patterns
- especialista-testes
- Implementador
- Validador

---

## Dependência

Uma etapa depende de outra quando não consegue produzir uma decisão correta sem o resultado anterior.

Exemplo:

DDD → especialista-cqrs

O CQRS precisa conhecer regras de negócio relevantes quando o caso de uso envolve domínio.

---

## Independência

Duas etapas são independentes quando conseguem analisar a demanda sem depender da decisão uma da outra.

Exemplo:

API ─────┐
         ├──→ Consolidação
Testes ──┘

---

## Rota

É o caminho escolhido para transformar o requisito em implementação validada.

---

# Classificação da demanda

Antes de criar o grafo, classificar a demanda.

## SIMPLES

Características:

- alteração localizada;
- regra conhecida;
- baixo impacto;
- sem mudança arquitetural;
- sem integração relevante.

Normalmente utilizar:

Implementador → Validador

Ou:

Especialista → Implementador → Validador

---

## MÉDIA

Características:

- novo comportamento;
- múltiplas camadas;
- alteração de domínio;
- novo caso de uso;
- persistência;
- endpoint;
- integração localizada.

Normalmente utilizar de 2 a 4 especialistas.

---

## COMPLEXA

Características:

- mudança arquitetural;
- múltiplos módulos;
- novas integrações;
- mudanças de contrato;
- alto impacto;
- múltiplas regras de negócio;
- alteração estrutural significativa.

Pode utilizar vários especialistas e múltiplas fases de consolidação.

---

# Regras de seleção

## Regra 1 — Seleção mínima

Selecionar o menor conjunto de especialistas capaz de reduzir riscos relevantes.

Não executar especialista somente porque ele existe.

---

## Regra 2 — Risco determina profundidade

Quanto maior o risco técnico ou de negócio, maior pode ser a profundidade da análise.

---

## Regra 3 — Especialista deve ter responsabilidade clara

Cada especialista deve ser acionado somente quando existir uma pergunta dentro de sua responsabilidade.

---

## Regra 4 — Não usar especialista para validar conhecimento genérico

Exemplo:

Não chamar Design Patterns simplesmente porque existe uma classe nova.

---

# Matriz de roteamento

| Tipo de demanda | Especialistas principais | Condicionais |
|---|---|---|
| Regra de negócio | especialista-ddd | Testes |
| Novo caso de uso | especialista-ddd + especialista-cqrs | especialista-api / especialista-infraestrutura / Testes |
| Novo endpoint | especialista-api + especialista-cqrs | DDD / especialista-infraestrutura / Testes |
| Persistência | especialista-infraestrutura | especialista-ddd / especialista-cqrs / Testes |
| Integração externa | especialista-infraestrutura | especialista-api / especialista-arquitetura-modular / Testes |
| especialista-arquitetura-modular | especialista-arquitetura-modular | DDD / CQRS / especialista-api / Testes |
| Módulo novo | especialista-arquitetura-modular | DDD / CQRS / especialista-api / Testes |
| Testes | especialista-testes | DDD / CQRS / especialista-api / especialista-infraestrutura |
| Teste de integração | especialista-testes | especialista-api / especialista-infraestrutura |
| Qualidade de código | especialista-clean-code | Implementador |
| Qualidade estrutural (SOLID) | especialista-solid | especialista-clean-code / Implementador |
| Design Patterns | especialista-design-patterns | especialista-solid / especialista-clean-code / Implementador |
| Bug | Especialista da causa | Testes |
| Performance | Especialista da camada afetada | especialista-infraestrutura / especialista-arquitetura-modular |
| Segurança | Especialista da camada afetada | especialista-api / especialista-infraestrutura |
| Configuração | especialista-infraestrutura | especialista-arquitetura-modular |
| Mudança de contrato | Especialista dono do contrato | especialista-api / especialista-infraestrutura / especialista-cqrs |

---

# Grafo padrão para novo caso de uso

Quando uma demanda representar um novo caso de uso:

```text
                 ┌──────→ API ──────┐
                 │                  │
REQUISITO → DDD  ├──────→ especialista-cqrs ─────┼──> CONSOLIDAÇÃO
                 │                  │
                 └────→ TESTES ─────┘
                                      │
                                      ▼
                                IMPLEMENTADOR
                                      │
                                      ▼
                                  VALIDADOR
```

Infraestrutura deve ser adicionada somente se houver:

* persistência;
* integração;
* mensageria;
* serviços externos;
* infraestrutura necessária.

---

# Grafo padrão para regra de negócio

```text
REQUISITO
    │
    ▼
  DDD
    │
    ▼
 TESTES
    │
    ▼
IMPLEMENTADOR
    │
    ▼
VALIDADOR
```

---

# Grafo padrão para novo endpoint

```text
REQUISITO
    │
    ├────→ especialista-api
    │
    ├────→ especialista-cqrs
    │
    └────→ TESTES
             │
             ▼
       CONSOLIDAÇÃO
             │
             ▼
       IMPLEMENTADOR
             │
             ▼
         VALIDADOR
```

DDD entra somente quando existir impacto relevante no domínio.

A Skill `especialista-api` cobre tanto o contrato HTTP abstrato quanto a implementação concreta em ASP.NET Core .NET 10, não sendo necessário um nó separado para implementação HTTP.

---

# Grafo padrão para persistência

```text
REQUISITO
    │
    ▼
  INFRA
    │
    ├────→ DDD   (se houver impacto no domínio)
    │
    └────→ CQRS  (se houver impacto nos casos de uso)
             │
             ▼
           TESTES
             │
             ▼
       IMPLEMENTADOR
             │
             ▼
         VALIDADOR
```

---

# Grafo padrão para especialista-arquitetura-modular

```text
REQUISITO
    │
    ▼
especialista-arquitetura-modular
    │
    ├────→ DDD
    ├────→ CQRS
    ├────→ especialista-api
    └────→ especialista-infraestrutura
             │
             ▼
       CONSOLIDAÇÃO
             │
             ▼
       IMPLEMENTADOR
             │
             ▼
         VALIDADOR
```

Somente especialistas efetivamente impactados devem ser adicionados.

---

# Grafo padrão para feature frontend (PROTOCOL-DECISION-044)

> Para demandas de frontend (página, componente, formulário, integração de UI
> com API, responsividade, acessibilidade). Skills: [[pua/skills/INDEX|índice de Skills]].

```text
REQUISITO
    │
    ▼
especialista-arquiteto-frontend  (ARQFE — especificação)
    │
    ▼
especialista-implementador-frontend  (IMPFE — plano de implementação)
    │
    ▼
IMPLEMENTADOR  (único que modifica código — Fase 15)
    │
    ▼
especialista-validador-frontend  (VALFE — validação adversarial)
    │
    ▼
VALIDADOR  (único que aprova — Fase 17)
```

## Dependências e encaixe nas fases

| Papel | Fase canônica | Depende de | Produz |
| --- | --- | --- | --- |
| ARQFE | Fase 9 (Skills) | Requisito, contratos da API, descoberta | Especificação (decisões `ARQFE-XXX`) |
| IMPFE | Fase 9 (Skills) | Handoff ARQFE | Plano de implementação (`IMPFE-XXX`) |
| IMPLEMENTADOR | Fase 15 | Pacote + Handoff IMPFE | Código + testes + evidências |
| VALFE | Fase 17 (Validação) | Handoff do IMPLEMENTADOR | Relatório adversarial (`VALFE-XXX`) |
| VALIDADOR | Fase 17–18 | Todos os anteriores | `APROVADO`/`REPROVADO` |

Regras:

- ARQFE **não** executa em paralelo com IMPFE (dependência direta).
- VALFE **não** executa em paralelo com a implementação (precisa do código).
- Demanda SIMPLES com fast-path dispensa ARQFE/IMPFE/VALFE (execucao-final.md secao 9.1).
- Combinação completa documentada em cada SKILL.md ("Combinações comuns").

---

# Paralelismo

Especialistas independentes devem ser executados em paralelo quando o ambiente permitir.

Exemplo:

```text
                 ┌── DDD ────────┐
                 │               │
REQUISITO ───────┼── API ─────────┼──→ CONSOLIDAÇÃO
                 │               │
                 └── TESTES ─────┘
```

Não executar:

```text
DDD → API → TESTES
```

se API e TESTES não dependerem da decisão de DDD.

---

# Execução sequencial

Executar em sequência quando existir dependência.

Exemplo:

```text
especialista-arquitetura-modular
     │
     ▼
especialista-arquitetura-modular
     │
     ▼
DDD
     │
     ▼
CQRS
```

Cada etapa recebe o resultado necessário da anterior.

---

# Condições para paralelismo

Duas etapas podem executar em paralelo quando:

1. possuem responsabilidades diferentes;
2. não dependem da decisão uma da outra;
3. possuem contexto suficiente;
4. não alteram o mesmo artefato;
5. não existe decisão superior ainda pendente.

---

# Condições para sequência

Executar em sequência quando:

1. uma decisão depende da outra;
2. existe contrato produzido anteriormente;
3. existe decisão arquitetural que restringe a etapa seguinte;
4. existe conflito que precisa ser resolvido;
5. o especialista precisa de resultado de outro especialista.

---

# Consolidação

Depois da execução dos especialistas:

1. coletar Handoffs;
2. verificar status;
3. identificar decisões;
4. identificar contratos;
5. identificar regras;
6. identificar restrições;
7. identificar dependências;
8. identificar conflitos;
9. identificar lacunas;
10. verificar prontidão.

Somente então criar o pacote para o Implementador.

---

# Conflito entre especialistas

Quando houver conflito:

```text
DDD ────────┐
            ├──→ CONFLITO → ORQUESTRADOR
API ────────┘
```

O Orquestrador NÃO deve escolher arbitrariamente.

Deve:

1. registrar o conflito;
2. identificar as decisões conflitantes;
3. identificar os responsáveis;
4. solicitar resolução;
5. registrar a decisão final;
6. atualizar o plano;
7. continuar o grafo.

---

# Lacuna

Quando existir informação insuficiente:

```text
ESPECIALISTA
     │
     ▼
  LACUNA
     │
     ▼
ORQUESTRADOR
     │
     ├── solicitar análise adicional
     ├── solicitar esclarecimento
     └── registrar bloqueio
```

Não permitir que o Implementador invente informação de negócio ou arquitetura ausente.

---

# Roteamento após Validação

A reprovação não deve reiniciar o pipeline inteiro.

O Validador deve fornecer:

* problema;
* severidade;
* critério afetado;
* decisão afetada;
* contrato afetado;
* especialista responsável;
* ação necessária.

O Orquestrador então roteia somente o necessário.

---

# Exemplos de correção localizada

## Regra de negócio incorreta

```text
VALIDADOR
    │
    ▼
DDD
    │
    ▼
IMPLEMENTADOR
    │
    ▼
VALIDADOR
```

---

## Query incorreta

```text
VALIDADOR
    │
    ▼
CQRS
    │
    ▼
IMPLEMENTADOR
    │
    ▼
VALIDADOR
```

---

## Endpoint incorreto

```text
VALIDADOR
    │
    ▼
API
    │
    ▼
IMPLEMENTADOR
    │
    ▼
VALIDADOR
```

---

## Persistência incorreta

```text
VALIDADOR
    │
    ▼
especialista-infraestrutura
    │
    ▼
IMPLEMENTADOR
    │
    ▼
VALIDADOR
```

---

## Implementação HTTP incorreta (Minimal API / Controller / ProblemDetails / OpenAPI)

```text
VALIDADOR
    │
    ▼
especialista-api
    │
    ▼
IMPLEMENTADOR
    │
    ▼
VALIDADOR
```

---

## Violação SOLID

```text
VALIDADOR
    │
    ▼
SOLID
    │
    ▼
IMPLEMENTADOR
    │
    ▼
VALIDADOR
```

---

## Teste insuficiente

```text
VALIDADOR
    │
    ▼
TESTES
    │
    ▼
IMPLEMENTADOR
    │
    ▼
VALIDADOR
```

---

## Infraestrutura de teste de integração incorreta

```text
VALIDADOR
    │
    ▼
especialista-testes
    │
    ▼
IMPLEMENTADOR
    │
    ▼
VALIDADOR
```

---

# Correções que atravessam especialidades

Quando o problema afetar mais de uma responsabilidade:

```text
VALIDADOR
    │
    ▼
ORQUESTRADOR
    │
    ├── DDD
    ├── CQRS
    └── API
          │
          ▼
    CONSOLIDAÇÃO
          │
          ▼
    IMPLEMENTADOR
          │
          ▼
      VALIDADOR
```

Somente as partes afetadas devem ser reprocessadas.

---

# Implementador

O Implementador sempre representa o ponto de convergência das decisões.

```text
ESPECIALISTAS
     │
     ▼
CONSOLIDAÇÃO
     │
     ▼
IMPLEMENTADOR
```

Nenhum especialista deve implementar código para evitar múltiplas fontes de alteração.

---

# Validador

O Validador sempre representa o ponto de decisão final.

```text
IMPLEMENTADOR
     │
     ▼
VALIDADOR
     │
     ├── APROVADO → FIM
     │
     └── REPROVADO → ROTEAMENTO
```

Somente o Validador pode declarar:

APROVADO

---

# Limite de ciclos

Cada demanda deve registrar:

* ciclo atual;
* quantidade de reprovações;
* motivo de cada reprovação;
* especialista acionado;
* correção realizada.

Se a mesma falha persistir após ciclos sucessivos:

1. interromper o ciclo automático;
2. registrar BLOQUEIO;
3. analisar a causa;
4. identificar se existe decisão incorreta;
5. solicitar nova análise;
6. somente continuar após resolver a causa.

Nunca entrar em loop infinito.

---

# Regra de ouro

O objetivo do roteamento não é utilizar todos os especialistas.

O objetivo é utilizar:

> o menor conjunto de especialistas necessário para produzir uma implementação correta, testável e validável.

---

# Resultado esperado

Para cada demanda, o Orquestrador deve conseguir produzir uma estrutura equivalente a:

```text
REQ-XXX

Classificação:
MÉDIA

Especialistas:
- DDD
- CQRS
- API
- TESTES

Grafo:

DDD ────────┐
            │
CQRS ───────┼──→ CONSOLIDAÇÃO ──→ IMPLEMENTADOR ──→ VALIDADOR
            │
API ────────┤
            │
TESTES ─────┘

Dependências:
- CQRS depende das decisões de domínio quando aplicável.
- API depende do contrato exposto.
- Testes utilizam os contratos e critérios definidos.

Próxima ação:
Executar especialistas independentes.
```






