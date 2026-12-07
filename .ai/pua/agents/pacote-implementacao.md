---
id: pacote-implementacao
tipo: agente
status: ATIVO
versao: "1.0.0"
area: implementacao
tags:
  - tipo/agente
  - escopo/framework
derivado_de: protocol/execucao-final.md
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Pacote de Implementação

# Objetivo

O Pacote de Implementação é o artefato consolidado que representa tudo que o Implementador precisa saber para executar uma demanda.

O Implementador NÃO deve precisar reconstruir as decisões dos especialistas.

O pacote deve transformar:

ESPECIALISTAS
    ↓
ANÁLISES
    ↓
DECISÕES
    ↓
CONTRATOS
    ↓
REGRAS
    ↓
PACOTE DE IMPLEMENTAÇÃO
    ↓
IMPLEMENTADOR

---

# Princípio fundamental

O Pacote de Implementação não é uma nova análise.

Ele é uma consolidação objetiva das decisões já produzidas.

O Orquestrador não deve inventar decisões durante a consolidação.

Se uma decisão necessária não existir:

- solicitar ao especialista responsável;
- registrar uma lacuna;
- registrar um bloqueio quando necessário.

---

# Responsável

O Orquestrador é responsável por criar o Pacote de Implementação.

O Implementador é responsável por consumi-lo.

O Validador deve conseguir rastrear a implementação de volta ao pacote.

---

# Conteúdo obrigatório

Todo Pacote de Implementação deve conter:

1. identificação da demanda;
2. objetivo;
3. requisito;
4. critérios de aceite;
5. escopo;
6. fora do escopo;
7. decisões;
8. contratos;
9. regras de negócio;
10. restrições;
11. dependências;
12. arquivos relevantes;
13. testes esperados;
14. riscos;
15. dúvidas;
16. bloqueios;
17. critérios de conclusão;
18. Handoffs relacionados.

---

# Identificação

Cada pacote deve possuir:

- ID da demanda;
- ID do pacote;
- versão;
- data;
- estado;
- responsável pela consolidação.

Exemplo:

REQ-042
IMP-042
versão 1

---

# Estados

Um pacote pode possuir:

- EM_CONSOLIDACAO
- PRONTO
- EM_IMPLEMENTACAO
- IMPLEMENTADO
- INVALIDADO
- SUBSTITUIDO

Somente pacotes PRONTO podem ser enviados ao Implementador.

---

# Regra de prontidão

O pacote somente pode receber:

PRONTO

quando:

- especialistas necessários concluíram;
- Handoffs estão válidos;
- decisões necessárias existem;
- contratos necessários existem;
- conflitos foram resolvidos;
- bloqueios impeditivos foram resolvidos;
- critérios de aceite estão definidos;
- escopo está definido;
- Implementador possui contexto suficiente.

---

# Não é permitido

O Orquestrador não pode marcar o pacote como PRONTO quando:

- existe conflito não resolvido;
- existe decisão crítica ausente;
- existe contrato obrigatório ausente;
- existe bloqueio impeditivo;
- o requisito ainda está ambíguo;
- a implementação exigiria decisão de negócio ainda não tomada.

---

# Escopo

O pacote deve deixar explícito:

## Incluído

- {{ITEM}}

## Não incluído

- {{ITEM}}

O Implementador não deve expandir o escopo por iniciativa própria.

---

# Decisões

As decisões devem ser referenciadas por ID.

Exemplo:

- DDD-001 — entidade deve proteger a regra de negócio.
- CQRS-002 — operação será representada por command.
- API-001 — endpoint utilizará POST.

Não copiar análises extensas dos especialistas.

---

# Contratos

Referenciar somente contratos que precisam ser respeitados.

Exemplo:

- API-003
- DOMAIN-002
- INFRA-001

---

# Regras de negócio

As regras devem ser objetivas e verificáveis.

Exemplo:

- Produto inativo não pode ser vendido.
- Estoque não pode ficar abaixo de zero.
- SKU deve ser único.

Não transformar hipóteses em regras.

---

# Restrições

Registrar restrições técnicas ou funcionais.

Exemplo:

- manter compatibilidade com API existente;
- não alterar contrato público;
- utilizar infraestrutura existente;
- não criar novo módulo sem necessidade.

---

# Arquivos relevantes

Listar somente arquivos relevantes.

Exemplo:

```text
src/Domain/Produto.cs
src/Application/Produtos/CriarProdutoCommand.cs
src/Api/ProdutosController.cs
tests/Domain/ProdutoTests.cs
```

Não enviar o projeto inteiro sem necessidade.

---

# Testes esperados

O pacote deve indicar o que precisa ser comprovado.

Exemplo:

* criação válida;
* rejeição de preço negativo;
* rejeição de SKU duplicado;
* endpoint retornando HTTP 201;
* persistência correta.

Não definir implementação do teste quando isso não for responsabilidade do pacote.

---

# Riscos

Registrar riscos conhecidos.

Exemplo:

* alteração pode afetar consumidores existentes;
* mudança de contrato pode gerar incompatibilidade;
* regra possui impacto em outros casos de uso.

---

# Critérios de conclusão

A implementação somente será considerada pronta quando:

* código implementado;
* testes executados;
* build executado;
* critérios de aceite atendidos;
* contratos respeitados;
* Validador aprovar.

---

# Regra de decisão do Implementador

O Implementador pode decidir:

* nomes locais;
* organização interna;
* detalhes de implementação;
* pequenas escolhas técnicas sem impacto arquitetural;
* detalhes de testes;
* refatorações locais necessárias.

O Implementador NÃO pode decidir sozinho:

* novas regras de negócio;
* mudança de requisito;
* alteração de contrato;
* mudança arquitetural;
* mudança de fronteira de módulo;
* adoção de padrão arquitetural relevante;
* alteração de decisão de especialista.

Quando necessário:

IMPLEMENTADOR
↓
BLOQUEIO / DÚVIDA
↓
ORQUESTRADOR
↓
ESPECIALISTA
↓
NOVA DECISÃO
↓
PACOTE ATUALIZADO
↓
IMPLEMENTADOR

---

# Princípio de mudança mínima

O Implementador deve realizar a menor alteração necessária para atender:

* requisito;
* critérios de aceite;
* decisões;
* contratos;
* regras.

Não realizar melhorias não relacionadas.

---

# Versionamento

Quando uma decisão ou contrato mudar durante a implementação:

1. não alterar silenciosamente o pacote;
2. registrar a mudança;
3. criar nova versão;
4. atualizar o plano;
5. informar o Implementador;
6. manter rastreabilidade.

Exemplo:

IMP-042 v1
IMP-042 v2

---

# Rastreabilidade

O pacote deve permitir:

REQ-042
↓
CA-001
↓
DDD-001
↓
CONTRACT-002
↓
IMP-042
↓
VAL-042
↓
APROVADO

---

# Resultado

O Pacote de Implementação deve responder:

* O que deve ser feito?
* Por que deve ser feito?
* Qual comportamento é esperado?
* Quais regras precisam ser respeitadas?
* Quais decisões já foram tomadas?
* Quais contratos devem ser respeitados?
* O que está dentro do escopo?
* O que está fora?
* Quais arquivos são relevantes?
* Quais testes precisam existir?
* O que impede a implementação?
* Como saberemos que terminou?

# 4. Atualização do Implementador

No `.ai/pua/agents/implementador.md`, adicione:

# Uma regra especialmente importante

O Pacote de Implementação não deve virar um documento gigante.

Ele deve ser um índice operacional.

Por exemplo, em vez de colocar:

DDD decidiu que...
[20 parágrafos]

usar:

DDD-003

e, quando necessário, o Implementador consulta:

.ai/docs/artifacts/decisoes/REQ-042-DDD-003.md

Assim temos:

```text
PACOTE
  │
  ├── DDD-003 ──────────→ decisão detalhada
  ├── CQRS-002 ─────────→ decisão detalhada
  ├── API-001 ──────────→ contrato detalhado
  └── TEST-004 ─────────→ análise de testes
```

O pacote continua pequeno, enquanto a informação permanece persistente.


