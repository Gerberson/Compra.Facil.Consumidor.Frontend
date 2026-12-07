---
id: KNW-INDEX
tipo: indice
status: ATIVO
req: null
tags:
  - tipo/indice
  - status/ativo
---

# Conhecimento do Projeto

> Índice de conhecimento reutilizável. Consultar antes de explorar código.

## Registros

| ID | Assunto | Status | Confiança | Origem |
| --- | --- | --- | --- | --- |
| KNW-011-01 | Design system do ecossistema: tokens `--ds-*` em `globals.css` com hierarquia de fundos, texto, marca, accent, info, danger e sombras; mapeados como `ds-*` no Tailwind | ATIVO | ALTA | REQ-011 |
| KNW-011-02 | Marca do consumidor é emerald (`#059669` claro, `#10b981` escuro); o app do estabelecimento usa âmbar | ATIVO | ALTA | REQ-011 |
| KNW-011-03 | Contrato do consumidor: base `/api/v1`, erros em `ProblemDetails` com `errors` e `notificacoes`, identidade por header `X-User-Id`, correlação por `X-Correlation-Id` | ATIVO | ALTA | REQ-011 |
| KNW-011-04 | Busca global do consumidor: `GET /api/v1/catalogo/produtos` com `busca`, `categoriaId`, `somenteComEan`, `ordenar`, `incluirMenorPreco`, `pagina`, `tamanhoPagina` | ATIVO | ALTA | REQ-011 |
| KNW-011-05 | O contrato do consumidor não expõe nota nem distância de mercado; o protótipo exibe ambos e não pode ser seguido nesses pontos | ATIVO | ALTA | REQ-011 |
| KNW-011-06 | Shell do consumidor: bottom nav no mobile e sidebar no desktop, com breakpoint em `md` | ATIVO | ALTA | REQ-011 |
| KNW-Q-011-01 | O vault do consumidor não possui skills de frontend; a pipeline usa as skills do app do estabelecimento como dependência externa | ABERTO | ALTA | REQ-011 |

## Navegação

- [[docs/plans/REQ-011|REQ-011]]
