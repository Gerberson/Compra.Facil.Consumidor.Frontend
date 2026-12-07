---
id: perfil-tecnologico-projeto
tipo: projeto
status: ATIVO
req: null
criado: "2026-12-07"
atualizado: "2026-12-07"
tags:
  - tipo/projeto
  - dominio/framework
---

# Perfil Tecnológico — Compra.Facil.Consumidor.Frontend

> Declaração exigida por [[pua/framework/perfil-tecnologico|Perfil Tecnológico]].
> Este projeto contém hoje o framework PUA e a documentação de produto
> (`docs/`); o código frontend ainda não existe.

| Gate canônico | Equivalente neste projeto | Comando/referência | Obrigatório |
| --- | --- | --- | --- |
| Startup da aplicação | NÃO APLICÁVEL — sem aplicação executável no escopo do framework | N/A | NÃO |
| Testes (unitários) | Execução dos gates do framework (suite de verificação) | `pwsh .ai/pua/scripts/check-all.ps1` | SIM |
| Testes (integração) | NÃO APLICÁVEL | N/A | NÃO |
| Build | NÃO APLICÁVEL (documentação) — quando houver código frontend: build do bundle | `npm run build` (futuro) | NÃO |
| Lint/estilo | Validação estrutural do vault | `pwsh .ai/pua/scripts/check-vault.ps1` | SIM |
| Migrations/estado do banco | NÃO APLICÁVEL | N/A | NÃO |
| Contrato de API (OpenAPI/HTTP) | NÃO APLICÁVEL para demandas de framework; para demandas de produto, contratos em `docs/contratos/` e `docs/backend/` | N/A | NÃO |
| Estrutura de arquivos | `check-type-file-match.ps1` (herdado do framework .NET) | N/A para markdown | NÃO |
| Smoke test (≥1 leitura + ≥1 escrita) | Reprodução dos gates + conferência de navegação (wikilinks) | `pwsh .ai/pua/scripts/check-all.ps1` | SIM |

## Observações

- **Quando houver código frontend neste repositório, este perfil deve ser
  atualizado** (build, lint, testes, e2e) antes do início da demanda — regra 2 de
  [[pua/framework/perfil-tecnologico|Perfil Tecnológico]].
- Demanda de produto (app do consumidor) terá perfil próprio declarado na Fase 5.

## Histórico

| Data | Alteração | Motivo |
| --- | --- | --- |
| 2026-12-07 | Criação | REQ-004 / ARQ-003 / PROTOCOL-DECISION-043 |

## Navegação

- [[docs/artifacts/projeto/indice|Conhecimento do projeto]]
- [[pua/framework/perfil-tecnologico|Perfil Tecnológico (contrato)]]
