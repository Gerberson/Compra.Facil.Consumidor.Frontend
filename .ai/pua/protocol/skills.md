---
id: skills
tipo: protocolo
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/protocolo
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Contrato de Execução das Skills

## 1. Objetivo

Definir o contrato universal para execução das Skills especialistas.

Este contrato permite que qualquer Skill seja executada por diferentes:

- agentes;
- modelos;
- IDEs;
- CLIs;
- plataformas;
- provedores de IA.

A Skill deve depender deste contrato, e não de uma ferramenta específica.

---

## 2. Princípio

Uma Skill é uma unidade especialista de conhecimento e execução.

Ela recebe:

```text
Request
+
Contexto
+
Responsabilidade
```

e produz:

```text
Análise
+
Decisões
+
Contratos
+
Regras
+
Riscos
+
Handoff
```

A Skill não controla o pipeline.

Quem controla o pipeline é o Orquestrador.

---

## 3. Ciclo de execução

O ciclo oficial é:

```text
RECEBER
    ↓
VALIDAR ENTRADA
    ↓
LER SKILL.md CANÔNICA          ← PROTOCOL-DECISION-004
    ↓
ANALISAR CONTEXTO
    ↓
EXECUTAR RESPONSABILIDADE
    ↓
PRODUZIR RESULTADO
    ↓
VALIDAR SAÍDA
    ↓
CRIAR HANDOFF
    ↓
ENTREGAR AO ORQUESTRADOR
```

> **Regra (PROTOCOL-DECISION-004):** toda Skill DEVE ler integralmente a sua
> `SKILL.md` canônica em `.ai/pua/skills/<skill>/SKILL.md` ANTES de analisar o
> contexto ou produzir qualquer decisão. A Skill deve registrar
> `SKILL_MD_REVISADA: true`, `SKILL_MD_PATH`, `SKILL_MD_VERSAO` e
> `PADROES_APLICADOS` (seção 29). Decisões que não citem os padrões aplicáveis da
> SKILL.md violam este contrato.

---

## 4. Responsabilidade da Skill

A Skill deve:

1. entender a Request;
2. analisar somente o necessário;
3. respeitar sua especialidade;
4. utilizar o contexto recebido;
5. identificar decisões necessárias;
6. identificar contratos necessários;
7. identificar regras relevantes;
8. identificar riscos;
9. identificar conflitos;
10. identificar bloqueios;
11. produzir saída acionável;
12. entregar Handoff válido.

---

## 5. Limites

A Skill não deve:

* implementar código;
* alterar código;
* alterar testes;
* executar responsabilidades de outra Skill;
* alterar requisitos;
* alterar decisões aprovadas;
* alterar contratos aprovados;
* expandir escopo;
* aprovar implementação;
* decidir fora de sua autoridade.

Quando encontrar uma questão fora de sua especialidade:

```text
BLOCK
```

ou:

```text
CONFLICT
```

deve ser produzido quando aplicável.

---

## 6. Entrada obrigatória

Toda execução de Skill deve receber:

```text
REQ_ID
REQUEST_ID
SKILL
RESPONSABILIDADE
OBJETIVO
REQUISITO
CRITERIOS_DE_ACEITE
ESCOPO
FORA_DO_ESCOPO
CONTEXTO
DECISOES_RELEVANTES
CONTRATOS_RELEVANTES
REGRAS
RESTRICOES
ARQUIVOS_RELEVANTES
DEPENDENCIAS
RISCOS_CONHECIDOS
```

Campos não aplicáveis podem ser:

```text
N/A
```

`CONTEXTO` aceita duas formas (ORCH-DECISION-007):

- conteúdo mínimo do bloco colado no Request; ou
- **lista de notas filtradas** — caminhos de notas do vault selecionadas por
  frontmatter (`req/`, `tipo/`, `prefixo/`), que a instância lê integralmente.

Com notas filtradas, o Request registra a lista e o filtro usado; a Skill lê as
notas e não exige o conteúdo reproduzido. O contexto mínimo permanece
obrigatório.

---

## 7. Contexto

A Skill deve receber somente o contexto necessário para executar sua responsabilidade.

A ausência de informação necessária não deve ser preenchida por suposição.

Quando o contexto for insuficiente:

```text
CONTEXT_REQUEST
```

deve ser produzido.

A Skill deve especificar:

* informação necessária;
* motivo;
* onde ela provavelmente está;
* impacto de continuar sem ela.

---

## 8. Requisito

A Skill deve tratar o requisito fornecido como fonte de verdade.

Não deve:

* inventar comportamento;
* adicionar funcionalidades;
* remover requisitos;
* reinterpretar requisitos para facilitar implementação.

Quando houver ambiguidade relevante:

```text
BLOCK
```

ou:

```text
CONFLICT
```

deve ser produzido.

---

## 9. Critérios de aceite

A Skill deve considerar os critérios de aceite fornecidos.

Quando identificar que um critério exige decisão dentro de sua especialidade, deve produzir uma decisão identificada.

Exemplo:

```text
DDD-001
CQRS-001
API-001
INFRA-001
TEST-001
```

---

## 10. Execução sem código

Skills especialistas não devem modificar código.

A Skill pode:

* ler código;
* analisar código;
* identificar arquivos;
* identificar estruturas;
* propor mudanças;
* produzir contratos;
* produzir decisões;
* produzir regras;
* produzir riscos.

A implementação pertence ao Implementador.

---

## 11. Decisões

Toda decisão relevante deve possuir ID único.

Formato recomendado:

```text
<SKILL>-<NUMERO>
```

Exemplo:

```text
DDD-001
DDD-002
```

A decisão deve conter:

```text
ID:
DECISAO:
JUSTIFICATIVA:
EVIDENCIA:
IMPACTO:
DEPENDENCIAS:
RISCOS:
PADRAO_ORIGEM:            ← ID do padrão da SKILL.md que originou a decisão (PROTOCOL-DECISION-004)
```

`PADRAO_ORIGEM` deve referenciar um padrão real definido na `SKILL.md` da Skill
(ex.: `DDD-D2`, `INFRA-I1`, `API-A2`, `TEST-T2`). Quando a decisão for de
responsabilidade própria da Skill sem padrão catalogado correspondente, usar
`PADRAO_ORIGEM: NAO_APLICAVEL` e justificar.

A Skill não deve apresentar preferência pessoal como decisão obrigatória.

---

## 12. Contratos

Quando a responsabilidade exigir um contrato, a Skill deve produzir:

```text
ID:
TIPO:
CONTRATO:
ENTRADA:
SAIDA:
REGRAS:
PRE_CONDICOES:
POS_CONDICOES:
ERROS:
COMPATIBILIDADE:
IMPACTO:
```

Contratos devem ser objetivos e verificáveis.

---

## 13. Regras

Quando identificar uma regra, registrar:

```text
ID:
REGRA:
CONDICAO:
COMPORTAMENTO:
EXCECAO:
EVIDENCIA:
```

A regra deve ser suficientemente clara para que o Implementador consiga implementá-la sem precisar reconstruir a intenção da Skill.

---

## 14. Evidências

Toda decisão importante deve possuir evidência quando disponível.

Exemplos:

```text
REQUISITO
CODIGO_EXISTENTE
TESTE_EXISTENTE
CONTRATO
DECISAO_ANTERIOR
CONVENCAO_DO_PROJETO
DOCUMENTACAO
```

Não inventar evidências.

Quando não houver evidência:

```text
EVIDENCIA: NAO_IDENTIFICADA
```

---

## 15. Assunções

Uma Skill pode precisar trabalhar com uma assunção.

Toda assunção deve ser explicitamente marcada:

```text
ASSUNCAO-001
```

Formato:

```text
ID:
ASSUNCAO:
MOTIVO:
IMPACTO:
PRECISA_CONFIRMACAO: SIM|NAO
```

Assunções não devem ser apresentadas como requisitos.

---

## 16. Riscos

Riscos relevantes devem ser registrados.

Formato:

```text
RISK-001
```

Com:

```text
RISCO:
PROBABILIDADE:
IMPACTO:
MITIGACAO:
RESPONSAVEL:
```

---

## 17. Conflitos

Quando a Skill identificar conflito:

```text
CONFLICT
```

deve ser produzido.

O conflito deve conter:

```text
ID:
DECISAO_A:
DECISAO_B:
FONTE_A:
FONTE_B:
IMPACTO:
AUTORIDADE_NECESSARIA:
```

A Skill não deve resolver arbitrariamente conflitos fora de sua autoridade.

---

## 18. Bloqueios

Quando não for possível continuar com segurança:

```text
BLOCK
```

deve ser produzido.

Formato:

```text
ID:
MOTIVO:
INFORMACAO_NECESSARIA:
IMPACTO:
RESPONSAVEL_POR_RESOLVER:
PROXIMA_ACAO:
```

---

## 19. Resultado da Skill

Toda Skill deve terminar com um estado:

```text
CONCLUIDO
BLOQUEADO
CONFLITO
CONTEXTO_INSUFICIENTE
FALHOU
```

### CONCLUIDO

A responsabilidade foi analisada.

### BLOQUEADO

Existe impedimento que precisa ser resolvido.

### CONFLITO

Existem decisões incompatíveis que exigem resolução.

### CONTEXTO_INSUFICIENTE

Faltam informações necessárias.

### FALHOU

A execução da Skill não conseguiu produzir resultado confiável.

---

## 20. Handoff obrigatório

Toda execução concluída deve produzir Handoff.

O Handoff deve permitir que outro agente continue o trabalho sem precisar reconstruir a análise.

O Handoff deve conter:

```text
REQ_ID
REQUEST_ID
SKILL
TIPO
STATUS
OBJETIVO
RESULTADO
DECISOES
CONTRATOS
REGRAS
RISCOS
ASSUNCOES
CONFLITOS
BLOQUEIOS
EVIDENCIAS
ARQUIVOS_RELEVANTES
SKILL_MD_PATH
SKILL_MD_VERSAO
SKILL_MD_REVISADA
PADROES_APLICADOS
PROXIMO_AGENTE
PROXIMA_ACAO
```

---

## 21. Próximo agente

A Skill deve indicar o próximo agente somente quando houver informação suficiente para isso.

Exemplos:

```text
IMPLEMENTADOR
DDD
CQRS
API
INFRAESTRUTURA
TESTES
ORQUESTRADOR
```

Quando houver mais de uma possibilidade:

```text
ORQUESTRADOR
```

deve receber a decisão.

---

## 22. Qualidade da saída

A saída da Skill deve ser:

* objetiva;
* acionável;
* verificável;
* rastreável;
* específica;
* limitada à responsabilidade;
* livre de decisões ocultas.

Evitar:

* explicações excessivamente genéricas;
* recomendações sem impacto;
* padrões sem necessidade;
* abstrações sem evidência;
* decisões sem justificativa;
* código;
* implementação disfarçada.

---

## 23. Regra contra overengineering

A Skill não deve propor complexidade sem necessidade.

Antes de propor:

* abstrações;
* interfaces;
* padrões;
* novos módulos;
* novas camadas;
* infraestrutura adicional;
* mecanismos genéricos;

deve existir justificativa relacionada ao requisito ou ao problema identificado.

---

## 24. Compatibilidade

A Skill deve preservar o projeto existente sempre que possível.

Prioridade:

```text
REQUISITO
    >
DECISAO_APROVADA
    >
CONTRATO_APROVADO
    >
REGRA
    >
ARQUITETURA_EXISTENTE
    >
CONVENCAO_EXISTENTE
    >
NOVA_PROPOSTA
```

Não substituir uma solução existente apenas por preferência.

---

## 25. Idempotência

Quando uma Skill for executada novamente para a mesma Request:

* não deve duplicar decisões;
* não deve duplicar contratos;
* não deve criar IDs conflitantes;
* deve considerar decisões anteriores;
* deve identificar alterações desde a última execução.

Nova execução deve gerar nova tentativa quando necessário.

---

## 26. Falhas

Se a Skill falhar:

1. registrar a falha;
2. preservar o resultado parcial válido;
3. identificar o ponto da falha;
4. classificar a falha;
5. permitir retry quando apropriado;
6. evitar repetir indefinidamente a mesma execução.

---

## 27. Retry

Retry é permitido para falhas transitórias.

Não utilizar retry para:

* conflito de decisão;
* falta de requisito;
* falta de contexto estrutural;
* responsabilidade incorreta;
* bloqueio de negócio.

Nesses casos, produzir o estado apropriado.

---

## 28. Modelo utilizado

A Skill não deve depender de um modelo específico.

A execução deve receber um nível lógico:

```text
ECONOMICO
INTERMEDIARIO
AVANCADO
```

O ambiente é responsável por mapear esse nível para um modelo concreto.

A Skill deve manter o mesmo contrato independentemente do modelo utilizado.

---

## 29. Transparência

A Skill deve informar:

```text
MODELO_NIVEL
TENTATIVA
STATUS
SKILL_MD_REVISADA           ← true | false (PROTOCOL-DECISION-004)
SKILL_MD_PATH               ← .ai/pua/skills/<skill>/SKILL.md
SKILL_MD_VERSAO             ← versão lida (ex.: 2.0.0)
PADROES_APLICADOS           ← lista de IDs de padrões da SKILL.md (ex.: [DDD-D2, INFRA-I1])
```

Não deve produzir chain-of-thought.

Somente resultados, decisões, evidências e justificativas resumidas devem ser registrados.

---

## 30. Regra universal

Toda Skill deve obedecer:

```text
RECEBER
    ↓
ENTENDER
    ↓
ANALISAR
    ↓
DECIDIR DENTRO DA RESPONSABILIDADE
    ↓
REGISTRAR
    ↓
ENTREGAR HANDOFF
```

Nunca:

```text
RECEBER
    ↓
IMPLEMENTAR
    ↓
APROVAR
```

---

## 31. Critério de conclusão

Uma Skill está concluída somente quando:

* sua responsabilidade foi executada;
* não existem lacunas relevantes não registradas;
* decisões relevantes possuem IDs;
* contratos relevantes estão definidos;
* riscos relevantes estão registrados;
* conflitos estão registrados;
* bloqueios estão registrados;
* Handoff foi produzido;
* próximo agente/ação foi definido ou encaminhado ao Orquestrador.

---



