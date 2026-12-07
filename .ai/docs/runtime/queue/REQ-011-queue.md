---
id: REQ-011-queue
tipo: fila
status: ATIVO
req: REQ-011
tags:
  - req/011
  - tipo/fila
  - status/ativo
---

# Fila — REQ-011

Demanda: REQ-011

| REQUEST_ID | AGENTE | SKILL | ESTADO | DEPENDS_ON | CREATED_AT | PROXIMA_ACAO |
| --- | --- | --- | --- | --- | --- | --- |
| REQ-011-R1 | ARQFE | ARQFE | PENDENTE | - | 2026-12-06T10:10:00-03:00 | Especificar arquitetura |
| REQ-011-R2 | IMPFE | IMPFE | PENDENTE | REQ-011-R1 | 2026-12-06T10:10:00-03:00 | Planejar implementação |
| REQ-011-R3 | IMPLEMENTADOR | IMPLEMENTADOR | PENDENTE | REQ-011-R2 | 2026-12-06T10:10:00-03:00 | Implementar |
| REQ-011-R4 | VALFE | VALFE | PENDENTE | REQ-011-R3 | 2026-12-06T10:10:00-03:00 | Validar frontend |
| REQ-011-R5 | VALIDADOR | VALIDADOR | PENDENTE | REQ-011-R4 | 2026-12-06T10:10:00-03:00 | Decidir |

## Navegação

- [[docs/plans/REQ-011|REQ-011]]
