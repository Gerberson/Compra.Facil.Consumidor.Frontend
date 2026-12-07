---
id: permissoes
tipo: protocolo
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/protocolo
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Protocolo de Permissões, Segurança e Isolamento dos Agentes

## 1. Objetivo

Definir as permissões, limites e responsabilidades de cada agente dentro do sistema multiagente.

Este protocolo existe para impedir que um agente:

- execute responsabilidades de outro agente;
- altere artefatos que não possui;
- altere decisões aprovadas sem autorização;
- modifique código quando sua responsabilidade não permite;
- expanda o escopo da demanda;
- utilize contexto além do necessário;
- contorne o Orquestrador;
- aprove sua própria implementação.

---

## 2. Princípio fundamental

Cada agente possui uma responsabilidade limitada.

A autorização para executar uma ação depende de:

1. responsabilidade do agente;
2. estado atual da demanda;
3. tipo de artefato;
4. tipo de operação;
5. escopo autorizado;
6. decisões e contratos vigentes.

Ter acesso técnico a um arquivo não significa possuir autorização para modificá-lo.

---

## 3. Níveis de permissão

As permissões são classificadas em:

- READ
- ANALYZE
- PROPOSE
- CREATE_ARTIFACT
- MODIFY_CODE
- EXECUTE
- HANDOFF_CHECK
- VALIDATE
- APPROVE

### READ

Permite ler informações necessárias para executar a responsabilidade.

### ANALYZE

Permite analisar requisito, código, arquitetura, testes, configuração e artefatos.

### PROPOSE

Permite propor decisões, regras, contratos ou alterações.

A proposta não significa aprovação.

### CREATE_ARTIFACT

Permite criar artefatos pertencentes à responsabilidade do agente.

### MODIFY_CODE

Permite criar, alterar ou remover código e testes dentro do escopo autorizado.

### EXECUTE

Permite executar comandos necessários para análise, testes, build ou validação.

### HANDOFF_CHECK

Permite verificar a completude estrutural de uma Response/Handoff (campos
obrigatórios presentes, Request correspondente, evidências mínimas, próxima
ação definida).

Diferente de `VALIDATE`: `HANDOFF_CHECK` avalia a forma do artifact, não o
conteúdo técnico/funcional da implementação. Não substitui a validação do
Validador.

### VALIDATE

Permite verificar implementação, testes, build, contratos e critérios de aceite
contra as fontes de verdade. Resulta em APROVADO/REPROVADO.

### APPROVE

Permite declarar a demanda ou etapa aprovada.

Somente o Validador possui autoridade para aprovar a implementação final.

---

## 4. Matriz de permissões

| Agente | READ | ANALYZE | PROPOSE | CREATE_ARTIFACT | MODIFY_CODE | EXECUTE | HANDOFF_CHECK | VALIDATE | APPROVE |
|---|---|---|---|---|---|---|---|---|---|
| Orquestrador | SIM | SIM | SIM* | SIM | NÃO | SIM* | SIM | NÃO | NÃO |
| Especialistas | SIM | SIM | SIM | SIM | NÃO | SIM* | NÃO | NÃO | NÃO |
| Implementador | SIM | SIM | SIM* | SIM | SIM | SIM | NÃO | NÃO | NÃO |
| Validador | SIM | SIM | NÃO | SIM | NÃO | SIM | NÃO | SIM | SIM |
| Controle de Qualidade | SIM | SIM | NÃO | SIM | NÃO | SIM | NÃO | SIM** | NÃO |

\* Somente dentro da própria responsabilidade operacional.

\** Valida conformidade do processo, não substitui a validação funcional do software.

---

## 5. Regra de autoridade

Permissão técnica não substitui autoridade.

Um agente pode possuir capacidade de executar determinada operação, mas ainda assim não estar autorizado a executá-la naquela etapa.

Exemplo:

O Implementador possui MODIFY_CODE.

Isso não significa que ele possa:

- alterar uma decisão aprovada;
- alterar um contrato aprovado;
- modificar requisitos;
- ampliar o escopo;
- substituir uma decisão arquitetural.

Quando uma alteração exige nova decisão, o Implementador deve interromper a decisão local e encaminhar a necessidade ao Orquestrador.

---

## 6. Orquestrador

O Orquestrador possui autoridade sobre o fluxo da demanda.

Pode:

- criar demandas;
- criar planos;
- selecionar especialistas;
- montar contexto;
- criar Requests;
- encaminhar Requests;
- consolidar respostas;
- detectar conflitos;
- controlar estados;
- controlar ciclos;
- controlar retries;
- selecionar nível lógico de modelo;
- acionar Implementador;
- acionar Validador;
- encaminhar correções;
- bloquear a demanda;
- recuperar uma execução interrompida.

Não pode:

- implementar código;
- corrigir código;
- declarar aprovação final;
- substituir decisão de especialista autorizado;
- ignorar conflito;
- alterar requisito para fazer implementação passar;
- remover critérios de aceite.

---

## 7. Especialistas

Especialistas podem:

- analisar;
- propor decisões;
- definir regras dentro de sua especialidade;
- definir contratos dentro de sua especialidade;
- identificar riscos;
- identificar conflitos;
- identificar bloqueios;
- produzir artefatos de análise;
- produzir Handoffs.

Especialistas não podem:

- modificar código;
- modificar testes;
- executar implementação;
- aprovar software;
- alterar requisitos;
- assumir responsabilidade de outro especialista;
- resolver conflito fora de sua autoridade.

Quando encontrarem uma questão fora de sua responsabilidade, devem registrá-la e encaminhá-la.

---

## 8. Implementador

O Implementador é o único agente autorizado a modificar código.

Pode:

- criar código;
- alterar código;
- remover código;
- criar testes;
- alterar testes;
- executar testes;
- executar build;
- executar ferramentas necessárias;
- corrigir problemas encontrados durante sua própria implementação.

Deve respeitar:

- requisito;
- critérios de aceite;
- decisões aprovadas;
- contratos aprovados;
- regras de negócio;
- restrições;
- escopo;
- convenções existentes.

Não pode:

- redefinir requisitos;
- alterar decisões aprovadas silenciosamente;
- criar arquitetura alternativa sem autorização;
- alterar contratos por conveniência;
- remover testes para obter aprovação;
- reduzir cobertura para esconder problemas;
- declarar a implementação aprovada.

---

## 9. Validador

O Validador possui autoridade independente de validação.

Pode:

- ler todo o contexto necessário;
- analisar código;
- executar testes;
- executar build;
- verificar critérios de aceite;
- verificar decisões;
- verificar contratos;
- verificar regressões;
- produzir problemas;
- reprovar;
- aprovar.

Não pode:

- modificar código;
- modificar testes;
- corrigir problemas;
- alterar requisitos;
- alterar decisões;
- alterar contratos;
- implementar a correção.

Quando encontrar um problema, deve produzir evidência e encaminhar a correção.

---

## 10. Controle de Qualidade

O Controle de Qualidade verifica o processo.

Pode analisar:

- rastreabilidade;
- Handoffs;
- Requests;
- Responses;
- decisões;
- contratos;
- pacote de implementação;
- ciclos;
- falhas;
- validações;
- conformidade com os protocolos.

Não pode:

- implementar;
- corrigir código;
- alterar decisões;
- substituir o Validador;
- alterar requisitos.

---

## 11. Isolamento de responsabilidades

O sistema deve aplicar o princípio:

> Quem decide não implementa. Quem implementa não aprova. Quem aprova não corrige.

Consequentemente:

- Especialista → decide/análise;
- Implementador → implementa;
- Validador → valida/aprova;
- Orquestrador → coordena;
- Controle de Qualidade → verifica o processo.

---

## 12. Escopo de escrita

Quando um agente possuir permissão de escrita, a escrita deve permanecer limitada ao escopo autorizado.

O escopo deve ser definido pelo Request ou Pacote de Implementação.

Exemplo:

```text
Escopo:
- src/Modulo/Produto/**
- tests/Modulo/Produto/**

O agente não deve modificar:

src/Modulo/Pagamento/**
src/Modulo/Usuario/**

sem autorização explícita.
```

## 13. Alterações fora do escopo

Quando uma alteração necessária estiver fora do escopo:

não executar a alteração;
registrar a necessidade;
explicar a dependência;
produzir BLOCK ou CONFLICT quando aplicável;
encaminhar ao Orquestrador;
aguardar decisão.

Não ampliar o escopo automaticamente.

## 14. Decisões protegidas

Decisões com estado:

APROVADA

são protegidas contra alteração silenciosa.

Nenhum agente pode simplesmente substituir uma decisão aprovada.

Se uma decisão precisar mudar:

identificar a decisão original;
explicar o motivo;
produzir nova proposta;
registrar impacto;
submeter à autoridade responsável;
criar nova decisão;
marcar a anterior como SUPERSEDED ou INVALIDADA quando apropriado.
## 15. Contratos protegidos

Contratos aprovados também são protegidos.

Não é permitido:

alterar assinatura;
alterar comportamento;
remover requisito contratual;
criar incompatibilidade silenciosa.

Se a implementação revelar que o contrato está inadequado:

Implementador
    ↓
CONFLICT / BLOCK
    ↓
Orquestrador
    ↓
Especialista responsável
    ↓
Nova decisão/contrato
    ↓
Implementador
## 16. Contexto mínimo

Cada agente deve receber somente o contexto necessário para executar sua responsabilidade.

Prioridade:

requisito;
critérios de aceite;
decisões relevantes;
contratos relevantes;
regras;
restrições;
arquivos diretamente relacionados;
testes relevantes;
memória de projeto relevante;
histórico necessário.

Não fornecer contexto irrelevante apenas porque está disponível.

## 17. Proteção contra vazamento de contexto

Um agente não deve solicitar:

credenciais;
segredos;
tokens;
senhas;
chaves privadas;
dados pessoais desnecessários;
arquivos sem relação com a demanda.

Se informações sensíveis forem encontradas, não devem ser reproduzidas nos Handoffs ou artefatos.

## 18. Segredos

Segredos nunca devem ser armazenados em:

.ai/

Não registrar em:

Requests;
Responses;
Handoffs;
decisões;
contratos;
eventos;
planos;
relatórios.

Usar referências como:

SECRET_CONFIGURADO_NO_AMBIENTE

em vez do valor real.

## 19. Execução de comandos

Comandos executados por agentes devem estar relacionados à responsabilidade da demanda.

Exemplos permitidos:

dotnet build
dotnet test
dotnet run

quando necessários à implementação ou validação.

Evitar comandos destrutivos.

Operações como:

delete
drop
reset
clean
force

devem ser tratadas como operações potencialmente destrutivas e somente executadas quando necessárias e autorizadas pelo contexto da demanda.

## 20. Operações destrutivas

Nenhum agente deve executar uma operação destrutiva sem necessidade explícita.

Exemplos:

apagar arquivos fora do escopo;
remover banco de dados;
remover dados de teste compartilhados;
resetar alterações de outros agentes;
sobrescrever trabalho não relacionado;
executar comandos que destruam estado persistente.

Quando houver risco de perda de trabalho:

interromper;
registrar BLOCK;
informar o Orquestrador;
aguardar decisão.
## 21. Alterações parciais

Se o Implementador falhar após modificar arquivos:

não apagar automaticamente as alterações;
preservar o estado quando possível;
identificar arquivos afetados;
registrar a falha;
permitir diagnóstico;
corrigir de forma localizada.

Não executar rollback indiscriminado apenas para limpar o estado.

## 22. Concorrência

Quando especialistas forem executados em paralelo:

cada especialista possui responsabilidade independente;
não devem editar os mesmos arquivos de código;
não devem alterar o mesmo artefato sem coordenação;
resultados devem ser consolidados pelo Orquestrador.

O Implementador deve receber um único Pacote de Implementação consolidado.

## 23. Proibição de autoaprovação

Um agente não pode aprovar sua própria responsabilidade.

Especialmente:

Implementador != Validador

O Implementador pode informar:

IMPLEMENTADO

mas nunca:

APROVADO

Somente o Validador pode produzir:

APROVADO
## 24. Violação de permissão

Uma violação ocorre quando um agente:

modifica algo fora de sua autoridade;
implementa sem ser autorizado;
altera decisão protegida;
altera contrato protegido;
aprova sua própria implementação;
modifica requisito;
expande escopo sem autorização;
acessa contexto desnecessário;
ignora bloqueio;
ignora conflito;
contorna o Orquestrador.

Toda violação deve gerar:

ERR-XXX

com tipo:

RESPONSABILIDADE_INCORRETA

ou:

VIOLACAO_PERMISSAO
## 25. Recuperação de violação

Ao identificar uma violação:

interromper a operação;
preservar evidências;
registrar o erro;
identificar arquivos/artefatos afetados;
informar o Orquestrador;
avaliar impacto;
decidir se é possível continuar;
corrigir a situação somente com agente autorizado;
executar nova validação.

Não esconder a violação.

## 26. Regra de segurança principal

Quando houver dúvida sobre autorização:

NÃO EXECUTAR.

O agente deve produzir:

BLOCK

e solicitar orientação ao Orquestrador.

## 27. Regra de menor privilégio

Cada agente deve possuir somente as permissões necessárias para cumprir sua responsabilidade.

Mais permissões não significam melhor execução.

O objetivo é reduzir:

alterações indevidas;
conflitos;
regressões;
vazamento de contexto;
decisões arbitrárias;
retrabalho.
## 28. Regra final

Nenhum agente pode utilizar sua capacidade técnica para ultrapassar sua autoridade definida pelo sistema.

A arquitetura deve confiar em:

Responsabilidade
    +
Permissão
    +
Escopo
    +
Estado
    +
Autoridade

para determinar se uma ação é permitida.