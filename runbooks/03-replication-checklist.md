# Checklist de Replicacao

Use esta lista antes de considerar um app derivado pronto para evolucao.

## Fundacao
- [ ] Template original permaneceu sem alteracoes
- [ ] Novo app foi criado em pasta propria

## Identidade
- [ ] Shell Fritz preservado (sidebar, loader, top bar)
- [ ] Logo Fritz presente e posicionado corretamente
- [ ] Tela de carregamento segue padrao Fritz
- [ ] Navegacao base coerente e funcional
- [ ] fritz-ui-lib usada para componentes padrao

## Stack
- [ ] React 19 + Vite + TypeScript no frontend
- [ ] Fastify 5 (ou ausente se nao aplicavel) no backend
- [ ] Banco conforme product-map.yaml (PostgreSQL, SQLite, ou filesystem)
- [ ] Zod para validacao em packages/shared
- [ ] Tailwind v4 + shadcn/ui para estilizacao
- [ ] Biome para linting
- [ ] Vitest para testes

## Codigo
- [ ] Nome, dominio e textos especificos substituidos
- [ ] Backend segue route → service → repository
- [ ] Schemas Zod compartilhados em packages/shared
- [ ] Sem ETL, jobs, ou integracoes temporarias na fundacao
- [ ] Componentes de dominio isolados no app derivado
- [ ] Sem imports circulares
- [ ] TypeScript strict sem any desnecessario

## Documentacao
- [ ] CLAUDE.md do produto criado e completo
- [ ] README.md com instrucoes de setup
- [ ] Produto registrado em meta/product-map.yaml
- [ ] Handoff markdown explicando heranca e customizacoes
