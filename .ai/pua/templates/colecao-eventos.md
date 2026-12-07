---
id: colecao-eventos
tipo: template
status: ATIVO
para: colecao-eventos
tags: [tipo/template, escopo/framework]
---

# Eventos - {{REQ}}

> **Formato compacto (PROTOCOL-DECISION-039).**
> Append-only preservado. Cada evento tem **1 linha** na tabela-resumo.
> O detalhe completo so aparece para eventos com evidencia (PROTOCOL-DECISION-001,
> decisao, contrato, validacao, falha ou correcao).
>
> Motivo: um evento operacional simples (estado alterado, agente iniciado) nao
> precisa de ~30 linhas. O schema de `protocol/eventos.md` secao 2 exige os
> campos; a forma compacta **consolida** em tabela + blocos seletivos.

---

## Tabela-resumo de eventos

| ID | Timestamp | Tipo | Origem | Destino | Ciclo | Tentativa | Estado anterior -> atual | Resumo |
| -- | --------- | ---- | ------ | ------- | ----- | --------- | ----------------------- | ------ |
| EVT-001 | {{TIMESTAMP}} | {{TIPO}} | {{ORIGEM}} | {{DESTINO}} | {{CICLO}} | {{TENTATIVA}} | {{ESTADO_ANTERIOR}} -> {{ESTADO_ATUAL}} | {{RESUMO_CURTO}} |

---

## Detalhe dos eventos com evidencia

> Somente eventos com `Evidencias` nao vazias (ou com decisao/contrato/validacao/
> falha/correcao). Os demais permanecem apenas na tabela-resumo.

### EVT-001

**Tipo:** {{TIPO}}
**Origem:** {{ORIGEM}}
**Destino:** {{DESTINO}}

**Ciclo:** {{CICLO}} | **Tentativa:** {{TENTATIVA}}
**Estado anterior:** {{ESTADO_ANTERIOR}} | **Estado atual:** {{ESTADO_ATUAL}}
**Timestamp:** {{TIMESTAMP}}

**Referencias:**
- {{REFERENCIAS}}

**Resumo:**
{{RESUMO}}

**Evidencias:**
- {{EVIDENCIAS}}

**Proxima acao:**
{{PROXIMA_ACAO}}
