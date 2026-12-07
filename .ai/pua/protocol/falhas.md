---
id: falhas
tipo: protocolo
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/protocolo
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Protocolo de Falhas

## 1. Objetivo

Definir como o sistema identifica, registra, classifica e recupera falhas durante uma demanda.

Uma falha deve ser tratada como um evento controlado.

Nunca ocultar uma falha.

Nunca considerar uma etapa concluída quando sua execução falhou.

---

## 2. Tipos de Falha

### AGENTE_FALHOU

O agente não conseguiu concluir sua responsabilidade.

### CONTEXTO_INSUFICIENTE

O agente não possui informação suficiente.

### RESPOSTA_INVALIDA

A resposta não segue o protocolo esperado.

### RESPONSABILIDADE_INCORRETA

O agente tentou decidir ou executar algo fora de sua responsabilidade.

### CONFLITO

Existem decisões incompatíveis entre agentes ou artefatos.

### BLOQUEIO

A execução depende de uma informação, decisão ou recurso indisponível.

### IMPLEMENTACAO_FALHOU

O Implementador não conseguiu concluir a implementação.

### TESTE_FALHOU

Um teste esperado falhou.

### BUILD_FALHOU

O projeto não compilou.

### VALIDACAO_REPROVADA

O Validador identificou problema.

### INFRAESTRUTURA_FALHOU

Uma ferramenta, ambiente ou dependência necessária não está disponível.

### TIMEOUT

A execução excedeu o limite definido.

### INTERRUPCAO

A sessão ou execução foi interrompida antes da conclusão.

### LOOP_DETECTADO

O mesmo problema está sendo repetido sem progresso.

### RUNTIME_NAO_VERIFICADO

A aplicação não foi testada em runtime (iniciar + conectar ao banco)
antes da conclusão. Build passando e testes passando não substituem
a verificação de que a aplicação inicia e opera corretamente.

Severidade padrão: ALTA.

---

## 3. Identificação

Toda falha deve possuir ID.

Formato:

ERR-001
ERR-002
ERR-003

Nunca reutilizar IDs.

---

## 4. Registro

Toda falha deve registrar:

- ID;
- REQ;
- tipo;
- agente;
- ciclo;
- tentativa;
- estado anterior;
- estado atual;
- descrição;
- evidência;
- impacto;
- causa conhecida;
- responsável;
- próxima ação.

---

## 5. Severidade

### CRÍTICA

Impede a continuidade da demanda.

### ALTA

Impede a etapa atual.

### MÉDIA

Permite continuidade controlada.

### BAIXA

Não impede a continuidade.

### INFORMATIVA

Não representa bloqueio.

---

## 6. Regra de Recuperação

Sempre tentar recuperar a partir do ponto da falha.

Nunca reiniciar a demanda inteira automaticamente.

---

## 7. Contexto Insuficiente

Fluxo:

EXECUÇÃO
↓
CONTEXTO_INSUFICIENTE
↓
CONTEXT_REQUEST
↓
ORQUESTRADOR
↓
CONTEXTO_ADICIONAL
↓
EXECUÇÃO

Não reiniciar as etapas anteriores.

---

## 8. Falha de Especialista

Fluxo:

ESPECIALISTA
↓
FALHA
↓
ORQUESTRADOR
↓
analisar causa
↓
retry ou substituição

Se a falha for transitória:

realizar retry.

Se a falha for de contexto:

adicionar contexto.

Se a falha for de responsabilidade:

corrigir a Request.

Se a falha for estrutural:

encaminhar ao especialista apropriado.

---

## 9. Retry

Retry deve possuir nova tentativa.

Exemplo:

REQ-010
ERR-021
Tentativa 1 → FALHOU

REQ-010
ERR-022
Tentativa 2 → CONCLUÍDA

Nunca sobrescrever a tentativa anterior.

---

## 10. Limite de Retry

Não realizar retries indefinidamente.

Limite padrão:

3 tentativas.

Após exceder o limite:

BLOQUEADO

ou

ESCALADO

conforme a causa.

O Orquestrador pode definir limite diferente quando houver justificativa.

---

## 10.1 Limite de Ciclos (implementação ↔ validação)

O ciclo Implementador → Validador → Correção → Implementador → Validador é
controlado por `MAX_CICLOS = 3` (ver `.ai/pua/protocol/ciclos.md`).

Após atingir o limite sem progresso:

LOOP_DETECTADO

Se a investigação não resolver:

BLOQUEADA

O Orquestrador pode aumentar o limite somente com justificativa objetiva registrada.

---

## 11. Falha do Implementador

Se o Implementador falhar:

1. registrar falha;
2. preservar alterações existentes;
3. identificar arquivos afetados;
4. identificar causa;
5. verificar se existe decisão pendente;
6. corrigir contexto ou decisão quando necessário;
7. executar nova tentativa.

Nunca apagar automaticamente uma implementação parcial.

---

## 12. Falha de Build

Se o build falhar:

1. registrar evidência;
2. identificar projeto;
3. identificar erro;
4. verificar se é consequência da implementação;
5. encaminhar correção;
6. executar novo build.

Build quebrado impede conclusão da implementação.

---

## 13. Falha de Teste

Se um teste falhar:

1. registrar teste;
2. registrar erro;
3. identificar causa;
4. determinar se o problema está na implementação ou no teste;
5. encaminhar ao responsável;
6. executar novamente.

Nunca alterar um teste apenas para esconder uma falha.

---

## 14. Validação Reprovada

Quando o Validador reprovar:

1. registrar problemas;
2. classificar cada problema;
3. identificar responsável;
4. encaminhar somente os problemas relevantes;
5. corrigir;
6. implementar novamente;
7. validar novamente.

Não repetir especialistas que não possuem relação com o problema.

---

## 15. Conflito

Se houver conflito:

1. interromper somente a parte dependente do conflito;
2. preservar as decisões conflitantes;
3. identificar origem;
4. identificar impacto;
5. encaminhar ao Orquestrador;
6. acionar especialistas necessários;
7. produzir decisão consolidada.

Nunca resolver conflito por escolha arbitrária.

---

## 16. Bloqueio

Uma demanda deve ser marcada como BLOQUEADA quando não houver caminho seguro para continuar.

Registrar:

- motivo;
- evidência;
- dependência;
- responsável;
- informação necessária;
- ação necessária.

---

## 17. Interrupção

Quando a execução for interrompida:

1. carregar sessão;
2. identificar último estado persistido;
3. localizar última Request;
4. localizar última Response;
5. verificar se a execução foi concluída;
6. continuar do próximo estado.

Nunca repetir automaticamente uma operação que possa ter sido concluída.

---

## 18. Loop

Detectar loop quando:

- mesmo erro aparece repetidamente;
- mesmo agente é acionado sem progresso;
- mesma correção falha repetidamente;
- mesmas decisões são produzidas;
- estado não evolui.

Ao detectar:

LOOP_DETECTADO

O Orquestrador deve interromper o ciclo e reavaliar a estratégia.

---

## 19. Falha de Ferramenta

Falhas de:

- compilador;
- testes;
- terminal;
- filesystem;
- integração;
- ferramenta de execução;

devem ser separadas de falhas de código.

Não assumir automaticamente que o código está errado.

---

## 20. Regra de Segurança

Uma falha nunca deve provocar automaticamente:

- mudança de requisito;
- alteração de escopo;
- remoção de testes;
- alteração de contratos;
- alteração de decisões;
- bypass do Validador.

---

## 21. Recuperação

Toda recuperação deve preservar:

- histórico;
- evidências;
- tentativas;
- decisões;
- artefatos;
- estado anterior.

---

## 22. Regra Final

Falhar não significa reiniciar.

Falhar significa:

identificar → classificar → recuperar → continuar.

---

## Falha Relacionada à Capacidade do Modelo

Uma falha pode indicar:

- contexto insuficiente;
- instrução insuficiente;
- responsabilidade incorreta;
- modelo inadequado;
- capacidade insuficiente;
- indisponibilidade;
- timeout.

Não assumir automaticamente que a causa é capacidade insuficiente.

A ordem de investigação é:

1. contexto;
2. instrução;
3. responsabilidade;
4. retry;
5. troca de modelo;
6. upgrade.

### Escalonamento

Quando houver evidência de capacidade insuficiente:

registrar:

- nível anterior;
- evidência;
- motivo;
- novo nível;
- agente;
- ciclo;
- tentativa.

### Regra

Um problema localizado não deve aumentar o nível de todos os agentes da demanda.

---

### VIOLACAO_PERMISSAO

O agente executou ou tentou executar uma operação para a qual não possui autorização.

Exemplos:

- especialista modificando código;
- Validador corrigindo código;
- Implementador aprovando implementação;
- alteração fora do escopo;
- alteração de decisão protegida;
- alteração de contrato protegido.

Severidade padrão:

```text
ALTA
RESPONSABILIDADE_INCORRETA

A operação solicitada ou executada não pertence à responsabilidade do agente.

Ação:

interromper operação;
registrar falha;
encaminhar ao Orquestrador;
identificar agente responsável;
criar nova Request quando necessário.
```
