---
id: PROTOCOL-DECISION-020
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-020
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### PROTOCOL-DECISION-020 — Artefatos do PUA em formato Obsidian

**Protocolo:** `framework/vault-obsidian.md` (novo), `pua/templates/plano-demanda.md`, `templates/handoff.md`, `templates/decisao.md`, `templates/validacao.md`, `templates/pacote-implementacao.md`, `templates/relatorio-demanda.md`, `templates/conhecimento-projeto.md`, `templates/plano-execucao.md`, índices MOC e `.ai/.obsidian/`.

**Problema:**
Os artefatos do PUA eram Markdown livre. Não havia frontmatter, taxonomia de tags, wikilinks nem índices. O plano não funcionava como hub e as relações entre plano, handoffs, decisões, validação e conhecimento dependiam de caminhos textuais espalhados. Em consequência, agentes redescobriam relações a cada demanda, havia risco de duplicação de conteúdo e o vault não era navegável no Obsidian.

**Campo/regra atual:**
Os templates iniciavam diretamente pelo título. Handoffs, decisões, validações e relatórios não possuíam metadados consultáveis. O encerramento não exigia atualização de índices. Nenhum documento definia convenção de notas.

**Nova regra:**
Todo artefato do PUA passa a ser uma nota Obsidian com frontmatter obrigatório na primeira linha, schema por tipo, tags `req/<nnn>`, `tipo/<tipo>` e `status/<status minúsculo>`, wikilinks bidirecionais e hub de demanda no plano. Os índices MOC passam a existir em `.ai/INDEX.md`, `plans/`, `handoffs/`, `artifacts/`, `skills/`, `protocol/`, `agents/` e `framework/`. A convenção canônica fica em `framework/vault-obsidian.md`.

**Comportamento atual:**
Notas sem metadados, sem links canônicos e sem índice central; o plano não apontava para os artefatos da demanda.

**Comportamento desejado:**
Toda nota é localizável por tipo, demanda e status; o plano é o hub da demanda; os MOCs refletem o estado do vault; o grafo do Obsidian mostra as relações reais.

**Causa:**
Ausência de convenção de formato e de navegação para o vault `.ai/`.

**Alteração:**
1. Criada a convenção `framework/vault-obsidian.md` com frontmatter, schemas, tags, wikilinks, hub, índices e regras.
2. Criados os índices MOC (`INDEX.md` raiz, `plans`, `handoffs`, `artifacts`, `skills`, `protocol`, `agents`, `framework`).
3. Templates de plano, handoff, decisão, validação, pacote, relatório, conhecimento e plano de execução receberam frontmatter e seção `## Navegação`, sem alteração das seções existentes.
4. Criada configuração mínima versionável em `.ai/.obsidian/` (`app.json`, `appearance.json`, `core-plugins.json`, `graph.json`).

**Compatibilidade:**
Aditivo. Notas legadas permanecem válidas e são normalizadas quando tocadas; não há reescrita em massa. A convenção vale para artefatos novos e para os que forem atualizados.

**Impacto:**
- `framework/vault-obsidian.md` (novo);
- oito índices MOC;
- oito templates atualizados;
- `.ai/.obsidian/` (novo);
- `framework/INDEX.md` e `.ai/INDEX.md` como pontos de entrada.

**Testes necessários (três casos da seção 7):**
- Caso que originou a mudança: abrir o vault da REQ-001 e navegar do plano até relatório, handoffs, contrato, validação, cobertura, contexto, decisões, KNW e eventos sem usar busca textual.
- Caso semelhante: criar uma demanda fictícia a partir dos templates e confirmar que frontmatter, tags e links são preenchíveis e resolvem.
- Caso não relacionado: abrir uma nota de protocolo ou de skill e confirmar que a convenção não interfere no conteúdo nem cria dependência circular.

**Validação:**
Data: 2026-12-03
- Caso 1 — origem (REQ-001): 143 notas do vault PASS; 54 arquivos de `plans/`, `handoffs/`, `runtime/` e `artifacts/` com `id`, `tipo`, `status` e `tags`; hub `plans/REQ-001.md` com `## Navegação` e wikilinks; 11 notas `KNW-00X`; `indice.md` como MOC; `check-vault.ps1` PASS (143 arquivos, 0 links quebrados, 0 ambíguos).
- Caso 2 — semelhante (REQ-999): vault temporário fora do repositório com 20 notas (plano, 1 handoff, relatório, índices e artefatos) geradas dos templates; `check-vault.ps1 -Path <vault-temp>` PASS (20/20).
- Caso 3 — não relacionado: retrofit aditivo de `protocol/estados.md` (`git diff -U0`: `@@ -0,0 +1,12 @@`, 0 remoções) e `protocolo.md` canônico (título e seções intactos); `check-contract.ps1` PASS e `check-type-file-match.ps1` PASS (486 arquivos).
**Status:** VALIDADO

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]






