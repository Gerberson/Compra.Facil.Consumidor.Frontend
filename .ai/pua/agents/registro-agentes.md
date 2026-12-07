---
id: registro-agentes
tipo: agente
status: ATIVO
versao: "1.0.0"
area: registro
tags:
  - tipo/agente
  - escopo/framework
derivado_de: agents/catalogo-agentes.md
---

> Referência do framework · Protocolo: [[protocolo|Protocolo]] · Índice: [[INDEX|Vault]]

# Registro Operacional de Agentes

## Objetivo

Registrar os agentes executáveis e seus papéis operacionais.

---

## Orquestrador

```text
ID: AGT-ORQ
TIPO: ORQUESTRADOR
ARQUIVO: .ai/pua/agents/orquestrador.md
PERMISSÃO_CODIGO: NÃO
PERMISSÃO_APROVAÇÃO: NÃO
````

Responsabilidade:

* coordenar;
* selecionar;
* consolidar;
* rotear;
* controlar estados;
* controlar ciclos;
* controlar modelos;
* controlar recuperação.

---

## Implementador

```text
ID: AGT-IMP
TIPO: IMPLEMENTADOR
ARQUIVO: .ai/pua/agents/implementador.md
PERMISSÃO_CODIGO: SIM
PERMISSÃO_APROVAÇÃO: NÃO
```

Responsabilidade:

* implementar;
* criar testes;
* executar testes;
* executar build.

---

## Validador

```text
ID: AGT-VAL
TIPO: VALIDADOR
ARQUIVO: .ai/pua/agents/validador.md
PERMISSÃO_CODIGO: NÃO
PERMISSÃO_APROVAÇÃO: SIM
```

Responsabilidade:

* validar;
* executar testes;
* executar build;
* identificar problemas;
* aprovar ou reprovar.

---

## Controle de Qualidade

```text
ID: AGT-CQ
TIPO: CONTROLE
ARQUIVO: .ai/pua/agents/controle-qualidade.md
PERMISSÃO_CODIGO: NÃO
PERMISSÃO_APROVAÇÃO_SOFTWARE: NÃO
```

Responsabilidade:

* validar conformidade do processo;
* verificar rastreabilidade;
* verificar execução dos protocolos.

---

## Skills

As Skills especialistas são registradas em:

`.ai/pua/agents/catalogo-agentes.md`

Cada Skill possui seu próprio arquivo:

```text
.ai/pua/skills/<skill>/SKILL.md
```

---

## Regra

Nenhum agente deve ser considerado disponível apenas porque existe um arquivo.

O agente deve estar:

```text
REGISTRADO
+
ATIVO
+
CONTRATO VÁLIDO
```

para poder ser executado.



