---
id: saida
tipo: protocolo
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/protocolo
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Protocolo de Saída dos Agentes

## 1. Objetivo

Define como um agente deve apresentar o resultado de sua execução.

A saída deve ser estruturada, objetiva e consumível por outro agente.

---

# 2. Tipos de saída

Um agente pode produzir os seguintes tipos:

- DECISÃO
- CONTRATO
- PLANO
- RESTRIÇÃO
- DEPENDÊNCIA
- DÚVIDA
- CONFLITO
- BLOQUEIO
- REJEIÇÃO
- RESULTADO

---

# 3. DECISÃO

Representa uma decisão técnica dentro da responsabilidade do agente.

Toda decisão deve possuir:

- ID;
- tipo;
- título;
- decisão;
- justificativa;
- impacto;
- origem;
- dependências, quando existentes.

Exemplo:

ID: DDD-001

Tipo: Entidade

Título: Produto

Decisão:

Produto será representado como uma entidade de domínio.

Justificativa:

Possui identidade própria e ciclo de vida.

Impacto:

Será utilizado pelo caso de uso de cadastro de produto.

---

# 4. CONTRATO

Representa um acordo estrutural entre partes do sistema.

Pode representar:

- API;
- Command;
- Query;
- interface;
- evento;
- entrada;
- saída;
- integração.

Todo contrato deve possuir:

- ID;
- origem;
- destino;
- definição;
- regras;
- dependências.

---

# 5. PLANO

Representa uma sequência de atividades necessária para alcançar determinado
resultado.

Cada atividade deve possuir:

- ID;
- descrição;
- responsável;
- dependências;
- critério de conclusão.

---

# 6. RESTRIÇÃO

Representa algo que obrigatoriamente deve ser respeitado.

Exemplos:

- não permitir preço negativo;
- manter compatibilidade com arquitetura existente;
- não criar nova dependência externa.

---

# 7. DEPENDÊNCIA

Representa algo necessário para uma decisão ou implementação.

Pode ser:

- decisão;
- contrato;
- módulo;
- componente;
- infraestrutura;
- informação.

---

# 8. DÚVIDA

Representa uma informação que não está disponível ou não pode ser determinada
com segurança.

Uma dúvida deve informar:

- ID;
- pergunta;
- contexto;
- impacto;
- informação necessária.

---

# 9. CONFLITO

Representa duas ou mais informações incompatíveis.

Deve informar:

- ID;
- decisões envolvidas;
- descrição;
- impacto;
- responsável pela resolução.

---

# 10. BLOQUEIO

Representa uma situação que impede a conclusão correta da etapa.

O bloqueio deve informar:

- ID;
- motivo;
- impacto;
- dependência necessária;
- ação necessária.

---

# 11. REJEIÇÃO

Utilizada quando o agente não pode executar a tarefa por violação de
responsabilidade, falta de autoridade ou incompatibilidade com o protocolo.

Exemplo:

"Esta tarefa exige alteração de código e pertence ao Implementador."

---

# 12. RESULTADO

Todo agente deve produzir um resultado final.

O resultado deve informar:

- status;
- responsabilidade executada;
- decisões produzidas;
- contratos produzidos;
- restrições;
- dependências;
- dúvidas;
- conflitos;
- bloqueios;
- pendências;
- próximo agente.

---

# 13. Proibição

A saída não deve depender do raciocínio interno do agente.

Outro agente deve conseguir continuar o trabalho utilizando somente os artefatos
produzidos.

---

# 14. Regra de objetividade

Não registrar explicações longas quando uma decisão estruturada for suficiente.

O objetivo da saída é permitir continuidade do processo.

---

# 15. Regra de rastreabilidade

Toda decisão importante deve possuir ID único dentro da demanda.

Exemplos:

DDD-001
DDD-002
CQRS-001
API-001
INFRA-001
TEST-001

---

# 16. Proibição do símbolo de seção

Artefatos gerados (planos, handoffs, eventos, decisões, contratos e relatórios) não devem usar o símbolo de seção (U+00A7).

Referencie seções sempre por extenso: `seção N` (ex.: `seção 6`, `protocolo.md seção 2.4.1`).
