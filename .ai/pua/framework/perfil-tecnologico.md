---
id: perfil-tecnologico
tipo: framework
status: ATIVO
versao: "1.0.0"
tags:
  - tipo/framework
  - escopo/framework
---

# Perfil Tecnológico do Projeto

> **DOCUMENTO CANÔNICO** (PROTOCOL-DECISION-043). Define o contrato pelo qual um
> projeto declara o equivalente concreto de cada gate canônico do pipeline.
> O framework é independente de ferramenta (`protocolo.md` seção 1); os gates são
> concretos. O perfil é a fronteira entre os dois.

---

## 1. Problema que este documento resolve

Os gates do pipeline (`runbook.md` secao 10–12, `execucao-final.md` Fases 15/16/17/26.5)
citavam ferramentas .NET nominalmente (`dotnet test`, `dotnet ef migrations list`,
`/openapi/v1.json`). Em projetos não-.NET isso gerava pendências falsas ou
obrigava o agente a improvisar — o que o protocolo proíbe.

---

## 2. Regra

1. Todo projeto **declara** seu perfil em
   `.ai/docs/artifacts/projeto/perfil-tecnologico.md` (template na seção 3).
2. Os gates canônicos passam a exigir **o resultado do perfil**, não a ferramenta.
3. Gate sem equivalente declarado ⇒ `NÃO APLICÁVEL` justificado — nunca omitido.
4. Projeto sem perfil declarado ⇒ `BLOCK` na Fase 5 (classificação), porque a
   verificação operacional da Definição de Pronto (seção 7.1 do `protocolo.md`)
   não pode ser especificada.
5. Alterar o perfil exige o mesmo cuidado de uma decisão: registro de motivo e
   data.

---

## 3. Template de declaração

```markdown
# Perfil Tecnológico — <projeto>

| Gate canônico | Equivalente neste projeto | Comando/referência | Obrigatório |
| --- | --- | --- | --- |
| Startup da aplicação | ... | ... | SIM/NÃO |
| Testes (unitários) | ... | ... | SIM/NÃO |
| Testes (integração) | ... | ... | SIM/NÃO |
| Build | ... | ... | SIM/NÃO |
| Lint/estilo | ... | ... | SIM/NÃO |
| Migrations/estado do banco | ... | ... | SIM/NÃO |
| Contrato de API (OpenAPI/HTTP) | ... | ... | SIM/NÃO |
| Estrutura de arquivos | ... | ... | SIM/NÃO |
| Smoke test (≥1 leitura + ≥1 escrita) | ... | ... | SIM/NÃO |
```

---

## 4. Mapeamento canônico (referência)

| Gate canônico | Exemplo .NET (referência) | Outras tecnologias |
| --- | --- | --- |
| Startup | `dotnet run` | `npm run dev`, `npm run build && npm start` |
| Testes | `dotnet test --filter "Category=Unit"` | `npm test`, `pytest`, `go test ./...` |
| Migrations | `dotnet ef migrations list` | N/A sem persistência; `prisma migrate status`, `alembic current` |
| Contrato de API | `GET /openapi/v1.json` | `GET /openapi.json`, GraphQL SDL, arquivo de contrato |
| Estrutura de arquivos | `check-type-file-match.ps1` (1 tipo público por arquivo) | regra equivalente da comunidade (ex.: 1 componente por arquivo) ou N/A |
| Smoke test | leitura + escrita por grupo de recursos | fluxo de usuário equivalente, request de API |

> O gate `check-type-file-match.ps1` é condicional: só vale quando o perfil
> declarar a regra "1 tipo público por arquivo" (ou equivalente) como obrigatória.

---

## 5. Efeito nos gates

| Documento | Efeito |
| --- | --- |
| `framework/runbook.md` secao 10 (Implementação) | smoke test = o que o perfil declarar |
| `framework/runbook.md` secao 11 (HANDOFF_CHECK) | evidências do perfil; gates backend condicionais |
| `framework/runbook.md` secao 12 (Validação) | o Validador reproduz o smoke test do perfil |
| `protocol/execucao-final.md` Fases 15/16/17/26.5 | equivalências do perfil; OpenAPI só quando houver API |

---

## Navegação

- [[pua/protocol/protocolo|Protocolo]]
- [[pua/protocol/caminhos|Mapa de Caminhos]]
- [[pua/framework/onboarding|Onboarding]]
