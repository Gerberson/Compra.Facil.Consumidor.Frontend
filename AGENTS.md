# AGENTS.md — Compra.Facil.Consumidor.Frontend

> Ponto de entrada de **todo agente** que executar demandas neste repositório.

## Antes de qualquer demanda

1. Leia o onboarding: `.ai/pua/framework/onboarding.md` ("PUA em 1 página").
2. Fluxo completo: `.ai/pua/framework/runbook.md` (15 passos / 27 fases).
3. Onde vive cada coisa: `.ai/pua/protocol/caminhos.md` (mapa de caminhos).

## Regras rápidas

- Toda demanda nasce `REQ-XXX` em `.ai/docs/plans/REQ-XXX.md` antes de qualquer
  análise. Persistência obrigatória — nada só em conversa.
- Skills **não** modificam código; só o IMPLEMENTADOR modifica; só o VALIDADOR aprova.
- Catálogo único de Skills: `.ai/pua/skills/INDEX.md` (gate `check-skill-catalog.ps1`).
- Não inventar: informação ausente ⇒ `CONTEXT_REQUEST`/`BLOCK` — pergunte ao usuário.
- Definição de Pronto: 7 itens da seção 7.1 de `.ai/pua/protocol/protocolo.md`.
- Verificação final: `pwsh .ai/pua/scripts/check-all.ps1` deve retornar `PASS`.

## Referências de produto (demandas do app do consumidor)

- Protótipo-guia: `docs/compra-facil-prototipo.html`
- Design system: `docs/compra-facil-design/` (`DESIGN-SYSTEM.md`, `TECNOLOGIAS.md`)
- Contratos/backend: `docs/contratos/`, `docs/backend/`
- Perfil tecnológico declarado: `.ai/docs/artifacts/projeto/perfil-tecnologico.md`
