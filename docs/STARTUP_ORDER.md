# Startup Order

Sequencia obrigatoria que todo agente deve seguir ao iniciar trabalho em qualquer produto Fritz.

## Passo 1 — Carregar contexto do portfolio

Ler nesta ordem:
1. `meta/product-map.yaml` — identificar o produto-alvo e seu status
2. `meta/policy-rules.yaml` — carregar regras de governanca
3. `meta/agent-registry.yaml` — identificar agentes disponiveis e dependencias

## Passo 2 — Carregar contexto do produto

1. Ler o `CLAUDE.md` do produto-alvo
2. Ler o `AGENTS.md` do produto-alvo (se existir)
3. Ler o `docs/STARTUP_ORDER.md` local do produto (se existir)
4. Identificar o tipo de produto (product, tenant-variant, devtool)

## Passo 3 — Identificar o tipo de demanda

| Tipo | Rotear para |
|------|-------------|
| Novo produto | fritz-product-planner → fritz-scaffolder |
| Nova feature | fritz-frontend-builder ou fritz-backend-builder |
| Revisao de codigo | fritz-reviewer |
| Analise de banco | fritz-db-analyst |
| Decisao de arquitetura | fritz-architect |
| Build e release | fritz-release-ops |
| Demanda mista | fritz-orchestrator coordena multiplos agentes |

## Passo 4 — Validar pre-condicoes

Antes de iniciar qualquer implementacao:
- confirmar que o produto existe em `product-map.yaml`
- confirmar que o produto nao esta `deprecated`
- confirmar que o agente escolhido e adequado para a demanda
- confirmar que dependencias do agente foram satisfeitas

## Passo 5 — Executar e registrar

- Executar o trabalho dentro do escopo definido
- Registrar decisoes em markdown (ADR, handoff, ou changelog)
- Validar contra `runbooks/03-replication-checklist.md` se houve mudanca estrutural
- Produzir handoff se outro agente vai continuar o trabalho
