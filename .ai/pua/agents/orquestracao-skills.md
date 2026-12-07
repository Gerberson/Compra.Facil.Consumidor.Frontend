---
id: orquestracao-skills
tipo: agente
status: ATIVO
versao: "1.0.0"
area: skills
tags:
  - tipo/agente
  - escopo/framework
derivado_de: agents/regras-selecao-especialistas.md
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]



## 1. OBJETIVO

> **DOCUMENTO DERIVADO** (canonicidade: [[pua/protocol/canonicidade|Canonicidade]]).
> A **regra** de selecao, classificacao, grafo, paralelismo e dependencias
> vive em [[pua/agents/regras-selecao-especialistas|regras-selecao-especialistas]] (canonico) e
> [[pua/agents/roteamento-especialistas|roteamento-especialistas]].
> Este arquivo guarda apenas o que o canonico **nao** cobre:
> **exemplos worked de grafo de execucao**, um por tipo de demanda.
> Nenhuma linha aqui cria regra nova.

# Orquestracao de Skills - Exemplos de grafo

## Como usar

1. Determine a classificacao da demanda e os especialistas necessarios
   conforme [[pua/agents/regras-selecao-especialistas|regras-selecao-especialistas]].
2. Escolha o grafo correspondente abaixo.
3. Consulte [[pua/agents/roteamento-especialistas|roteamento-especialistas]] para as
   condicoes de paralelismo e sequencia.

## Exemplos worked

Cada exemplo mostra o grafo resultante e o porque. Nenhum introduz regra nova.

# 1. Exemplo - novo CRUD simples

Requisito:

```text
Criar cadastro de Produto.
```

Não selecionar automaticamente:

```text
ARQUITETURA
DDD
CQRS
API
INFRAESTRUTURA
TESTES
```

Primeiro analisar o projeto existente.

Se o domínio já estiver definido:

```text
CQRS
API
INFRAESTRUTURA
TESTES
```

podem ser suficientes.

Se não houver nova regra de domínio, não chamar DDD apenas por formalidade.

Se não houver problema de design, não chamar ou .

---

# 2. Exemplo - nova regra de negocio

```text
"Produto não pode ser vendido quando estoque estiver indisponível."
```

Selecionar:

```text
DDD
TESTES
```

Se existir novo caso de uso:

```text
DDD
CQRS
TESTES
```

Se também houver endpoint:

```text
DDD
CQRS
API
TESTES
```

---

# 3. Exemplo - multiplos algoritmos

```text
"Preço deve ser calculado de formas diferentes conforme o tipo de cliente."
```

Selecionar:

```text
DDD
TESTES
```

pode ser adicionado se houver problema concreto de responsabilidade ou dependência.

Possível avaliação:

```text
Strategy
```

Mas Strategy não deve ser adotado automaticamente.

---

# 4. Exemplo - nova integracao externa

Selecionar:

```text
INFRAESTRUTURA
TESTES
```

Adicionar:

```text
DDD
```

se houver regra de negócio relacionada.

Adicionar:

```text
CQRS
```

se houver novo caso de uso.

Adicionar:

```text
API
```

se houver novo endpoint.

Adicionar:

se houver problema concreto de adaptação/composição.

---

# 5. Exemplo - mudanca arquitetural

Selecionar:

```text
ARQUITETURA
```

Adicionar Skills afetadas pela mudança.

Exemplo:

```text
ARQUITETURA
   ↓
DDD
   ↓
CQRS
   ↓
INFRAESTRUTURA
   ↓
TESTES
```

Não chamar todas as Skills se a alteração não afetar suas responsabilidades.

---

# 6. Exemplo - feature frontend

Requisito:

```text
Nova tela de Gestão de Estoque para o app do consumidor (mobile e desktop).
```

Grafo padrão (PROTOCOL-DECISION-044):

```text
especialista-arquiteto-frontend (ARQFE)
   ↓
especialista-implementador-frontend (IMPFE)
   ↓
IMPLEMENTADOR
   ↓
especialista-validador-frontend (VALFE)
   ↓
VALIDADOR
```

Por que este grafo:

- ARQFE define a especificação da feature (componentes, estados, UI/UX,
  responsividade, integração com API) — não implementa.
- IMPFE só faz sentido depois de ARQFE (dependência direta; nunca em paralelo).
- VALFE só faz sentido depois do IMPLEMENTADOR (valida código, não intenção).
- Se a demanda passar no fast-path SIMPLES (execucao-final.md secao 9.1), o grafo
  reduz a IMPLEMENTADOR → VALIDADOR.
- Se a feature consumir contrato de API novo, especialista-api pode ser
  adicionada em paralelo com ARQFE.

---

## Navegacao

- [[pua/agents/regras-selecao-especialistas|Regras de selecao de especialistas]] (canonico)
- [[pua/agents/roteamento-especialistas|Roteamento de especialistas]] (canonico)
- [[pua/protocol/canonicidade|Canonicidade do framework]]









