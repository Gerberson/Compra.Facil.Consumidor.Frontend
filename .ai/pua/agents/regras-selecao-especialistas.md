---
id: regras-selecao-especialistas
tipo: agente
status: ATIVO
versao: "1.0.0"
area: selecao
tags:
  - tipo/agente
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Regras de Seleção de Especialistas

## 1. Objetivo

Este documento define como o Orquestrador deve selecionar os especialistas necessários para uma demanda.

O Orquestrador deve evitar dois extremos:

- utilizar especialistas demais;
- utilizar especialistas de menos.

O objetivo é selecionar o menor conjunto de especialistas capaz de produzir decisões suficientes para uma implementação correta.

---

# 2. Princípio fundamental

O Orquestrador NÃO deve executar todas as especialidades por padrão.

Para cada requisito deve responder:

1. O requisito altera regra de negócio?
2. O requisito altera modelo de domínio?
3. O requisito altera caso de uso?
4. O requisito altera contrato HTTP?
5. O requisito altera persistência ou integração?
6. O requisito altera arquitetura?
7. O requisito exige nova abstração?
8. O requisito exige Design Pattern?
9. O requisito exige novos testes?
10. O requisito altera comportamento existente?

Somente depois dessas respostas os especialistas devem ser selecionados.

---

# 3. Classificação da demanda

Toda demanda deve ser classificada em:

- SIMPLES
- MÉDIA
- COMPLEXA

## 3.1 SIMPLES

Uma demanda é simples quando:

- altera uma única responsabilidade;
- não altera - não altera contratos externos;
- não cria novo fluxo relevante;
- possui baixo impacto.

Exemplos:

- corrigir uma regra de negócio;
- adicionar uma validação;
- alterar uma mensagem;
- corrigir uma condição;
- corrigir um teste.

---

## 3.2 MÉDIA

Uma demanda é média quando:

- envolve mais de uma camada;
- altera um caso de uso;
- cria ou altera endpoint;
- altera persistência;
- exige integração entre componentes;
- possui impacto em mais de uma especialidade.

---

## 3.3 COMPLEXA

Uma demanda é complexa quando:

- altera - cria novo módulo;
- envolve múltiplos bounded contexts;
- envolve múltiplas integrações;
- altera contratos importantes;
- possui alto impacto;
- existem decisões arquiteturais significativas;
- existem conflitos ou ambiguidades relevantes.

---

# 4. Regra de seleção mínima

O Orquestrador deve começar com:

```text
especialistas = []
```

Depois deve adicionar especialistas somente quando existir uma justificativa objetiva.

Cada especialista selecionado deve possuir uma justificativa.

Exemplo:

```text
DDD:
Necessário porque o requisito altera uma regra de negócio existente.

CQRS:
Necessário porque a regra será utilizada por um novo Command.

API:
Não necessário porque nenhum contrato HTTP será alterado.
```

---

# 5. Matriz de seleção

## 5.1 Regra de negócio

Quando o requisito altera:

* regra de negócio;
* validação de domínio;
* invariantes;
* comportamento de entidade;
* Value Object;
* Aggregate;

selecionar:

```text
DDD
```

E normalmente:

```text
Testes
```

---

# 6. Novo caso de uso

Quando o requisito cria um novo caso de uso:

```text
DDD
CQRS
Testes
```

Adicionar:

```text
API
```

somente se houver exposição HTTP.

Adicionar:

```text
Infraestrutura
```

somente se houver necessidade de persistência ou integração.

---

# 7. Novo endpoint

Quando o requisito cria ou altera um endpoint:

```text
API
CQRS
Testes
```

Adicionar:

```text
DDD
```

quando existir regra de negócio.

Adicionar:

```text
Infraestrutura
```

quando houver persistência ou integração.

Adicionar:

```text
Arquitetura
```

somente quando o endpoint exigir alteração estrutural.

---

# 8. Alteração de persistência

Quando o requisito altera:

* banco;
* repositório;
* persistência;
* consulta;
* mapeamento;
* transação;

selecionar:

```text
Infraestrutura
Testes
```

Adicionar:

```text
DDD
```

quando o modelo de domínio for afetado.

Adicionar:

```text
CQRS
```

quando o fluxo de aplicação for afetado.

---

# 9. Nova integração externa

Quando o requisito adiciona ou altera uma integração:

```text
Infraestrutura
Testes
```

Adicionar:

```text
Arquitetura
```

se a integração alterar fronteiras ou componentes arquiteturais.

Adicionar:

```text
DDD
```

se houver impacto no domínio.

---

# 10. Alteração arquitetural

Quando o requisito altera:

* camadas;
* componentes;
* dependências;
* fronteiras;
* módulos;
* estrutura geral;

selecionar:

```text
Arquitetura
```

Depois avaliar:

```text
especialista-arquitetura-modular
```

e somente os especialistas afetados.

Não executar automaticamente todas as especialidades.

---

# 11. Novo módulo

Quando for necessário criar um novo módulo:

```text
Arquitetura
especialista-arquitetura-modular
```

Depois selecionar especialistas conforme a funcionalidade:

```text
DDD
CQRS
API
Infraestrutura
Testes
```

---

# 12. Refatoração

Quando o objetivo principal for refatoração:

```text
Testes
```

Adicionar:

```text
especialista-arquitetura-modular
```

se houver impacto arquitetural.

---
# 13. Design Pattern

Selecionar `especialista-clean-code` quando existir um problema estrutural que possa ser resolvido por um padrão, ou `especialista-arquitetura-modular` quando o padrão envolver estrutura do sistema.

---
# 14. Testes

O especialista Testes deve ser selecionado quando:

* houver alteração de comportamento;
* houver nova regra;
* houver novo caso de uso;
* houver alteração de endpoint;
* houver alteração de persistência;
* houver correção de bug;
* houver integração nova;
* houver alteração arquitetural com impacto comportamental.

Pode ser omitido somente quando a mudança não possuir comportamento verificável relevante.

---

# 15. Correção encontrada pelo Validador

Quando o Validador encontrar um problema:

NÃO reiniciar o pipeline inteiro.

O Orquestrador deve classificar o problema.

Exemplo:

```text
Problema:
Regra de negócio incorreta.

Fluxo:

Validador
↓
Orquestrador
↓
DDD
↓
Implementador
↓
Validador
```

Outro exemplo:

```text
Problema:
Endpoint retornando HTTP 200 quando deveria retornar HTTP 404.

Fluxo:

Validador
↓
Orquestrador
↓
API
↓
Implementador
↓
Validador
```

Outro:

```text
Problema:
Consulta não está persistindo corretamente.

Fluxo:

Validador
↓
Orquestrador
↓
Infraestrutura
↓
Implementador
↓
Validador
```

---

# 16. Seleção baseada no tipo de problema

| Problema                   | Especialista principal |
| -------------------------- | ---------------------- |
| Regra de negócio           | DDD                    |
| Modelo de domínio          | DDD                    |
| Command                    | CQRS                   |
| Query                      | CQRS                   |
| Handler                    | CQRS                   |
| Endpoint                   | especialista-api       |
| Request/Response           | especialista-api       |
| Status HTTP                | especialista-api       |
| Implementação HTTP (ASP.NET Core .NET 10) | especialista-api |
| Minimal API / Controller   | especialista-api       |
| ProblemDetails / OpenAPI   | especialista-api       |
| TypedResults / IResult     | especialista-api       |
| AuthN/authZ wiring         | especialista-api       |
| Rate limiting / Output caching | especialista-api   |
| Persistência               | Infraestrutura         |
| Integração externa         | Infraestrutura         |
| Módulo                     | especialista-arquitetura-modular           |
| Dependência entre módulos  | especialista-arquitetura-modular           |
| Arquitetura                | Arquitetura            |
| Estratégia de testes       | especialista-testes     |
| Teste de integração (mecânica) | especialista-testes |
| WebApplicationFactory | especialista-testes |
| TestContainers / PostgreSQL container | especialista-testes |
| Qualidade de código / Clean Code | especialista-clean-code |
| Padronização de código     | especialista-clean-code |
| Boas práticas da linguagem | especialista-clean-code |

---

# 17. Dependências entre especialistas

Quando um especialista depende da decisão de outro, deve existir uma ordem.

Exemplo:

```text
Arquitetura
↓
especialista-arquitetura-modular
↓
DDD
↓
CQRS
```

Outro:

```text
DDD
↓
CQRS
↓
API
```

Outro:

```text
Arquitetura
↓
Infraestrutura
```

---

# 18. Execução paralela

Especialistas podem trabalhar em paralelo quando:

1. possuem entradas suficientes;
2. não dependem das decisões uns dos outros;
3. não alteram a mesma decisão;
4. não existe conflito esperado.

Exemplo:

```text
                ┌── DDD ────────┐
Arquitetura ────┼── API ─────────┼──→ Consolidação
                └── Infra ───────┘
```

---

# 19. Execução sequencial

Especialistas devem trabalhar em sequência quando:

```text
Especialista A
    ↓
decisão
    ↓
Especialista B
```

e a decisão de A for necessária para B.

Exemplo:

```text
DDD
↓
CQRS
```

O CQRS não deve definir o fluxo do caso de uso antes de conhecer as regras relevantes do domínio.

---

# 20. Regra de contexto

Cada especialista deve receber somente:

* requisito;
* critérios de aceite;
* decisões anteriores relevantes;
* contratos relevantes;
* código necessário para sua análise;
* Handoff do especialista anterior quando existir.

Não enviar automaticamente todo o projeto.

---

# 21. Regra de saída

Cada especialista deve produzir:

```text
ANÁLISE
DECISÕES
REGRAS
CONTRATOS
DEPENDÊNCIAS
RISCOS
DÚVIDAS
BLOQUEIOS
HANDOFF
```

O conteúdo deve ser objetivo.

---

# 22. Regra de conflito

Se uma decisão nova contradizer uma decisão existente:

```text
ESPECIALISTA
↓
CONFLITO
↓
ORQUESTRADOR
↓
RESOLUÇÃO
↓
ESPECIALISTA
```

O especialista não deve simplesmente substituir uma decisão anterior.

---

# 23. Regra de ausência de necessidade

O Orquestrador deve registrar quando uma especialidade foi analisada e considerada desnecessária.

Exemplo:

```text
Arquitetura:
Não selecionado.
Motivo: a alteração está contida em um componente existente.

especialista-arquitetura-modular:
Não selecionado.
Motivo: nenhum limite modular foi alterado.

Infraestrutura:
Não selecionado.
Motivo: nenhuma persistência ou integração foi alterada.
```

Isso melhora a rastreabilidade.

---

# 24. Regra contra overengineering

O especialista não deve criar complexidade apenas para aplicar:

* abstrações;
* novos módulos;
* novas interfaces;
* novos serviços.

Toda complexidade adicionada deve possuir justificativa relacionada ao requisito.

---

# 25. Regra contra decisões duplicadas

Uma decisão já definida não deve ser redefinida por outro especialista.

Exemplo:

DDD define:

```text
DECISÃO DDD-001

Produto deve impedir preço menor que zero.
```

CQRS não deve redefinir essa regra.

CQRS deve apenas determinar como o caso de uso utiliza essa regra.

---

# 26. Regra de escalonamento

Se durante a análise surgir uma necessidade não prevista:

```text
Especialista atual
↓
identifica necessidade
↓
Handoff
↓
Orquestrador
↓
seleciona novo especialista
```

O especialista atual não deve assumir a responsabilidade.

---

# 27. Regra de encerramento da análise

A análise termina quando:

* todas as decisões necessárias foram tomadas;
* não existem bloqueios;
* não existem conflitos pendentes;
* os contratos necessários estão definidos;
* o Implementador possui informação suficiente para implementar;
* os testes necessários foram definidos.

Então:

```text
Especialistas
↓
Consolidação
↓
Implementador
```

---

# 28. Regra de prontidão para implementação

Antes de chamar o Implementador, o Orquestrador deve verificar:

[ ] Requisito compreendido

[ ] Critérios de aceite definidos

[ ] Especialistas necessários selecionados

[ ] Decisões consolidadas

[ ] Conflitos resolvidos

[ ] Contratos definidos

[ ] Regras definidas

[ ] Dependências conhecidas

[ ] Estratégia de testes definida

[ ] Bloqueios resolvidos

Se qualquer item crítico estiver pendente:

```text
NÃO IMPLEMENTAR
```

---

# 29. Regra de implementação

Somente o Implementador pode:

* criar código;
* alterar código;
* criar testes;
* alterar testes;
* executar a implementação.

Especialistas não devem editar código.

---

# 30. Regra de validação

Após a implementação:

```text
Implementador
↓
Validador
```

O Validador deve verificar:

* requisito;
* critérios de aceite;
* decisões;
* contratos;
* regras;
* testes;
* build;
* comportamento.

---

# 31. Regra de correção

Se o Validador reprovar:

```text
Validador
↓
Orquestrador
↓
Especialista responsável
↓
Implementador
↓
Validador
```

Somente repetir as especialidades necessárias.

---

## Regra — SOLID

Selecionar `especialista-solid` quando a demanda envolver:

- classe com múltiplas responsabilidades;
- serviço excessivamente complexo;
- acoplamento elevado entre classes;
- interface muito grande ou pouco coesa;
- dependência concreta inadequada;
- abstração inadequada ou ausente;
- hierarquia de tipos problemática;
- necessidade real de extensão sem modificação;
- refatoração orientada a responsabilidades;
- código difícil de testar por acoplamento.

### Não selecionar SOLID

Não selecionar apenas porque: classe tem muitos métodos, existe um `if`, existe dependência concreta, existe apenas uma implementação, existe código duplicado.

### Combinações comuns

Refatoração estrutural:

```text
especialista-solid + Implementador + Validador
```

Refatoração com qualidade:

```text
especialista-solid + especialista-clean-code + Implementador + Validador
```

### Regra de implementação

`especialista-solid` nunca implementa código. Fluxo: `SOLID → HANDOFF → IMPLEMENTADOR`.

### Regra de validação

`especialista-solid` não aprova implementação. Fluxo: `IMPLEMENTADOR → VALIDADOR`. Se Validador identificar problema estrutural: `VALIDADOR → especialista-solid → IMPLEMENTADOR → VALIDADOR`.

---

## Regra — Design Patterns

Selecionar `especialista-design-patterns` quando a demanda apresentar:

- variações reais de comportamento;
- múltiplos algoritmos;
- construção complexa;
- necessidade de encapsular criação;
- contratos incompatíveis;
- composição dinâmica de responsabilidades;
- estados com comportamentos significativamente diferentes;
- necessidade concreta de desacoplamento;
- necessidade real de extensibilidade;
- Pattern existente que precisa ser avaliado;
- excesso de Patterns;
- abstrações desnecessárias;
- Pattern Soup.

### Não selecionar automaticamente

Não selecionar apenas porque existe:

- `if` ou `switch`;
- interface;
- classe grande;
- duplicação.

### Regra principal

Antes de recomendar qualquer Pattern, avaliar se uma solução simples resolve o problema.

### Regra de implementação

`especialista-design-patterns` nunca implementa código. Fluxo: `DESIGN → HANDOFF → IMPLEMENTADOR`.

### Regra de validação

`especialista-design-patterns` não aprova implementação. Fluxo: `IMPLEMENTADOR → VALIDADOR`.

---

# 32. Regra de finalização

A demanda somente pode ser considerada concluída quando:

[ ] Implementação concluída

[ ] Testes executados

[ ] Build concluído

[ ] Validação concluída

[ ] Critérios de aceite atendidos

[ ] Nenhum bloqueio pendente

[ ] Nenhum conflito pendente

[ ] Validador aprovou

Estado:

```text
CONCLUIDA
```

---

# 33. Regra principal do Orquestrador

O Orquestrador deve sempre buscar:

```text
MENOS AGENTES
+
CONTEXTO SUFICIENTE
+
DECISÕES CLARAS
+
IMPLEMENTAÇÃO CENTRALIZADA
+
VALIDAÇÃO INDEPENDENTE
```

e nunca:

```text
TODOS OS AGENTES
+
TODO O CONTEXTO
+
TODOS OS MODELOS
```

---

# 34. Fluxo oficial

O fluxo oficial passa a ser:

```text
                    REQUISITO
                        │
                        ▼
                  ORQUESTRADOR
                        │
                        ▼
             CLASSIFICA A DEMANDA
                        │
                        ▼
              SELECIONA ESPECIALISTAS
                        │
              ┌─────────┴─────────┐
              │                   │
          PARALELO             SEQUENCIAL
              │                   │
              └─────────┬─────────┘
                        ▼
                    HANDOFFS
                        │
                        ▼
                  CONSOLIDAÇÃO
                        │
                        ▼
                 PRONTO PARA
                 IMPLEMENTAÇÃO?
                   │       │
                  NÃO     SIM
                   │       │
                   ▼       ▼
              MAIS ANÁLISE IMPLEMENTADOR
                           │
                           ▼
                         TESTES
                           │
                           ▼
                       VALIDADOR
                       │       │
                    REPROVADO  APROVADO
                       │       │
                       ▼       ▼
                   CORREÇÃO   CONCLUIDA
                       │
                       ▼
                  ESPECIALISTA
                       │
                       ▼
                  IMPLEMENTADOR
                       │
                       ▼
                    VALIDADOR
```

---

# 35. Resultado esperado

Depois desta etapa, o Orquestrador deve conseguir transformar:

"Preciso adicionar uma funcionalidade X"

em algo semelhante a:

```text
DEMANDA: REQ-001

Classificação:
MÉDIA

Especialistas:

1. DDD
   Motivo: existe nova regra de negócio.

2. CQRS
   Motivo: existe novo caso de uso.

3. API
   Motivo: caso de uso será exposto via HTTP.

4. Testes
   Motivo: novo comportamento precisa ser validado.

Não selecionados:

Arquitetura:
Sem alteração estrutural.

especialista-arquitetura-modular:
Funcionalidade pertence a módulo existente.

Infraestrutura:
Não existe nova dependência externa.



Fluxo:

DDD
 ↓
CQRS
 ↓
API

Testes
 ↓
Consolidação
 ↓
Implementador
 ↓
Validador
```

Esse é o comportamento que o Orquestrador deverá seguir.

```

---

## Camadas do framework

O framework possui três camadas complementares:

1. **Protocolo** (`.ai/pua/protocol/`) — como os agentes se comunicam.
2. **Contrato dos especialistas** (`.ai/pua/protocol/skills.md` + `.ai/pua/skills/`) — como um especialista deve trabalhar.
3. **Mapa de especialidades** (`.ai/pua/agents/mapa-especialidades.md`) — quem é responsável por quê.
4. **Regras de seleção** (`.ai/pua/agents/regras-selecao-especialistas.md`) — quando cada especialista deve ser chamado.

---

## Catálogo

A seleção de especialistas deve considerar o catálogo:

`.ai/pua/agents/catalogo-agentes.md`

Antes de selecionar uma Skill:

1. verificar se está ATIVA;
2. verificar responsabilidade;
3. verificar autoridade;
4. verificar entradas necessárias;
5. verificar dependências;
6. verificar se existe relação real com a demanda;
7. verificar se outra Skill já cobre a mesma responsabilidade.

Não selecionar uma Skill somente por estar disponível.

---

## Skill inexistente

Se a demanda exigir uma responsabilidade que não possui Skill registrada:

1. não improvisar uma nova especialidade durante a execução;
2. registrar a lacuna;
3. informar o Orquestrador;
4. avaliar se a demanda pode continuar;
5. criar uma fase específica para criação da Skill quando necessário.

---

## Skill duplicada

Não selecionar duas Skills com responsabilidade essencialmente idêntica sem justificativa.

Quando houver sobreposição:

```text
CONFLICT
````

deve ser registrado quando a autoridade ou responsabilidade estiver indefinida.

````

---

## Resultado da Fase 2.22

Agora o sistema passa a ter três conceitos diferentes e bem definidos:

```text
CATÁLOGO
   │
   │ "O que existe?"
   ▼
ORQUESTRADOR
   │
   │ "O que preciso usar?"
   ▼
SKILL
   │
   │ "O que deve ser decidido?"
   ▼
IMPLEMENTADOR
   │
   │ "Como implementar?"
   ▼
VALIDADOR
   │
   │ "Está correto?"
   ▼
APROVADO
````

Isso também evita um problema importante: **o Orquestrador não precisa conhecer profundamente cada Skill para saber se pode acioná-la**. Ele consulta o catálogo e depois segue as regras de seleção.

---

## Regra específica — especialista-ddd

Selecionar a Skill `especialista-ddd` quando a demanda envolver:

- criação ou alteração de regra de negócio;
- comportamento de entidade;
- mudança de estado de domínio;
- nova entidade;
- alteração de entidade existente;
- Value Object;
- agregado;
- Aggregate Root;
- invariante;
- Domain Service;
- evento de domínio;
- Domain Notification (validação de classes de domínio);
- alteração significativa de modelo de domínio;
- conflito entre regras de negócio;
- regra atualmente localizada fora do domínio;
- necessidade de decidir onde uma regra deve residir.

### Não selecionar especialista-ddd automaticamente

Não selecionar DDD quando a demanda for exclusivamente:

- alteração visual;
- configuração técnica;
- alteração puramente de infraestrutura;
- alteração de endpoint sem impacto em regra de negócio;
- refatoração puramente técnica sem impacto no domínio;
- alteração de teste sem alteração de comportamento.

### Regra de proporcionalidade

Se a demanda possuir somente uma pequena regra de domínio localizada:

```text
especialista-ddd + Testes
```

Se envolver novo caso de uso:

```text
especialista-ddd + especialista-cqrs + Testes
```

Se envolver caso de uso exposto por HTTP:

```text
especialista-ddd + especialista-cqrs + especialista-api + Testes
```

Se envolver persistência ou integração:

```text
especialista-ddd + especialista-cqrs + Infraestrutura + Testes
```

As Skills adicionais devem ser selecionadas somente quando suas responsabilidades forem realmente necessárias.

---

## Regra específica — especialista-cqrs

Selecionar `especialista-cqrs` quando a demanda envolver:

- novo caso de uso;
- alteração de caso de uso;
- Command;
- Query;
- Handler;
- fluxo de aplicação;
- separação entre leitura e escrita;
- criação de operação de escrita;
- criação de operação de consulta;
- alteração de comportamento de aplicação;
- necessidade de organizar responsabilidades entre aplicação e domínio.

### Não selecionar especialista-cqrs automaticamente

Não selecionar quando a demanda for exclusivamente:

- regra interna de entidade sem alteração do caso de uso;
- alteração puramente visual;
- configuração;
- infraestrutura isolada;
- teste isolado;
- refatoração puramente técnica sem impacto no fluxo de aplicação.

### Combinações comuns

Regra de negócio com novo caso de uso:

```text
DDD + especialista-cqrs + Testes
```

Novo endpoint:

```text
especialista-api + especialista-cqrs + Testes
```

Novo endpoint com regra de negócio:

```text
especialista-api + especialista-cqrs + DDD + Testes
```

Novo caso de uso com persistência:

```text
DDD + especialista-cqrs + Infraestrutura + Testes
```

Consulta simples:

```text
especialista-cqrs + Testes
```

As Skills adicionais devem ser selecionadas somente quando suas responsabilidades forem realmente necessárias.

---

## Regra específica — especialista-api

Selecionar a Skill `especialista-api` quando a demanda envolver:

**Contrato HTTP abstrato:**

- novo endpoint;
- alteração de endpoint;
- nova rota;
- alteração de rota;
- request;
- response;
- status code;
- contrato HTTP;
- filtros HTTP;
- paginação;
- ordenação;
- pesquisa;
- versionamento;
- breaking change;
- compatibilidade de API;
- contrato de erro;
- exposição de caso de uso através de HTTP.

**Implementação ASP.NET Core .NET 10:**

- implementação de endpoints HTTP com ASP.NET Core .NET 10;
- decisão entre Minimal APIs e Controllers;
- `TypedResults`, `Results.*`, `IResult`, `ActionResult<T>`, `ProblemDetails`;
- OpenAPI no .NET 10 (`Microsoft.AspNetCore.OpenApi`, `WithOpenApi()`, transformers);
- model binding, `[AsParameters]`, `[FromBody]`, `[FromQuery]`, `[FromRoute]`;
- validação na camada HTTP (FluentValidation no pipeline, `IMinimalValidation`);
- endpoint filters (`AddEndpointFilter`, `IEndpointFilter`);
- action filters (Controllers) quando aplicável;
- middleware pipeline (ordem, `UseWhen`, `MapWhen`);
- authN/authZ wiring (`AddAuthentication`, `[Authorize]`, `RequireAuthorization`);
- API versioning (`AddApiVersioning`, `MapApiVersionSet`);
- rate limiting (`AddRateLimiter`, `RateLimiterOptions`);
- output caching (`AddOutputCache`, `CacheOutput`);
- `System.Text.Json` source generated na borda da API;
- health checks, `MapHealthChecks`;
- logging estruturado na camada HTTP (`[LoggerMessage]`, `ILogger<T>`);
- estrutura do `Program.cs` e organização de endpoints por módulo com `MapGroup`.

### Não selecionar especialista-api automaticamente

Não selecionar quando a demanda for exclusivamente:

- regra de domínio sem exposição HTTP;
- Command/Query interno sem endpoint;
- persistência, infraestrutura, testes isolados;
- arquitetura global sem impacto na camada HTTP;
- refatoração sem impacto no contrato ou implementação HTTP.

### Combinações comuns

Novo endpoint simples:

```text
especialista-api + especialista-cqrs + Testes
```

Novo endpoint com regra de negócio:

```text
especialista-api + especialista-cqrs + DDD + Testes
```

Novo endpoint com persistência:

```text
especialista-api + especialista-cqrs + Infraestrutura + Testes
```

Novo endpoint completo:

```text
especialista-api + especialista-cqrs + DDD + Infraestrutura + Testes
```

Alteração de contrato existente:

```text
especialista-api + Testes
```

Alteração de endpoint que modifica caso de uso:

```text
especialista-api + especialista-cqrs + Testes
```

Alteração de endpoint que modifica regra de negócio:

```text
especialista-api + especialista-cqrs + DDD + Testes
```

Refatoração da camada HTTP (ex.: migrar Controllers para Minimal APIs):

```text
especialista-api + Testes
```

Correção de implementação HTTP (validação, middleware, retorno):

```text
especialista-api + Implementador
```

A Skill `especialista-api` não deve ser acionada somente porque uma implementação está em um projeto Web API. Ela deve ser selecionada quando o requisito possuir impacto real no contrato ou implementação HTTP.

---

## Regra específica — especialista-testes (Testes de Integração)

Selecionar a Skill `especialista-testes` quando a demanda envolver testes de integração:

- implementação de testes de integração (ex.: ASP.NET Core .NET 10, Spring Boot, Jest+Supertest);
- `WebApplicationFactory<Program>`, `TestServer`, `HttpClient` de teste (quando .NET);
- projeto de teste de integração (csproj Web SDK, `Microsoft.AspNetCore.Mvc.Testing`, xUnit) — quando .NET;
- banco de integração em container (TestContainers);
- fixtures (`IClassFixture`, `ICollectionFixture`, `IAsyncLifetime`);
- autenticação mock em testes de integração;
- antiforgery em testes;
- testes de API (rotas, verbos, status codes, `ProblemDetails`, paginação);
- testes de persistência contra banco real;
- isolamento, determinismo, paralelismo e execução seletiva em CI.

### Não selecionar para testes de integração

Não selecionar `especialista-testes` exclusivamente para testes de integração quando:

- estratégia de testes, cenários ou cobertura (já coberto pela mesma skill);
- regra de negócio sem integração a validar;
- Command/Query interno testável por unidade (teste unitário resolve);
- contrato HTTP sem necessidade de teste de integração.

### Combinações comuns

Novo endpoint com teste de integração:

```text
especialista-api + especialista-cqrs + especialista-testes + Implementador + Validador
```

Endpoint com regra de negócio e persistência:

```text
especialista-api + especialista-cqrs + DDD + especialista-infraestrutura + especialista-testes + Implementador + Validador
```

Testes de persistência (EF Core + PostgreSQL):

```text
especialista-infraestrutura + especialista-testes + Implementador + Validador
```

Correção de falha de integração:

```text
especialista-testes + Implementador + Validador
```

---

## Regra — Infraestrutura / Boas Práticas de Banco de Dados

Selecionar `especialista-infraestrutura` quando a demanda envolver:

- Persistência.
- Banco de dados (PostgreSQL, SQL Server, MySQL, MongoDB, Redis, DynamoDB).
- ORM (EF Core, Hibernate, Prisma, SQLAlchemy).
- Repository.
- Migration.
- Mapeamento de entidade para persistência.
- Transação técnica.
- Concorrência de persistência.
- Modelagem de dados (tabelas, colunas, índices, constraints).
- Boas práticas de banco de dados (normalização, naming, performance).
- Índices e planos de execução (EXPLAIN, ANALYZE).
- Estratégias de transação (optimistic locking, pessimistic locking).
- Soft delete, audit columns, multitenancy.
- Connection pooling, retry, resiliência.
- Integração com API externa.
- Client externo.
- Serviço externo.
- Mensageria.
- Fila.
- Broker.
- Cache.
- Storage.
- Filesystem.
- Cloud Storage.
- Adapter técnico.
- Retry.
- Timeout.
- Circuit Breaker.
- Idempotência técnica.
- Configuração técnica.
- Connection string.
- Dependência externa.
- Resiliência técnica.

---

## Combinações obrigatórias

### especialista-infraestrutura + DDD

Selecionar quando a infraestrutura precisar persistir:

- Entidades.
- Value Objects.
- Agregados.
- Estados.
- Estruturas definidas pelo domínio.

---

### especialista-infraestrutura + especialista-cqrs

Selecionar quando o caso de uso depender de:

- Persistência.
- Repository.
- Query especializada.
- Transação.
- Leitura otimizada.
- Escrita.
- Integração externa.

---

### especialista-infraestrutura + especialista-api

Selecionar quando um endpoint depender diretamente de:

- API externa.
- Client externo.
- Upload/download.
- Integração técnica.
- Recursos externos.

---

### especialista-infraestrutura + TESTES

Selecionar quando houver:

- Repository.
- Persistência.
- Migration.
- Integração externa.
- Mensageria.
- Cache.
- Storage.
- Resiliência.
- Concorrência.
- Transação.

---

### especialista-infraestrutura + DDD + especialista-cqrs + TESTES

Selecionar quando uma alteração envolver:

- Regra de negócio persistida.
- Novo agregado com persistência.
- Caso de uso completo envolvendo domínio e banco.
- Alteração de fluxo de escrita.
- Alteração de fluxo de leitura.
- Transação envolvendo domínio e persistência.

---

### especialista-infraestrutura + especialista-api + especialista-cqrs + TESTES

Selecionar quando uma alteração envolver:

- Endpoint.
- Caso de uso.
- Persistência ou integração externa.
- Testes de integração.

---

### especialista-infraestrutura + especialista-api + especialista-cqrs + DDD + TESTES

Selecionar quando a demanda representar um fluxo completo envolvendo:

`HTTP → Aplicação → Domínio → Infraestrutura → Persistência/Integração`

---

## Regra de não seleção

Não selecionar `especialista-infraestrutura` quando a demanda for exclusivamente:

- Regra de negócio.
- Entidade.
- Value Object.
- Agregado.
- Command.
- Query.
- Handler.
- Endpoint.
- Contrato HTTP.

Nesses casos, selecionar somente as Skills responsáveis.

---

## Regra de dependência

Quando `INFRA` depender de uma decisão de outra especialidade:

1. Consultar a decisão existente.
2. Não redefinir a responsabilidade da outra Skill.
3. Registrar somente a decisão técnica necessária.
4. Criar dependência explícita no handoff.

---

## Regra de implementação

`INFRA` nunca implementa código.

Após a análise:

`INFRA → HANDOFF → IMPLEMENTADOR`

---

## Regra de validação

`INFRA` não aprova a implementação.

Após a implementação:

`IMPLEMENTADOR → VALIDADOR`

Caso o Validador encontre problema de infraestrutura:

`VALIDADOR → INFRA → IMPLEMENTADOR → VALIDADOR`

A Skill de Infraestrutura deve analisar somente a parte relacionada à infraestrutura.

---

## Regra — ARQUITETURA MODULAR

Selecionar `especialista-arquitetura-modular` quando a demanda envolver:

- Alteração estrutural.
- Novo módulo.
- Novo projeto.
- Nova camada.
- Mudança de dependência.
- Mudança na direção das dependências.
- Comunicação entre módulos.
- Fronteiras entre módulos.
- Refatoração arquitetural.
- Alteração de responsabilidades estruturais.
- Novo contrato interno.
- Dependência circular.
- Alto acoplamento.
- Baixa coesão estrutural.
- Migração arquitetural.
- Alteração significativa na organização da solução.
- Introdução de componente estrutural compartilhado.

---

## Regra — não selecionar ARQ

Não selecionar `ARQ` quando a demanda for exclusivamente:

- Regra de negócio.
- Entidade.
- Value Object.
- Agregado.
- Command.
- Query.
- Handler.
- Endpoint.
- Request.
- Response.
- Repository simples já previsto na arquitetura.
- Teste isolado.
- Correção localizada sem impacto estrutural.

---

## ARQ + DDD

Selecionar:

`ARQ + DDD`

quando a alteração envolver simultaneamente:

- Modelo de domínio.
- Limites de módulo.
- Bounded Context.
- Agregados distribuídos entre módulos.
- Responsabilidades de domínio entre componentes.

---

## ARQ + especialista-cqrs

Selecionar:

`ARQ + especialista-cqrs`

quando houver alteração estrutural relacionada a:

- Application.
- Commands.
- Queries.
- Handlers.
- Separação entre leitura e escrita.
- Fluxo entre módulos.

---

## ARQ + API

Selecionar:

`ARQ + API`

quando houver alteração estrutural relacionada a:

- API.
- Módulos expostos.
- Organização dos endpoints.
- Fronteiras HTTP.
- Comunicação entre API e módulos.

---

## ARQ + INFRA

Selecionar:

`ARQ + INFRA`

quando houver alteração estrutural relacionada a:

- Banco.
- Persistência.
- Infraestrutura.
- Integrações.
- Mensageria.
- Storage.
- Cache.
- Adapters.
- Dependências técnicas.

---

## ARQ + TESTES

Selecionar:

`ARQ + TESTES`

quando uma alteração arquitetural puder afetar:

- Testabilidade.
- Isolamento.
- Estratégia de testes.
- Integração entre módulos.
- Contratos.

---

## Fluxo completo

Selecionar:

`ARQ + DDD + especialista-cqrs + especialista-api + INFRA + TESTES`

quando a demanda representar uma mudança estrutural significativa que atravesse múltiplas camadas ou módulos.

---

## Regra de decisão arquitetural

Sempre que uma demanda puder ser implementada sem alterar:

- módulos;
- camadas;
- dependências;
- fronteiras;
- contratos internos;

não introduzir ARQ apenas por formalidade.

---

## Regra de implementação

`ARQ` nunca implementa código.

Fluxo:

`ARQ → HANDOFF → IMPLEMENTADOR`

---

## Regra de validação

`ARQ` não aprova implementação.

Fluxo:

`IMPLEMENTADOR → VALIDADOR`

Se o Validador identificar problema estrutural:

`VALIDADOR → ARQ → IMPLEMENTADOR → VALIDADOR`

A Skill ARQ analisa a decisão arquitetural.

O Implementador realiza a alteração.

---










