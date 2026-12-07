---
id: retry
tipo: protocolo
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/protocolo
  - escopo/framework
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Política de Retry

## Objetivo

Definir quando uma execução pode ser repetida.

---

## Retry Permitido

Retry pode ocorrer quando a falha for:

- transitória;
- timeout;
- interrupção;
- erro de ferramenta;
- indisponibilidade temporária;
- falha sem evidência de erro estrutural.

---

## Retry Não Automático

Não realizar retry automático quando a falha indicar:

- decisão incorreta;
- requisito ambíguo;
- conflito;
- contexto insuficiente;
- responsabilidade incorreta;
- erro estrutural;
- loop;
- falha recorrente.

Nesses casos o Orquestrador deve reavaliar.

---

## Limite

Limite padrão:

3 tentativas.

---

## Nova Tentativa

Cada retry deve possuir:

- novo MSG;
- nova tentativa;
- registro da falha anterior;
- contexto ajustado quando necessário.

---

## Proibição

Nunca repetir exatamente a mesma execução indefinidamente.

Se a mesma execução falhar duas vezes pelo mesmo motivo:

investigar a causa antes de tentar novamente.

---

## Após Limite

Quando o limite for atingido:

BLOQUEADO

ou

ESCALADO

conforme a causa.