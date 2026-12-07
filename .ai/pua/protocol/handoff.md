---
id: handoff
tipo: protocolo
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/protocolo
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Handoff Universal entre Agentes

## 1. Objetivo

O Handoff é o protocolo oficial de comunicação entre agentes.

Ele permite que o resultado produzido por um agente seja consumido por outro
agente sem depender do histórico completo da conversa.

O Handoff deve ser:

- objetivo;
- rastreável;
- verificável;
- independente da ferramenta;
- independente do modelo;
- orientado à próxima etapa.


---

# 2. Princípio fundamental

O agente que recebe um Handoff deve conseguir executar sua responsabilidade
sem precisar conhecer toda a conversa anterior.

O Handoff deve responder:

1. O que foi analisado?
2. O que foi decidido?
3. Por que foi decidido?
4. O que o próximo agente precisa saber?
5. O que o próximo agente precisa fazer?
6. O que ainda está pendente?
7. Existem conflitos?
8. Existem restrições?

---

# 3. Regra de contexto mínimo

O Handoff deve conter somente informações necessárias para a próxima etapa.

Não incluir:

- histórico completo da conversa;
- raciocínio interno;
- informações irrelevantes;
- decisões não relacionadas;
- arquivos não relacionados;
- explicações repetitivas.

---

# 4. Tipos de Handoff

Existem os seguintes tipos:

- ANALISE
- DECISAO
- CONTRATO
- IMPLEMENTACAO
- VALIDACAO
- CORRECAO
- BLOQUEIO
- CONFLITO

---

# 5. Identificação

Todo Handoff deve possuir:

ID

Formato:

HANDOFF-001

HANDOFF-002

HANDOFF-003

---

# 6. Identificação da demanda

Todo Handoff deve possuir:

DEMANDA

Exemplo:

REQ-001

---

# 7. Agente de origem

Informar:

AGENTE_ORIGEM

Exemplo:

DDD

CQRS

API

IMPLEMENTADOR

VALIDADOR

---

# 8. Agente de destino

Informar:

AGENTE_DESTINO

Exemplo:

CQRS

IMPLEMENTADOR

VALIDADOR

ORQUESTRADOR

---

# 9. Responsabilidade

Informar qual responsabilidade foi executada.

Exemplo:

"Definir onde a regra de alteração de preço deve residir."

---

# 10. Status

Utilizar somente:

CONCLUIDO

PARCIAL

BLOQUEADO

CONFLITO

REPROVADO

APROVADO

---

# 11. Requisito relacionado

Toda decisão relevante deve apontar para o requisito correspondente.

Exemplo:

REQ-001

---

# 12. Critério de aceite relacionado

Quando aplicável:

CA-001

CA-002

---

# 13. Decisões

Decisões devem possuir identificadores únicos.

Exemplo:

DDD-001

DDD-002

CQRS-001

API-001

---

# 14. Formato de decisão

Utilizar:

## DECISÃO

ID:

{{ID}}

Título:

{{TITULO}}

Decisão:

{{DECISAO}}

Motivo:

{{MOTIVO}}

Impacto:

{{IMPACTO}}

---

# 15. Contratos

Contratos devem possuir identificadores.

Exemplo:

CONTRACT-001

---

# 16. Formato de contrato

## CONTRATO

ID:

{{ID}}

Nome:

{{NOME}}

Entrada:

{{ENTRADA}}

Saída:

{{SAIDA}}

Comportamento:

{{COMPORTAMENTO}}

Erros:

{{ERROS}}

Restrições:

{{RESTRICOES}}

Consumidor:

{{CONSUMIDOR}}

---

# 17. Regras

Regras importantes devem possuir identificadores.

Exemplo:

RULE-001

---

# 18. Formato de regra

## REGRA

ID:

{{ID}}

Descrição:

{{DESCRICAO}}

Quando:

{{CONDICAO}}

Deve:

{{COMPORTAMENTO}}

Não deve:

{{RESTRICAO}}

---

# 19. Dependências

Informar dependências necessárias.

Exemplo:

DEP-001

Descrição:

"Produto deve existir antes da execução do comando."

---

# 20. Restrições

Registrar restrições que o próximo agente deve respeitar.

Exemplo:

- Não alterar contrato HTTP.
- Não criar nova dependência.
- Regra deve permanecer no domínio.
- Não modificar banco de dados.

---

# 21. Arquivos relevantes

Quando necessário:

ARQUIVOS_RELEVANTES

Exemplo:

src/Domain/Produto.cs

src/Application/Produtos/AlterarPrecoCommand.cs

---

# 22. Evidências

Decisões importantes devem possuir evidência.

Exemplos:

- requisito;
- código existente;
- documentação;
- teste;
- comportamento atual.

Não registrar afirmações sem evidência quando a evidência estiver disponível.

---

# 23. Riscos

Registrar riscos conhecidos.

Exemplo:

RISK-001

Descrição:

"Alteração pode afetar consumidores existentes."

Impacto:

ALTO

---

# 24. Dúvidas

Registrar dúvidas que ainda não foram resolvidas.

Exemplo:

QUESTION-001

Pergunta:

"O preço pode ser alterado quando o produto estiver inativo?"

Impacto:

ALTO

---

# 25. Bloqueios

Quando a dúvida impedir a execução:

registrar como bloqueio.

Exemplo:

BLOCK-001

Descrição:

"Não é possível definir a regra sem saber se produtos inativos podem sofrer
alteração de preço."

---

# 26. Conflitos

Quando duas decisões forem incompatíveis:

registrar:

CONFLICT-001

Exemplo:

DDD-001:
Preço deve ser alterado dentro da entidade.

CQRS-002:
Handler deve alterar diretamente o campo de preço.

Conflito:

As duas decisões são incompatíveis.

---

# 27. Próxima ação

Todo Handoff deve informar explicitamente:

PROXIMA_ACAO

Exemplo:

"Implementar alteração de preço utilizando Produto.AlterarPreco()."

---

# 28. Próximo agente

Informar:

PROXIMO_AGENTE

Exemplo:

IMPLEMENTADOR

---

# 29. Formato padrão

Utilizar o seguinte formato:

# HANDOFF

ID:

{{HANDOFF_ID}}

DEMANDA:

{{DEMANDA_ID}}

STATUS:

{{STATUS}}

AGENTE_ORIGEM:

{{AGENTE}}

AGENTE_DESTINO:

{{AGENTE}}

---

# SKILL.md DE ORIGEM

> Obrigatório quando o agente de origem for uma Skill especialista
> (PROTOCOL-DECISION-004). Origem `IMPLEMENTADOR`/`VALIDADOR`/`ORQUESTRADOR`
> usa `N/A`.

SKILL_MD_PATH:

{{SKILL_MD_PATH}}

SKILL_MD_VERSAO:

{{SKILL_MD_VERSAO}}

SKILL_MD_REVISADA:

{{SKILL_MD_REVISADA}}

---

# PADRÕES APLICADOS DA SKILL.md

> Lista de IDs de padrões da SKILL.md que orientaram as decisões desta etapa
> (PROTOCOL-DECISION-005). Ex.: `DDD-D2`, `INFRA-I1`, `API-A2`, `TEST-T2`.
> Se nenhum padrão se aplica: `NAO_APLICAVEL` (com justificativa).

| ID do padrão | Descrição/resumo | Decisão(ões) relacionada(s) |
| ------------ | ---------------- | --------------------------- |
| {{PADRAO_ID}} | {{PADRAO_DESCRICAO}} | {{DECISAO_ID}} |

---

# RESPONSABILIDADE

{{RESPONSABILIDADE}}

---

# CONTEXTO

{{CONTEXTO_MINIMO}}

---

# REQUISITOS RELACIONADOS

- {{REQ}}

---

# CRITÉRIOS DE ACEITE RELACIONADOS

- {{CA}}

---

# DECISÕES

## {{DECISAO_ID}}

Título:

{{TITULO}}

Decisão:

{{DECISAO}}

Motivo:

{{MOTIVO}}

Impacto:

{{IMPACTO}}

---

# CONTRATOS

## {{CONTRACT_ID}}

Nome:

{{NOME}}

Entrada:

{{ENTRADA}}

Saída:

{{SAIDA}}

Comportamento:

{{COMPORTAMENTO}}

Erros:

{{ERROS}}

Restrições:

{{RESTRICOES}}

---

# REGRAS

## {{RULE_ID}}

{{REGRA}}

---

# RESTRIÇÕES

- {{RESTRICAO}}

---

# DEPENDÊNCIAS

- {{DEPENDENCIA}}

---

# ARQUIVOS RELEVANTES

- {{ARQUIVO}}

---

# EVIDÊNCIAS

- {{EVIDENCIA}}

---

# RISCOS

- {{RISCO}}

---

# DÚVIDAS

- {{DUVIDA}}

---

# BLOQUEIOS

- {{BLOQUEIO}}

---

# CONFLITOS

- {{CONFLITO}}

---

# PRÓXIMA AÇÃO

{{PROXIMA_ACAO}}

---

# PRÓXIMO AGENTE

{{PROXIMO_AGENTE}}

---

# 30. Handoff de especialista

Um especialista deve entregar:

- decisões;
- regras;
- contratos;
- restrições;
- dependências;
- riscos;
- dúvidas;
- conflitos.

Não deve entregar código.

## 30.1 Leitura obrigatória da SKILL.md (PROTOCOL-DECISION-004/005)

Todo Handoff de Skill especialista DEVE registrar:

- `SKILL_MD_PATH` — caminho da SKILL.md lida;
- `SKILL_MD_VERSAO` — versão lida;
- `SKILL_MD_REVISADA: true`;
- `PADROES_APLICADOS` — lista de IDs de padrões aplicados;
- `PADRAO_ORIGEM` em cada decisão (ID do padrão que a originou).

Um Handoff de Skill sem esses campos é estruturalmente incompleto e o
`HANDOFF_CHECK` do Orquestrador retorna `REQUEST_CORRECTION`.

---

# 31. Handoff do Implementador

O Implementador deve entregar:

- status;
- resumo da implementação;
- arquivos alterados;
- decisões aplicadas;
- contratos implementados;
- testes;
- build;
- problemas;
- pendências;
- dúvidas;
- próxima ação.

---

# 32. Handoff do Validador

O Validador deve entregar:

- APROVADO ou REPROVADO;
- requisitos verificados;
- critérios verificados;
- decisões verificadas;
- contratos verificados;
- testes;
- build;
- problemas;
- severidade;
- evidências;
- correção esperada.

---

# 33. Handoff de reprovação

Quando uma implementação for reprovada:

o Handoff deve identificar exatamente:

1. o que está errado;
2. onde está errado;
3. qual requisito foi violado;
4. qual decisão foi violada;
5. qual contrato foi violado;
6. qual é o impacto;
7. o que deve ser corrigido.

---

# 34. Handoff de correção

Uma correção deve referenciar o problema original.

Exemplo:

Problema:

VAL-003

Correção:

CORRECTION-003

Assim:

VAL-003
↓
CORRECTION-003
↓
IMPLEMENTADOR
↓
VALIDADOR

---

# 35. Handoff não contém raciocínio interno

Não registrar:

- cadeia de pensamento;
- raciocínio privado;
- pensamentos internos;
- deliberações internas do modelo.

Registrar somente:

- conclusão;
- justificativa objetiva;
- evidência;
- impacto;
- decisão.

---

# 36. Handoff deve ser verificável

Evitar:

"Essa é a melhor solução."

Preferir:

"A regra foi colocada na entidade Produto porque o requisito determina que
a alteração deve respeitar a invariável X."

---

# 37. Handoff deve ser acionável

Evitar:

"Talvez seja necessário alterar o Handler."

Preferir:

"Alterar o Handler X para utilizar o contrato CONTRACT-001."

---

# 38. Handoff deve evitar ambiguidades

Evitar:

"Validar preço."

Preferir:

"Preço deve ser maior que zero e menor ou igual ao limite definido pela regra
RULE-001."

---

# 39. Handoff incremental

Um Handoff pode referenciar Handoffs anteriores.

Exemplo:

HANDOFF-001
↓
HANDOFF-002
↓
HANDOFF-003

Não duplicar todo o conteúdo anterior.

Incluir somente o que mudou ou é necessário.

---

# 40. Handoff de revisão

Quando um especialista revisar uma decisão:

referenciar a decisão anterior.

Exemplo:

DECISÃO ANTERIOR:

DDD-001

NOVA DECISÃO:

DDD-004

MOTIVO DA ALTERAÇÃO:

{{MOTIVO}}

---

# 41. Regra de compatibilidade

O Handoff deve ser texto simples em Markdown.

Não depender de:

- JSON proprietário;
- banco de dados;
- API específica;
- ferramenta específica;
- formato proprietário de agente.

Isso garante compatibilidade entre diferentes ferramentas.

---

# 42. Regra de portabilidade

O mesmo Handoff deve poder ser entregue:

- manualmente;
- como arquivo;
- como prompt;
- como contexto;
- como mensagem entre agentes;
- através de automação.

---

# 43. Regra de leitura

O agente receptor deve ler:

1. status;
2. responsabilidade;
3. decisões;
4. contratos;
5. restrições;
6. próxima ação;
7. bloqueios;
8. conflitos.

Somente depois consultar detalhes adicionais.

---

# 44. Regra de saída

Todo agente deve produzir Handoff ao finalizar sua responsabilidade.

Nenhuma etapa deve terminar sem uma saída formal.

---

# 45. Regra final

O Handoff é o contrato entre agentes.

O agente de origem é responsável por fornecer informações suficientes.

O agente de destino é responsável por respeitar o Handoff.

Nenhum agente deve depender do histórico completo da conversa para executar sua
responsabilidade.

Informação importante deve ser registrada.

Decisão importante deve possuir ID.

Problema importante deve possuir evidência.

Conflito importante deve ser explicitamente registrado.

A comunicação entre agentes deve ser objetiva, rastreável e verificável.

# 46. Controle de Execução

- Mensagem origem: MSG-XXX
- Ciclo: {{CICLO}}
- Tentativa: {{TENTATIVA}}
- Estado anterior: {{ESTADO_ANTERIOR}}
- Estado atual: {{ESTADO_ATUAL}}
- Próximo responsável: {{RESPONSAVEL}}
- Próxima ação: {{ACAO}}

Isso permite rastrear:

```text
REQ-042
 │
 ├── MSG-001
 │     └── DDD
 │
 ├── MSG-002
 │     └── CQRS
 │
 ├── MSG-003
 │     └── API
 │
 ├── IMP-001
 │
 ├── VAL-001
 │     └── REPROVADO
 │
 ├── COR-001
 │     └── API
 │
 ├── IMP-002
 │
 └── VAL-002
       └── APROVADO
```

---

## Governança de Decisões

Todo Handoff que transportar decisões deve informar:

- ID da decisão;
- estado;
- especialista responsável;
- decisões superseded;
- decisões conflitantes;
- contratos relacionados.

Somente decisões vigentes devem ser tratadas como orientação obrigatória.

Exemplo:

DEC-005
Estado: APROVADA
Responsável: DDD
Vigente: SIM

DEC-002
Estado: SUPERSEDED
Substituída por: DEC-005
Vigente: NÃO

---

# 47. Organização dos arquivos de Handoff (PROTOCOL-DECISION-010)

A partir de novas demandas, os Handoffs são organizados por demanda:

```text
.ai/docs/handoffs/
├── REQ-001/                       ← estrutura legada (plana, não migrada)
│   └── HANDOFF-001..011-*.md
├── REQ-002/
│   ├── HANDOFF-001-ORQ-intake.md
│   ├── HANDOFF-002-ARQ-to-ORQ.md
│   ├── ...
│   ├── HANDOFF-NNN-IMP-map.md     ← mapeamento padrão → implementação (PROTOCOL-DECISION-008)
│   └── HANDOFF-NNN-IMP-to-VAL.md
└── REQ-XXX/
    └── ...
```

Regras:

- a convenção de nomenclatura `HANDOFF-NNN-<origem>-<destino>.md` permanece;
- o mapeamento do Implementador usa `HANDOFF-NNN-IMP-map.md`;
- Handoffs de demandas anteriores à PROTOCOL-DECISION-010 não são migrados.

