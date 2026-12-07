---
id: {{ID}}
tipo: artefato
status: PENDENTE
req: REQ-{{REQ}}
tags:
  - req/{{REQ}}
  - tipo/artefato
  - status/pendente
---

# Metas de Cobertura — REQ-{{REQ}}

> **Fonte da verdade das metas de cobertura desta demanda.**
> O gate `scripts/check-coverage.ps1` le este arquivo. O Handoff de Testes
> (`HANDOFF-NNN-TEST-to-ORQ.md`) registra a **decisao** e a medicao; este
> artefato registra o **parametro** que o gate aplica.
>
> Sem este arquivo, o gate usa os defaults globais e a medicao nao e
> exigida por esta demanda (ver `scripts/check-coverage.ps1`).

**Demanda:** REQ-{{REQ}}

**Decisao de origem:** {{TEST-XXX}} ({{HANDOFF-NNN-TEST-to-ORQ.md}})

---

## Metas

| Escopo | Linha | Branch | Classificacao |
|---|---|---|---|
| `Domain` | {{N}} | {{N}} | {{BLOQUEANTE\|ADVISORY}} |
| `Application` | {{N}} | {{N}} | {{BLOQUEANTE\|ADVISORY}} |
| `WebAPI` | {{N}} | - | {{BLOQUEANTE\|ADVISORY}} |
| `Infrastructure` | {{N}} | - | {{ADVISORY}} |
| `Global` | {{N}} | - | {{ADVISORY}} |

**Regra:** `BLOQUEANTE` impede `APROVADO` sem decisao registrada do Orquestrador
(regra anti-inflacao TEST-R017). `ADVISORY` nao bloqueia.

---

## Criterios de aceitacao da medicao

| Item | Valor |
|---|---|
| Origem da medicao | {{caminho para .ai/docs/artifacts/validacao/REQ-XXX-coverage/}} |
| Exclusoes | {{exclusoes}} |
| Comando | {{comando dotnet test}} |

---

## Medicao registrada

| Escopo | Linha medida | Branch medido | Resultado | Evidencia |
|---|---|---|---|---|
| `Domain` | {{N}}% | {{N}}% | {{PASSOU\|FALHOU}} | {{evidencia}} |

---

## Navegacao

- [[docs/artifacts/validacao/REQ-{{REQ}}-validacao|Validacao REQ-{{REQ}}]]
- [[docs/plans/REQ-{{REQ}}|Plano REQ-{{REQ}}]]
- [[pua/protocol/eventos|Protocolo de Eventos]]


