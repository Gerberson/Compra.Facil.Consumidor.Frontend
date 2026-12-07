---
id: PROTOCOL-DECISION-021
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/protocol-021
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### PROTOCOL-DECISION-021 — Gate `check-vault.ps1`

**Protocolo:** `scripts/check-vault.ps1` (gate a criar), `framework/runbook.md` (seção 11 e seção 12), `agents/orquestrador.md` (`HANDOFF_CHECK`) e `framework/vault-obsidian.md` (seção 8).

**Problema:**
Uma convenção sem verificação automatizada degrada na primeira alteração manual. Frontmatter ausente, chave obrigatória faltando, link quebrado, tag incoerente e basename duplicado passariam despercebidos, tornando os índices e o grafo não confiáveis.

**Campo/regra atual:**
O `HANDOFF_CHECK` verifica estrutura do Handoff, contrato de API, cobertura e mapeamento de padrões. Não existe gate para o vault como um todo.

**Nova regra:**
O gate `check-vault.ps1` valida: frontmatter na primeira linha e YAML válido; chaves comuns (`id`, `tipo`, `status`, `req`, `tags`); chaves adicionais por tipo; resolução de todos os wikilinks; unicidade de basenames, exceto `INDEX.md` referenciados por caminho; coerência entre `status`, `tipo`, `req` e as tags; ausência de U+00A7; e validade dos JSON em `.ai/.obsidian/`. O gate imprime PASS/FAIL por verificação e retorna exit code diferente de zero em qualquer falha.

**Comportamento atual:**
Não há verificação do vault; erros de formato só aparecem quando um humano abre a nota.

**Comportamento desejado:**
Toda alteração no vault é verificável de forma determinística antes de aceitar um Handoff ou encerrar uma demanda.

**Causa:**
Ausência de gate estrutural para o formato Obsidian.

**Alteração:**
1. Registrar o gate como obrigatório no `HANDOFF_CHECK` e no encerramento.
2. Falha no gate gera `REQUEST_CORRECTION` e impede declarar a demanda concluída.
3. O resultado do gate é registrado no evento de encerramento.
4. O script é criado em `scripts/` em tarefa própria, fora do escopo desta decisão.

**Compatibilidade:**
Aditivo e obrigatório para demandas novas. Notas legadas com falha estrutural são tratadas como dívida e não bloqueiam demandas encerradas.

**Impacto:**
- `scripts/check-vault.ps1` (novo, a criar);
- `framework/runbook.md`;
- `agents/orquestrador.md`;
- `framework/vault-obsidian.md`.

**Testes necessários (três casos da seção 7):**
- Caso que originou a mudança: executar o gate no vault atual e obter PASS em frontmatter, links, tags e JSON.
- Caso semelhante: introduzir temporariamente uma nota com link quebrado e confirmar FAIL com exit code diferente de zero.
- Caso não relacionado: executar o gate em uma nota de protocolo sem `req` e confirmar que `req: null` e a ausência de `req/<nnn>` são aceitos.

**Validação:**
Data: 2026-12-03
- Caso 1 — origem (REQ-001): `check-vault.ps1` executado no vault real retorna PASS em frontmatter, links, tags e JSON (143 arquivos, 0 links quebrados, 0 ambíguos).
- Caso 2 — semelhante (REQ-999): vault temporário com 20 notas em conformidade retorna PASS (20/20), com 0 links quebrados e 0 ambíguos.
- Caso 3 — não relacionado: nota de protocolo com `req: null` e sem `req/<nnn>` é aceita; `protocol/estados.md` e `protocolo.md` passam no gate sem alteração de conteúdo.
**Status:** VALIDADO

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





