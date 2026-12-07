---
id: SKILL-DECISION-005
tipo: decisao
status: ATIVO
req: null
tags:
  - tipo/decisao
  - status/ativo
  - evolucao/skill-005
---

> Decisao de evolucao do framework. Protocolo: [[pua/framework/evolucao|evolucao]].
> Indice: [[pua/framework/decisoes/INDEX|decisoes de evolucao]].

### SKILL-DECISION-005 — Substituição de SKL-DDD por especialista-ddd com Domain Notification

**Problema:**
A skill DDD existente (`SKL-DDD`) estava definida no catálogo sem cobrir Domain Notifications para validação de classes na camada de domínio, e referenciava caminho `.ai/pua/skills/ddd/SKILL.md` que nunca foi criado. A skill não explicitava sua independência de tecnologia.

**Mudança:**
A skill `SKL-DDD` foi substituída pela nova skill `especialista-ddd`, explicitamente independente de linguagem ou tecnologia, com inclusão do padrão **Domain Notification** para validação de classes na camada de domínio.

A nova skill define:
- Entidades, Value Objects, agregados, Aggregate Roots;
- Regras de negócio, invariantes;
- Domain Services, eventos de domínio;
- **Domain Notifications** — mecanismo de validação no domínio onde entidades e Value Objects produzem notificações acumuladas (sem exceções) quando invariantes são violadas;
- Linguagem ubíqua;
- Contratos de domínio.

**Evidência:**
Solicitação do usuário do framework: criar skills especialistas do zero, substituindo as catalogadas. A terceira skill solicitada foi "especialista-ddd", com requisito explícito de ser independente de linguagem/tecnologia e contemplar Domain Notification para validação na camada de domínio.

**Impacto:**
- `.ai/pua/skills/especialista-ddd/SKILL.md`: criado com definição completa da skill, incluindo Domain Notification
- `.ai/pua/agents/catalogo-agentes.md`: SKL-DDD atualizada para `especialista-ddd`; versão 2.0.0; Domain Notification adicionada
- `.ai/pua/agents/mapa-especialidades.md`: seção #5 e seção detalhada DDD atualizadas
- `.ai/pua/agents/regras-selecao-especialistas.md`: regra DDD atualizada para `especialista-ddd`; combinações atualizadas
- `.ai/pua/agents/roteamento-especialistas.md`: matriz de roteamento atualizada
- `.ai/pua/agents/orquestracao-skills.md`: seções DOMAIN e Domínio atualizadas
- `.ai/pua/framework/README-framework.md`: lista de skills, descrição e diagrama atualizados
- `.ai/pua/framework/runbook.md`: tabela de skills atualizada

---

## Navegacao

- [[pua/framework/decisoes/INDEX|Indice de decisoes de evolucao]]
- [[pua/framework/evolucao|Protocolo de Evolucao do Framework]]
- [[INDEX|Vault]]





