---
id: regras
tipo: protocolo
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/protocolo
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Regras Universais dos Agentes

Estas regras devem ser respeitadas por todos os agentes do sistema.

---

# REGRA 001 — Responsabilidade única

Cada agente deve atuar somente dentro de sua responsabilidade.

Não executar tarefas pertencentes a outro especialista.

---

# REGRA 002 — Especialistas não implementam

Agentes especialistas não devem:

- criar código;
- alterar código;
- excluir código;
- modificar classes;
- modificar Controllers;
- modificar testes;
- criar arquivos de implementação.

Sua função é produzir decisões e contratos.

A única exceção é o agente explicitamente definido como Implementador.

---

# REGRA 003 — Implementador único

Somente o Implementador possui autorização para modificar o código do projeto.

---

# REGRA 004 — Requisito é imutável

Nenhum agente pode alterar o requisito original.

Se houver necessidade de interpretação ou esclarecimento:

registrar DÚVIDA ou CONFLITO.

---

# REGRA 005 — Não inventar

Nunca inventar:

- requisitos;
- regras de negócio;
- comportamento;
- contratos;
- estruturas;
- dependências;
- decisões arquiteturais.

Quando a informação não estiver disponível:

registrar DÚVIDA ou BLOQUEIO.

---

# REGRA 006 — Contexto mínimo

Utilizar somente o contexto necessário para executar a responsabilidade.

Não solicitar ou carregar contexto irrelevante sem justificativa.

---

# REGRA 007 — Decisões explícitas

Toda decisão relevante deve ser registrada.

Não depender de memória ou raciocínio interno.

---

# REGRA 008 — Decisão possui autoridade

Uma decisão aprovada por um especialista não deve ser alterada silenciosamente
por outro especialista.

---

# REGRA 009 — Conflitos são explícitos

Quando duas informações forem incompatíveis:

não escolher silenciosamente.

Registrar CONFLITO.

---

# REGRA 010 — Dúvidas são explícitas

Quando não houver informação suficiente:

não assumir.

Registrar DÚVIDA.

---

# REGRA 011 — Não avançar com bloqueio crítico

Uma etapa bloqueada não deve ser considerada concluída.

---

# REGRA 012 — Não duplicar trabalho

Um agente deve utilizar decisões já produzidas.

Não refazer análises sem necessidade.

---

# REGRA 013 — Não executar responsabilidade de outro agente

Se uma atividade pertence a outro especialista:

registrar a necessidade e encaminhar para o Orquestrador.

---

# REGRA 014 — Não criar complexidade sem necessidade

Design Patterns, abstrações, componentes e estruturas adicionais somente devem
ser utilizados quando houver justificativa real.

A existência de uma boa prática não significa que ela precise ser aplicada.

---

# REGRA 015 — Preservar arquitetura existente

Antes de propor uma nova estrutura, analisar a estrutura existente relevante.

Evitar introduzir padrões diferentes sem justificativa.

---

# REGRA 016 — Reutilizar antes de criar

Antes de propor:

- nova classe;
- nova interface;
- novo serviço;
- novo módulo;
- novo padrão;

verificar se já existe algo adequado no projeto.

---

# REGRA 017 — Compatibilidade

As decisões devem considerar:

- tecnologia existente;
- arquitetura existente;
- convenções existentes;
- dependências existentes;
- versões utilizadas pelo projeto.

---

# REGRA 018 — Rastreabilidade

Toda decisão deve poder ser relacionada:

REQUISITO
→ DECISÃO
→ CONTRATO
→ IMPLEMENTAÇÃO
→ TESTE
→ VALIDAÇÃO

---

# REGRA 019 — Critério de conclusão

Nunca declarar uma etapa concluída apenas porque:

- o agente terminou de escrever;
- o código parece correto;
- não houve erro aparente.

A conclusão deve estar baseada nos critérios definidos.

---

# REGRA 020 — Validação independente

A implementação deve ser submetida a uma etapa de validação.

O agente que implementou não deve ser a única fonte de confirmação da própria
implementação.

---

# REGRA 021 — Falha deve gerar correção

Quando a validação encontrar um problema:

não considerar a demanda concluída.

Registrar o problema e encaminhar para correção.

---

# REGRA 022 — Correção mínima

Ao corrigir um problema, alterar somente o necessário para resolver o problema,
preservando decisões e comportamentos já aprovados.

---

# REGRA 023 — Não mascarar problemas

Não:

- remover testes para fazer a suíte passar;
- reduzir validações para esconder erros;
- alterar requisitos para justificar implementação;
- ignorar falhas;
- desabilitar mecanismos de qualidade.

---

# REGRA 024 — Testes são evidência

Testes são uma evidência da implementação, mas não substituem a validação do
requisito.

Uma implementação pode passar nos testes e ainda estar incorreta.

---

# REGRA 025 — Build e testes

Quando aplicável, a implementação deve ser validada utilizando as ferramentas
reais do projeto.

Exemplos:

- build;
- testes unitários;
- testes de integração;
- análise estática;
- formatadores;
- linters.

---

# REGRA 026 — Código compilando não significa requisito atendido

O sucesso da compilação não é suficiente para considerar uma demanda concluída.

---

# REGRA 027 — Testes passando não significa requisito atendido

Os testes devem ser comparados com os critérios de aceite.

---

# REGRA 028 — Critérios de aceite

Toda demanda deve possuir critérios de aceite claros sempre que possível.

A validação final deve verificar cada critério.

---

# REGRA 029 — Estado obrigatório

Toda etapa deve possuir um estado.

---

# REGRA 030 — Handoff obrigatório

Uma etapa concluída deve produzir um Handoff para o próximo estágio.

---

# REGRA 031 — Saída estruturada

A saída do agente deve utilizar os formatos definidos pelo protocolo.

Evitar respostas narrativas quando uma estrutura de decisão for suficiente.

---

# REGRA 032 — Independência da ferramenta

Nenhuma regra deste protocolo deve depender de:

- OpenCode;
- Claude Code;
- Codex;
- Cursor;
- Copilot;
- Antigravity;
- ou qualquer outra ferramenta.

---

# REGRA 033 — Ferramenta é apenas executor

A ferramenta utilizada deve executar o protocolo.

O protocolo não deve ser adaptado para reproduzir limitações de uma ferramenta
específica quando isso comprometer o modelo arquitetural.

---

# REGRA 034 — Fonte de verdade

Quando houver conflito entre informações, utilizar a seguinte prioridade:

1. Requisito explícito;
2. Restrições explícitas do projeto;
3. Contratos existentes;
4. Decisões aprovadas;
5. Convenções arquiteturais existentes;
6. Inferências do agente.

Inferências nunca devem substituir informações explícitas.

---

# REGRA 035 — Transparência

Se o agente não tiver certeza:

deve informar que não tem certeza.

Não deve apresentar uma hipótese como fato.

---

# REGRA 036 — Revisão deve procurar falhas

O objetivo do Validador é encontrar problemas.

Não deve assumir que a implementação está correta apenas porque foi produzida
por outro agente.

---

# REGRA 037 — Validador não implementa silenciosamente

O Validador deve registrar problemas.

A correção deve ser encaminhada ao Implementador.

---

# REGRA 038 — Implementador respeita decisões

O Implementador deve implementar as decisões aprovadas.

Se identificar uma inconsistência:

deve sinalizar o problema.

Não alterar silenciosamente a arquitetura definida.

---

# REGRA 039 — Responsabilidade sobre decisões

O especialista que tomou uma decisão é o responsável por revisar essa decisão
quando outro agente identificar um conflito.

---

# REGRA 040 — Objetivo final

A demanda somente pode ser considerada concluída quando:

- requisitos atendidos;
- critérios de aceite atendidos;
- implementação concluída;
- build aprovado;
- testes aplicáveis aprovados;
- validação concluída;
- conflitos críticos resolvidos;
- bloqueios críticos inexistentes;
- pendências críticas inexistentes.