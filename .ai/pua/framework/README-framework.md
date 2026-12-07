---
id: README-framework
tipo: framework
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/framework
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# AI Development Framework

> Documento conceitual. Para a definição canônica, consulte `.ai/pua/protocol/protocolo.md`.
> Em divergência, prevalece `.ai/pua/protocol/protocolo.md`.

## 1. O QUE É ESTE FRAMEWORK

Este projeto utiliza um framework de desenvolvimento orientado por agentes especialistas.

O framework organiza o trabalho de desenvolvimento de software em responsabilidades especializadas.

Em vez de solicitar que um único agente:

- interprete o requisito;
- tome decisões de domínio;
- defina especialista-arquitetura-modular;
- defina API;
- defina persistência;
- escreva testes;
- implemente;
- valide;

um Orquestrador coordena agentes especializados.

O objetivo é reduzir erros, melhorar a qualidade das decisões, manter rastreabilidade e permitir que diferentes modelos de IA executem o trabalho sem depender de um modelo específico.

---

# 2. OBJETIVO

O framework existe para transformar:

```text
REQUISITO
```

em:

```text
CÓDIGO IMPLEMENTADO
+
TESTES
+
VALIDAÇÃO
+
DECISÕES RASTREÁVEIS
```

utilizando especialistas responsáveis por partes diferentes do problema.

---

# 3. PRINCÍPIO CENTRAL

O framework separa:

```text
ORQUESTRAÇÃO
ANÁLISE
DECISÃO
IMPLEMENTAÇÃO
VALIDAÇÃO
```

Cada responsabilidade possui um agente apropriado.

```text
Orquestrador
    ↓
Especialistas
    ↓
Handoffs
    ↓
Consolidação
    ↓
Implementador
    ↓
Validador
```

Nenhum agente deve assumir a responsabilidade de outro sem necessidade.

---

# 4. especialista-arquitetura-modular CONCEITUAL

```text
                    ┌─────────────────┐
                    │    REQUISITO    │
                    └────────┬────────┘
                             ↓
                    ┌─────────────────┐
                    │  ORQUESTRADOR   │
                    └────────┬────────┘
                             ↓
                 ┌───────────────────────┐
                 │ SELEÇÃO DE ESPECIALISTAS│
                 └───────────┬───────────┘
                             ↓
              ┌──────────────┼──────────────┐
              ↓              ↓              ↓
             especialista-ddd           especialista-cqrs            especialista-api
              ↓              ↓              ↓
        Infraestrutura    Testes       especialista-arquitetura-modular
              ↓              ↓              ↓
             └──────────────┬──────────────┘
                             ↓
                    ┌─────────────────┐
                    │   CONSOLIDAÇÃO  │
                    └────────┬────────┘
                             ↓
                    ┌─────────────────┐
                    │ PACOTE DE       │
                    │ IMPLEMENTAÇÃO   │
                    └────────┬────────┘
                             ↓
                    ┌─────────────────┐
                    │ IMPLEMENTADOR   │
                    └────────┬────────┘
                             ↓
                    ┌─────────────────┐
                    │ BUILD + TESTES  │
                    └────────┬────────┘
                             ↓
                    ┌─────────────────┐
                    │   VALIDADOR     │
                    └────────┬────────┘
                             ↓
                  ┌──────────┴──────────┐
                  ↓                     ↓
              APROVADO               REPROVADO
                  ↓                     ↓
                FINAL             CORREÇÃO SELETIVA
```

---

# 5. OS PAPÉIS

## 5.1 Orquestrador

É o coordenador do processo.

Responsabilidades:

* interpretar a demanda;
* classificar a demanda;
* selecionar Skills;
* determinar ordem;
* determinar paralelismo;
* controlar dependências;
* consolidar resultados;
* identificar lacunas;
* controlar ciclos;
* encaminhar o trabalho.

Não implementa código.

Não decide detalhes pertencentes às Skills.

---

# 5.2 Skills Especialistas

Cada Skill possui uma responsabilidade especializada.

As Skills:

* analisam;
* identificam problemas;
* produzem decisões;
* produzem contratos;
* produzem regras;
* produzem recomendações;
* produzem Handoffs.

Não implementam código.

---

# 5.3 Implementador

É o único agente responsável por modificar o código da aplicação.

Recebe:

```text
PACOTE DE IMPLEMENTAÇÃO
```

e transforma as decisões em código.

Responsabilidades:

* implementar;
* criar ou alterar testes;
* respeitar contratos;
* respeitar decisões;
* respeitar especialista-arquitetura-modular;
* executar build;
* executar testes;
* reportar problemas.

Não deve alterar decisões de especialistas silenciosamente.

Quando encontrar conflito ou insuficiência, deve reportar.

---

# 5.4 Validador

Responsável por verificar se a implementação atende ao que foi definido.

Valida:

* requisito;
* decisões;
* contratos;
* regras;
* testes;
* build;
* comportamento;
* integração;
* impactos.

O Validador:

```text
VALIDA
```

mas não:

```text
CORRIGE
```

Quando encontra problema, produz evidência e encaminha a correção.

---

# 6. ESPECIALISTAS

As Skills atuais são:

```text
especialista-ddd
especialista-cqrs
especialista-api
especialista-infraestrutura
especialista-testes
especialista-arquitetura-modular
especialista-clean-code
especialista-solid
especialista-design-patterns
```

A existência de uma Skill não significa que ela deve ser executada em toda demanda.

---

# 7. REGRA MAIS IMPORTANTE DAS SKILLS

## Selecionar somente o necessário

O framework não funciona como:

```text
REQUISITO
 ↓
EXECUTAR TODAS AS SKILLS
```

Funciona como:

```text
REQUISITO
 ↓
IDENTIFICAR RESPONSABILIDADES
 ↓
SELECIONAR SKILLS NECESSÁRIAS
```

Exemplo:

```text
"Adicionar uma regra de negócio"
```

pode resultar em:

```text
DDD
 ↓
TESTES
 ↓
IMPLEMENTADOR
 ↓
VALIDADOR
```

Não há motivo para chamar API, Infraestrutura ou se a demanda não as envolver.

---

# 8. COMO AS SKILLS SE COMPLEMENTAM

As Skills não competem.

Cada uma responde perguntas diferentes.

## especialista-ddd

```text
Qual é a regra de negócio e quais invariantes protegem o domínio?
```

## especialista-cqrs

```text
Como o caso de uso será organizado em Commands e Queries?
```

## especialista-api

```text
Como o sistema expõe isso via HTTP em ASP.NET Core .NET 10?
```

## especialista-infraestrutura

```text
Como o sistema persiste, integra e aplica boas práticas de banco de dados?
```

## especialista-testes

```text
Como comprovar que o comportamento funciona através de testes unitários e de integração?
```

## especialista-arquitetura-modular

```text
Onde isso pertence estruturalmente?
```

## especialista-clean-code

```text
O código segue boas práticas de Clean Code adaptadas à tecnologia do projeto?
```

## especialista-solid

```text
As classes e componentes seguem os princípios SOLID de responsabilidade única, extensibilidade, substituição, segregação e inversão de dependência?
```

---

# 9. REGRA DE NÃO INVASÃO

Uma Skill não deve tomar decisões pertencentes a outra.

Exemplo:

```text
especialista-api
```

não decide regra de negócio.

```text
especialista-ddd
```

não decide endpoint.

```text
especialista-cqrs
```

não decide banco de dados.

```text
Infraestrutura
```

não decide regra de negócio.

```text
Testes
```

não decide implementação.
não define especialista-arquitetura-modular geral.
não define domínio.

```text
especialista-clean-code
```

não define regras de negócio nem especialista-arquitetura-modular.

```text
especialista-infraestrutura
```

não decide regras de negócio nem contratos HTTP.

```text
especialista-arquitetura-modular
```

não define regra de negócio.
não decide regra de negócio nem contrato HTTP.

---

# 10. HANDOFFS

Handoff é o mecanismo de comunicação entre agentes.

Um agente não deve simplesmente dizer:

```text
"Terminei minha análise."
```

Ele deve produzir informação estruturada para o próximo agente.

Um Handoff deve conter, quando aplicável:

* ID;
* demanda;
* origem;
* destino;
* responsabilidade;
* status;
* decisões (cada uma com `PADRAO_ORIGEM` da SKILL.md);
* contratos;
* regras;
* restrições;
* dependências;
* arquivos afetados;
* evidências;
* riscos;
* dúvidas;
* bloqueios;
* conflitos;
* `SKILL_MD_PATH` / `SKILL_MD_VERSAO` / `SKILL_MD_REVISADA`;
* `PADROES_APLICADOS`;
* `MAPEAMENTO_PATH` (Handoff do Implementador);
* próxima ação.

> Um Handoff de Skill sem os metadados da SKILL.md e `PADROES_APLICADOS` é
> estruturalmente incompleto (PROTOCOL-DECISION-004/005).

---

# 11. RASTREABILIDADE

As decisões devem possuir identificadores.

Exemplo:

```text
DDD-001
CQRS-001
API-001
INFRA-001
TEST-001
ARQ-001


MOD-001
```

Esses IDs permitem responder:

```text
Por que essa decisão foi tomada?
Qual agente tomou?
Qual requisito originou?
Qual código implementou?
Qual teste valida?
Qual validação aprovou?
```

---

# 12. MEMÓRIA DA DEMANDA

Cada demanda deve possuir uma memória persistente.

Exemplo:

```text
.ai/docs/plans/REQ-001.md
```

Essa memória evita que o processo dependa exclusivamente da janela de contexto do modelo.

Ela deve registrar:

* requisito;
* contexto;
* decisões;
* contratos;
* regras;
* Handoffs;
* implementação;
* validação;
* problemas;
* estado atual.

---

# 13. ESTADOS

Uma demanda pode passar por estados. A lista canônica completa está definida em `.ai/pua/protocol/estados.md`.

Estados principais (fluxo normal):

```text
PENDENTE
↓
EM_ANALISE
↓
PLANEJADA
↓
AGUARDANDO_ESPECIALISTAS
↓
EM_ANALISE_ESPECIALIZADA
↓
AGUARDANDO_CONSOLIDACAO
↓
PRONTA_PARA_IMPLEMENTACAO
↓
EM_IMPLEMENTACAO
↓
AGUARDANDO_VALIDACAO
↓
EM_VALIDACAO
↓
APROVADA
↓
CONCLUIDA
```

Estados de exceção:

```text
BLOQUEADA
CONFLITO
AGUARDANDO_CORRECAO
FALHA
AGUARDANDO_RECUPERACAO
RECUPERANDO
LOOP_DETECTADO
ESCALADA
CANCELADA
```

A transição terminal oficial é:

```text
EM_VALIDACAO → APROVADA → CONCLUIDA
```

`APROVADA` é o gate de validação (produzido exclusivamente pelo Validador).
`CONCLUIDA` é o estado de encerramento (produzido pelo Orquestrador após
relatório, promoção de conhecimento, events finalizados e plano marcado).

Para definição completa de transições, regras e tokens, consulte `.ai/pua/protocol/estados.md`.

---

# 14. CICLOS DE CORREÇÃO

Quando o Validador encontrar um problema:

```text
VALIDADOR
    ↓
PROBLEMA
    ↓
IDENTIFICAR RESPONSABILIDADE
    ↓
SKILL RESPONSÁVEL
    ↓
IMPLEMENTADOR
    ↓
VALIDADOR
```

Não reiniciar todo o processo.

Exemplo:

```text
Bug de regra de negócio

→ DDD
→ TESTES
→ Implementador
→ Validador
```

Somente o necessário deve ser reexecutado.

---

# 15. CONFLITOS

Conflitos entre especialistas são possíveis.

Exemplo:

```text
DDD:
"Regra pertence à entidade."

"Entidade possui responsabilidades excessivas."
```

O Orquestrador não deve escolher arbitrariamente.

Deve:

1. registrar o conflito;
2. preservar as decisões originais;
3. identificar as responsabilidades;
4. encaminhar para Governança;
5. registrar a decisão final.

---

# 16. GOVERNANÇA

Governança existe para decisões que não podem ser resolvidas simplesmente pela autoridade de uma Skill.

Ela trata:

* conflitos;
* decisões arquiteturais relevantes;
* decisões que afetam múltiplas especialidades;
* mudanças de princípios;
* exceções ao framework.

A decisão governada deve ser registrada.

---

# 17. MODELOS DE IA

O framework é independente do modelo.

Não existe:

```text
Framework = Claude
```

ou:

```text
Framework = Qwen
```

O modelo é apenas o executor.

A especialista-arquitetura-modular deve funcionar com diferentes agentes e modelos.

---

# 18. POLÍTICA DE MODELOS

Utilizar o menor nível de modelo capaz de resolver a tarefa.

### ECONOMICO

Para:

* tarefas simples;
* análise localizada;
* decisões determinísticas;
* baixo risco.

### INTERMEDIARIO

Para:

* múltiplas dependências;
* análise estrutural;
* implementação moderada;
* validação complexa.

### AVANCADO

Para:

* alta complexidade;
* alto risco;
* conflitos;
* falhas persistentes;
* diagnóstico difícil.

A Skill não escolhe o modelo.

A política de modelos escolhe conforme a complexidade.

---

# 19. POR QUE O FRAMEWORK NÃO DEPENDE DE UM MODELO

O conhecimento do processo está fora do modelo.

Está armazenado em:

```text
.ai/
├── agents/
├── skills/
├── protocol/
├── templates/
├── artifacts/
├── plans/
└── framework/
```

O modelo recebe:

```text
REGRAS
+
CONTEXTO
+
RESPONSABILIDADE
+
HANDOFF
+
CONTRATOS
```

e executa sua responsabilidade.

Isso permite trocar o modelo sem reescrever o framework.

---

# 20. CONTROLE DE CONTEXTO

O framework não deve depender de enviar todo o projeto ao modelo.

Cada agente recebe somente:

```text
contexto necessário
+
artefatos necessários
+
decisões relevantes
+
restrições
```

O objetivo é:

```text
MENOR CONTEXTO SUFICIENTE
```

e não:

```text
MAIOR CONTEXTO POSSÍVEL
```

---

# 21. DESCOBERTA DO PROJETO

Antes de tomar decisões relevantes, o agente deve entender o projeto existente.

Deve procurar:

* especialista-arquitetura-modular atual;
* módulos;
* padrões existentes;
* convenções;
* regras;
* tecnologias;
* testes;
* componentes reutilizáveis;
* decisões anteriores.

Não assumir que uma solução deve ser criada do zero.

---

# 22. REGRA DE NÃO INVENTAR

Quando o requisito não define uma regra:

```text
NÃO INVENTAR
```

O agente deve:

1. procurar evidências no projeto;
2. procurar decisões anteriores;
3. procurar documentação;
4. procurar contratos existentes;
5. identificar a lacuna;
6. registrar dúvida ou bloqueio quando necessário.

Exemplo:

```text
"Estoque baixo"
```

Se o requisito não informar o limite:

```text
não assumir 10
não assumir 5
não assumir 20
```

Registrar:

```text
DÚVIDA:
Qual é o limite que caracteriza estoque baixo?
```

---

# 23. PRINCÍPIO DE EVIDÊNCIA

Decisões devem ser baseadas em:

```text
REQUISITO
+
CÓDIGO EXISTENTE
+
CONTRATOS
+
DECISÕES ANTERIORES
+
REGRAS DO PROJETO
```

Quanto menor a evidência, maior deve ser a cautela da decisão.

---

# 24. DESIGN E COMPLEXIDADE

O framework combate complexidade desnecessária.

Não criar:

* abstrações especulativas;
* interfaces sem necessidade;
* Patterns sem problema;
* camadas sem responsabilidade;
* módulos sem fronteira real;
* componentes apenas por estética arquitetural.

A solução deve ser proporcional ao problema.

---

# 25. IMPLEMENTAÇÃO

O Implementador recebe um pacote consolidado.

Ele não deveria precisar descobrir novamente:

```text
"Qual é o requisito?"
"Qual é a regra?"
"Qual é o contrato?"
"Onde isso pertence?"
"Quais testes devo criar?"
```

Essas informações devem estar no pacote.

O Implementador transforma decisões em código.

Antes de declarar a implementação concluída, executa um **smoke test de
runtime** (PROTOCOL-DECISION-001): startup, OpenAPI, leitura+escrita por grupo
e migrations aplicadas. As evidências são obrigatórias no Handoff.

Além disso, relê a `SKILL.md` de cada Skill acionada e produz o **mapeamento
padrão → implementação** (`.ai/docs/handoffs/REQ-XXX/HANDOFF-NNN-IMP-map.md`),
referenciado no Handoff por `MAPEAMENTO_PATH` (PROTOCOL-DECISION-008).

Ele segue o **Plano de Execução Detalhado**
(`.ai/docs/handoffs/REQ-XXX/PLANO-EXECUCAO.md`), artefato **procedural** produzido
pelo Orquestrador que referencia os Handoffs por ID — sem reproduzir decisões
nem ler `SKILL.md` (custo de contexto zero) — PROTOCOL-DECISION-011.

---

# 26. VALIDAÇÃO

Validação não significa apenas:

```text
BUILD PASSOU
```

Deve verificar:

```text
REQUISITO
+
REGRAS
+
CONTRATOS
+
COMPORTAMENTO
+
TESTES
+
especialista-arquitetura-modular
```

Uma implementação pode compilar e ainda estar incorreta.

A validação é independente e só produz `APROVADA` com **relatório persistido**
(`MODELO_NIVEL`, `TENTATIVA`, `STATUS`) e sem critérios operacionais
`NÃO_VALIDÁVEL` (PROTOCOL-DECISION-003). Quando houver API, inclui o
**contract sync** entre o OpenAPI gerado e o artefato de contratos
(PROTOCOL-DECISION-002). Inclui ainda a **conformidade com a SKILL.md** de cada
Skill acionada, confrontando `PADROES_APLICADOS` e `MAPEAMENTO_PATH` com o código
(PROTOCOL-DECISION-009).

---

# 27. O FRAMEWORK COMO SISTEMA

O framework pode ser entendido como:

```text
ENTRADA
   ↓
INTERPRETAÇÃO
   ↓
ESPECIALIZAÇÃO
   ↓
DECISÃO
   ↓
CONSOLIDAÇÃO
   ↓
IMPLEMENTAÇÃO
   ↓
VALIDAÇÃO
   ↓
APRENDIZADO
```

O último estágio é importante.

O framework deve aprender com:

* falhas;
* conflitos;
* decisões repetidas;
* novos padrões;
* problemas de orquestração;
* erros de seleção;
* problemas de contexto;
* problemas de implementação.

---

# 28. O FRAMEWORK DEVE EVOLUIR COM EVIDÊNCIAS

Não alterar o framework apenas porque:

```text
"seria mais bonito"
```

ou:

```text
"outro framework faz assim"
```

Mudanças devem responder a problemas observados.

Exemplo:

```text
Problema observado:
Orquestrador seleciona API desnecessariamente.

↓
Investigar causa.

↓
Alterar regra de seleção.

↓
Testar novamente.

↓
Registrar melhoria.
```

---

# 29. REGRA DE EVOLUÇÃO

Antes de modificar o framework:

1. identificar o problema;
2. produzir evidência;
3. identificar a causa;
4. verificar se já existe mecanismo para resolver;
5. avaliar impacto;
6. propor mudança;
7. validar a mudança;
8. registrar decisão;
9. atualizar documentação;
10. testar novamente.

---

# 30. NÃO ALTERAR O FRAMEWORK PARA CORRIGIR UM CASO ISOLADO

Antes de modificar uma regra global, perguntar:

```text
O problema é realmente do framework?
```

Pode ser:

```text
erro do requisito
erro do agente
erro da Skill
erro do contexto
erro do Handoff
erro da implementação
erro da validação
```

Não alterar uma regra global para resolver um problema localizado.

---

# 31. EVOLUÇÃO DE SKILLS

Uma Skill pode evoluir quando houver:

* responsabilidade mal definida;
* decisões recorrentes não cobertas;
* conflitos frequentes;
* seleção incorreta;
* saída inconsistente;
* lacunas de análise.

Antes de criar uma nova Skill, verificar:

```text
Essa responsabilidade pertence realmente a uma nova especialidade?
```

Se puder ser absorvida por uma Skill existente, preferir atualizar a existente.

---

# 32. QUANDO CRIAR UMA NOVA SKILL

Criar uma nova Skill somente quando:

* existe uma responsabilidade claramente distinta;
* a responsabilidade aparece repetidamente;
* existe conhecimento especializado suficiente;
* separar a responsabilidade reduz erros;
* a Skill possui fronteira clara;
* existe benefício operacional.

Não criar Skill apenas porque existe uma nova tecnologia.

---

# 33. EVOLUÇÃO DO ORQUESTRADOR

O Orquestrador deve evoluir quando houver evidência de:

* seleção incorreta;
* excesso de Skills;
* Skills ausentes;
* ordem incorreta;
* paralelismo inadequado;
* ciclos desnecessários;
* perda de contexto;
* Handoffs insuficientes;
* consolidação incorreta.

Toda alteração deve preservar:

```text
mínimo necessário
+
rastreabilidade
+
separação de responsabilidades
+
independência de modelo
```

---

# 34. EVOLUÇÃO DOS PROTOCOLOS

Protocolos podem evoluir quando:

* informações importantes não conseguem ser transmitidas;
* agentes interpretam o protocolo de formas diferentes;
* estados não representam situações reais;
* Handoffs são insuficientes;
* decisões não conseguem ser rastreadas.

Mudanças devem manter compatibilidade sempre que possível.

---

# 35. EVOLUÇÃO DO FRAMEWORK

A evolução deve ser incremental.

Preferir:

```text
pequena alteração
→ teste
→ observação
→ nova alteração
```

em vez de:

```text
reescrever todo o framework
```

---

# 36. TESTE DO FRAMEWORK

O próprio framework deve ser testado.

As demandas de teste devem verificar:

### Seleção

A Skill correta foi selecionada?

### Exclusão

Skills desnecessárias foram evitadas?

### Ordem

As dependências foram respeitadas?

### Handoff

As informações foram transmitidas?

### Implementação

O Implementador recebeu informação suficiente?

### Validação

O Validador conseguiu identificar problemas?

### Recuperação

Falhas foram corrigidas seletivamente?

### Rastreabilidade

É possível descobrir por que uma decisão foi tomada?

---

# 37. PRINCÍPIO DE PORTABILIDADE

O framework deve permanecer independente de:

* fornecedor de IA;
* modelo específico;
* IDE;
* terminal;
* sistema operacional;
* ferramenta de coding agent.

As instruções devem ser baseadas em:

```text
arquivos
+
Markdown
+
protocolos
+
contratos
+
artefatos
```

---

# 38. REGRA PARA AGENTES DE IA

Todo agente que trabalhar neste framework deve primeiro entender:

1. o requisito;
2. seu papel;
3. sua Skill e a `SKILL.md` canônica correspondente (leitura integral
   obrigatória — PROTOCOL-DECISION-004);
4. os protocolos;
5. os artefatos relevantes;
6. os Handoffs recebidos;
7. suas permissões;
8. suas restrições.

O agente não deve assumir responsabilidades que não lhe foram atribuídas.

---

# 39. REGRA PARA AGENTE EVOLUTIVO

Um agente autorizado a evoluir o framework deve:

1. ler este documento;
2. ler os protocolos relacionados;
3. identificar o problema observado;
4. buscar evidências;
5. verificar se o mecanismo já existe;
6. avaliar impacto;
7. propor a menor mudança possível;
8. registrar decisão;
9. atualizar os arquivos necessários;
10. executar testes;
11. verificar regressões;
12. atualizar este documento se o comportamento do framework tiver mudado.

Nunca modificar o framework apenas para satisfazer uma preferência pessoal.

---

# 40. REGRA DE OURO

O framework deve permanecer:

```text
SIMPLES
MODULAR
RASTREÁVEL
PORTÁTIL
OBSERVÁVEL
EVOLUTIVO
```

E principalmente:

> O framework existe para melhorar o desenvolvimento, não para criar burocracia.

Se uma regra do framework começa a dificultar mais do que ajudar, ela deve ser analisada e, se necessário, simplificada.

---

# 41. RESUMO

O framework pode ser resumido em:

```text
REQUISITO
   ↓
ORQUESTRADOR
   ↓
SKILLS NECESSÁRIAS
   ↓
ANÁLISES + DECISÕES
   ↓
HANDOFFS
   ↓
CONSOLIDAÇÃO
   ↓
PACOTE DE IMPLEMENTAÇÃO
   ↓
IMPLEMENTADOR
   ↓
CÓDIGO + TESTES
   ↓
VALIDADOR
   ↓
APROVADA
    ↓
CONCLUIDA
```

Quando houver problema:

```text
PROBLEMA
   ↓
IDENTIFICAR RESPONSABILIDADE
   ↓
CORRIGIR LOCALMENTE
   ↓
VALIDAR NOVAMENTE
```

Quando houver problema recorrente no próprio framework:

```text
EVIDÊNCIA
   ↓
ANÁLISE
   ↓
DECISÃO
   ↓
MUDANÇA MÍNIMA
   ↓
TESTE
   ↓
DOCUMENTAÇÃO
```

Esse é o ciclo de evolução do framework.





