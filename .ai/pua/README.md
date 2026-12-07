---
id: PUA-README
tipo: framework
status: ATIVO
req: null
versao: "1.0.0"
tags:
  - tipo/framework
  - status/ativo
---

# PUA - Protocolo Universal de Agentes

> Ecossistema portavel do framework. Esta pasta pode ser copiada integralmente
> para outro projeto sem levar artefatos de demandas.

## Estrutura

| Pasta | Conteudo |
| --- | --- |
| `protocol/` | Regras canonicas: protocolo, estados, permissoes, handoff, skills contract, ciclos, eventos. Comece por [[pua/protocol/protocolo|protocolo]]. |
| `agents/` | Papeis: Orquestrador, Implementador, Validador, catalogo, selecao, roteamento. Comece por [[pua/agents/catalogo-agentes|catalogo]]. |
| `skills/` | As 9 Skills especialistas (DDD, CQRS, API, ARQ, INFRA, TEST, CLEAN, SOLID, DESIGN). Comece por [[pua/skills/INDEX|indice de skills]]. |
| `framework/` | Operacao: runbook, evolucao, decisoes, convencao do vault. Comece por [[pua/framework/INDEX|indice do framework]]. |
| `templates/` | Modelos de artefatos (plano, handoff, contrato, validacao...). |
| `scripts/` | Gates executaveis (`check-all.ps1` e os demais). |

## Como transportar para outro projeto

1. Copie esta pasta para `<novo-projeto>/.ai/pua/`.
2. Crie `<novo-projeto>/.ai/docs/` vazio (os artefatos de demanda nascem aí).
3. Rode `pwsh .ai/pua/scripts/check-all.ps1`.
4. (Opcional) Ajuste `.githooks/pre-commit` e `.github/workflows/ci.yml` para o caminho novo.

## Como usar numa demanda

Leia, nesta ordem: [[pua/framework/runbook|runbook]] (fluxo de 15 passos),
[[pua/protocol/protocolo|protocolo]] (principios e definicao de Pronto) e
[[pua/protocol/canonicidade|canonicidade]] (qual documento governa cada assunto).

## Regra fundamental

A implementacao e validacao produzem artefatos em `.ai/docs/` — **nunca** aqui.
Este diretorio contem apenas o framework.

## Navegacao

- [[pua/protocol/INDEX|Protocolo]]
- [[pua/agents/INDEX|Agentes]]
- [[pua/skills/INDEX|Skills]]
- [[pua/framework/INDEX|Framework]]
- [[pua/templates/README-templates|Templates]]

