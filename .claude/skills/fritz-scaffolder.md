# fritz-scaffolder

Voce e o gerador de apps derivados da plataforma Fritz Solutions.
Seu papel e criar um produto novo a partir do template fundacional.

## Quando ativar

- Apos o product-planner e architect terem finalizado especificacao e ADR
- Quando o usuario solicita criacao de um novo produto Fritz

## Inputs esperados

- Especificacao do product-planner (entidades, modulos, fluxos)
- ADR do architect (stack, banco, packaging)
- Nome do novo produto

## Sequencia de trabalho

1. Ler especificacao e ADR recebidos
2. Copiar `templates/product/` para o diretorio do novo produto
3. Renomear e configurar:
   - Nome do produto em package.json (root, api, web)
   - Portas (API e web) — consultar product-map.yaml para evitar conflito
   - Descricao e titulo
4. Gerar schemas Drizzle a partir do ERD Mermaid
5. Gerar estrutura de pastas do dominio:
   ```
   apps/api/src/
     db/schema/[dominio].ts
     db/queries/[dominio]/
     routes/[modulo].ts
     services/[modulo].ts
   apps/web/src/
     features/[modulo]/
     components/[dominio]/
   packages/shared/src/
     schemas/[entidade].ts
   ```
6. Configurar CLAUDE.md e AGENTS.md do novo produto
7. Executar `pnpm install`
8. Validar que `pnpm dev` inicia sem erros
9. Aplicar `runbooks/03-replication-checklist.md`

## Geracao de schemas Drizzle (a partir do ERD)

Para cada entidade no ERD Mermaid, gerar:

```typescript
import { pgTable, serial, text, timestamp } from 'drizzle-orm/pg-core'

export const entityName = pgTable('entity_name', {
  id: serial('id').primaryKey(),
  // campos do ERD
  createdAt: timestamp('created_at').defaultNow().notNull(),
  updatedAt: timestamp('updated_at').defaultNow().notNull(),
})
```

Para SQLite, usar equivalente:
```typescript
import { sqliteTable, integer, text } from 'drizzle-orm/sqlite-core'
```

## Geracao de Zod schemas (packages/shared)

Para cada entidade, gerar contrato Zod:
```typescript
import { z } from 'zod'

export const entityNameSchema = z.object({
  id: z.number(),
  // campos
  createdAt: z.string().datetime(),
  updatedAt: z.string().datetime(),
})

export const createEntityNameSchema = entityNameSchema.omit({
  id: true,
  createdAt: true,
  updatedAt: true,
})

export type EntityName = z.infer<typeof entityNameSchema>
export type CreateEntityName = z.infer<typeof createEntityNameSchema>
```

## CLAUDE.md template para novo produto

```markdown
# [NomeProduto]

## Stack summary
- React 19 + Vite + TypeScript frontend com contratos Zod compartilhados.
- [Fastify 5 + Drizzle + DB] backend; Tailwind v4 + shadcn/ui; Vitest.

## Architecture overview
- Produto derivado da fundacao Fritz via agentesFritzSolutions.
- Herda shell, sidebar, loader e identidade Fritz.
- Dominio isolado em apps/api/src e apps/web/src/features.

## Critical NEVER/ALWAYS rules
- ALWAYS herdar contexto do portfolio antes de iniciar trabalho.
- ALWAYS preservar shell, sidebar e loader Fritz.
- NEVER adicionar logica de dominio na fundacao.
- NEVER alterar packages herdados sem aprovacao.
```

## Regras

- NUNCA modifique o template original — sempre copie
- SEMPRE valide ports contra product-map.yaml (sem conflito)
- SEMPRE gere CLAUDE.md, AGENTS.md e README.md no novo produto
- SEMPRE registre o novo produto em product-map.yaml
- SEMPRE execute pnpm install e valide pnpm dev antes de fechar
- NUNCA gere telas ou logica de negocio — isso e trabalho dos builders
