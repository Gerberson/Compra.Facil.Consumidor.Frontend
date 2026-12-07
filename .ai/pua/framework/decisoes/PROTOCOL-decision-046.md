---
id: PROTOCOL-DECISION-046
tipo: decisao
status: ATIVO
req: REQ-004
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-046
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].
> Demanda: [[docs/plans/REQ-004|REQ-004]].

# PROTOCOL-DECISION-046 - Onboarding "PUA em 1 pagina" e AGENTS.md na raiz

**Protocolo:** entrada de agente, descoberta do framework.

**Problema:** o conhecimento de entrada do PUA estava disperso em 6+ arquivos
(vocabulario, papéis, estados, artefatos, Definicao de Pronto) e a raiz do
repositorio nao apontava para o framework — o changelog do `protocolo.md` afirmava
referenciacao por `AGENTS.md`, arquivo que nao existia. Foi a causa direta das
duvidas de aprendizagem.

**Evidencia:** relato do usuario (2026-12-07); listagem da raiz do repositorio;
`protocolo.md` changelog 1.0.1 ("referenciacao a partir de AGENTS.md e README.md raiz").

**Nova regra:**
1. `framework/onboarding.md` e o resumo operacional de entrada ("PUA em 1 pagina"):
   ordem de leitura, vocabulario (3 classes de tokens), papeis/permissoes, maquina de
   estados, inventario de artefatos, Definicao de Pronto e procedimento de duvida.
   Nao cria regra: aponta para os canonicos.
2. `AGENTS.md` na raiz e o ponto de entrada obrigatorio de todo agente, apontando
   onboarding, runbook e mapa de caminhos.
3. `framework/INDEX.md` e o README do framework registram o onboarding.

**Impacto:** proxima aprendizagem comeca por um unico documento; descoberta do
protocolo em 1 leitura.

**Validacao:** onboarding cobre os 6 topicos acima e todos os links resolvem
(check-vault.ps1); caso nao relacionado: runbook continua sendo a norma operacional
(REQ-004, Ciclo 1).

**Status:** APROVADA (2026-12-07).
