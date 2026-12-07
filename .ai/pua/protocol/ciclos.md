---
id: ciclos
tipo: protocolo
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/protocolo
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Controle de Ciclos

## Objetivo

Controlar ciclos de implementação e validação.

---

# Ciclo

Um ciclo representa:

IMPLEMENTAÇÃO
    ↓
VALIDAÇÃO

Exemplo:

Ciclo 1
Implementador → Validador

Ciclo 2
Implementador → Validador

Ciclo 3
Implementador → Validador

---

# Registro

Cada demanda deve registrar:

- ciclo atual;
- motivo da reprovação;
- problema;
- responsável;
- correção;
- resultado da nova validação.

---

# Correção localizada

Uma reprovação deve gerar o menor novo caminho possível.

Exemplo:

```text
CICLO 1

Implementador
     ↓
Validador
     ↓
Problema API
     ↓
API
     ↓
Implementador
     ↓
Validador
```

Não executar novamente DDD, CQRS e Infra se eles não foram afetados.

---

# Repetição

Se o mesmo problema persistir:

1. interromper execução automática;
2. registrar padrão de falha;
3. analisar causa;
4. revisar decisão;
5. revisar requisito;
6. revisar contrato;
7. criar novo caminho.

---

# Limite

O limite padrão é:

```text
MAX_CICLOS = 3
```

Ao atingir o limite de ciclos sem progresso, o Orquestrador deve:

1. interromper o ciclo automático;
2. registrar `LOOP_DETECTADO`;
3. investigar a causa raiz (requisito, decisão, contrato, contexto, implementação, modelo);
4. se não houver caminho seguro, transitar para `BLOQUEADA`.

O Orquestrador pode aumentar o limite somente quando houver justificativa objetiva registrada (ex.: correção de baixo impacto que evoluiu progressivamente).

A demanda não deve continuar indefinidamente.

---

# Regra

Uma nova tentativa deve possuir uma razão diferente e verificável.

Não repetir a mesma execução esperando resultado diferente.