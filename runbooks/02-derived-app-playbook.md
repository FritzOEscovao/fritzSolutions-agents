# Playbook para Criar um App Derivado

Use este fluxo quando for criar um novo sistema Fritz.

## Passo 1. Ler a fundacao antes de customizar

Leia:
- `runbooks/00-product-context.md`
- `runbooks/01-foundation-rules.md`
- `runbooks/04-customization-boundaries.md`
- `docs/DESIGN_SYSTEM.md`
- `docs/LOCKED_UI_CHROME.md`

## Passo 2. Planejar com fritz-product-planner

- Definir dominio, entidades, modulos, fluxos
- Gerar ERD Mermaid
- Documentar o que herda vs. o que e novo

## Passo 3. Validar com fritz-architect

- Confirmar escolha de banco (PostgreSQL vs SQLite)
- Confirmar packaging (web-only vs Tauri vs Electron)
- Produzir ADR se houver desvio da stack padrao

## Passo 4. Gerar com fritz-scaffolder

- Copiar template para Products/[NovoProduto]/
- Configurar nomes, ports, scripts
- Gerar schemas e estrutura de pastas
- Instalar dependencias e validar dev server

## Passo 5. Construir com builders

- fritz-backend-builder: routes, services, repositories, migrations
- fritz-frontend-builder: paginas, componentes, integracao API

## Passo 6. Validar com reviewers

- fritz-reviewer: separacao de camadas, aderencia a fundacao
- fritz-db-analyst: normalizacao, indices, performance

## Passo 7. Distribuir com fritz-release-ops

- Configurar build pipeline
- Gerar instalador (se desktop)
- Configurar CI/CD

## Checklist final

- [ ] Produto registrado em meta/product-map.yaml
- [ ] CLAUDE.md e README.md criados no produto
- [ ] Shell Fritz intacto (loader, sidebar, top bar)
- [ ] Fundacao nao foi alterada
- [ ] pnpm dev funciona
- [ ] Testes passam
