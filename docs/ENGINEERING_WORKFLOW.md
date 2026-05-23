# Engineering Workflow

Fluxo padrao de engenharia para todos os produtos Fritz.

## Ciclo de desenvolvimento

```
Demanda → Planejamento → Scaffolding → Build → Review → Release
   ↑                                              │
   └──────────── Feedback Loop ←──────────────────┘
```

## 1. Demanda

- Usuario descreve o que precisa
- `fritz-orchestrator` identifica produto e tipo de demanda
- Orchestrator produz brief usando `runbooks/06-agent-brief-template.md`

## 2. Planejamento (produtos novos)

- `fritz-product-planner` define entidades, modulos e fluxos
- `fritz-architect` valida decisoes de stack e produz ADR
- Output: especificacao + ERD Mermaid + ADR

## 3. Scaffolding (produtos novos)

- `fritz-scaffolder` gera o produto a partir do template
- Valida com `runbooks/03-replication-checklist.md`
- Output: pasta de produto compilando com `pnpm dev`

## 4. Build

### Backend
- `fritz-backend-builder` implementa routes → services → repositories
- Cada rota segue o padrao: validate (Zod) → service → response
- Migrations Drizzle para cada mudanca de schema

### Frontend
- `fritz-frontend-builder` implementa paginas e componentes
- Segue `docs/DESIGN_SYSTEM.md` para visual
- Respeita `docs/LOCKED_UI_CHROME.md` para shell
- Integra com API via contratos Zod compartilhados

## 5. Review

- `fritz-reviewer` audita separacao de camadas
- `fritz-db-analyst` valida schemas e normalizacao
- Findings classificados como blocker, warning, suggestion
- Blockers devem ser resolvidos antes de prosseguir

## 6. Release

- `fritz-release-ops` configura build e packaging
- Gera instalador conforme tipo de packaging do produto
- Valida que build e reproduzivel

## Convencoes de branch

Cada produto tem seu proprio repositorio. Branches seguem:
- `main` — producao, sempre estavel
- `dev` — desenvolvimento ativo
- `feature/<nome>` — features isoladas
- `fix/<nome>` — correcoes
- `release/<versao>` — preparacao de release

## Convencoes de commit

```
<tipo>(<escopo>): <descricao curta>

Tipos: feat, fix, refactor, docs, test, build, chore
Escopo: api, web, shared, desktop, db
```

Exemplos:
- `feat(api): add loan return endpoint`
- `fix(web): correct sidebar collapse on mobile`
- `refactor(db): normalize counterparty schema`
