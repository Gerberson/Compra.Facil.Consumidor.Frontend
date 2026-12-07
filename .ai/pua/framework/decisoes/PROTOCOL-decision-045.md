---
id: PROTOCOL-DECISION-045
tipo: decisao
status: ATIVO
req: REQ-004
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-045
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].
> Demanda: [[docs/plans/REQ-004|REQ-004]].

# PROTOCOL-DECISION-045 - Conversao dos documentos derivados em delta concluida

**Protocolo:** canonicidade; documentos derivados.

**Problema:** quatro documentos reimplementavam canônicos (plano de conversao da
canonicidade secao 5, aberto): `workflow.md`, `pipeline-orquestrador.md`,
`orquestracao-skills.md`, `mapa-especialidades.md`. A redundancia exigia ler tudo
para saber o que valia e criava risco de divergencia de regra.

**Evidencia:** canonicidade secao 5 (plano pendente); `mapa-especialidades.md` com 689
linhas duplicando autoridade/permissoes das SKILLs.

**Nova regra:**
1. Os quatro documentos sao **deltas**: apenas o que o canonico nao cobre; nenhuma
   linha nova cria regra (PROTOCOL-DECISION-027 permanece).
2. `mapa-especialidades.md` guarda apenas a tabela de responsabilidades por
   especialidade (12 Skills, incluindo ARQFE/IMPFE/VALFE); detalhes vivem na SKILL.md.
3. `orquestracao-skills.md` guarda apenas exemplos worked de grafo.
4. `canonicidade.md` secao 5 registra o estado final (conversao CONCLUIDA).

**Impacto:** leitura minima reduzida; divergencia entre delta e canonico vira bug detectavel.

**Validacao:** contagem de linhas registrada na canonicidade secao 5; caso similar: novo
delta criado deve declarar `derivado_de` e passar em `check-derived-origin.ps1` e
`check-derived-globals.ps1` (REQ-004, Ciclo 1).

**Status:** APROVADA (2026-12-07).
