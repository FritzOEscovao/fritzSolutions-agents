# Contexto de Produto

Este runbook define o que todo agente precisa saber sobre um produto Fritz antes de iniciar trabalho.

## Informacoes obrigatorias

Antes de iniciar qualquer tarefa, o agente deve conhecer:

1. **Nome do produto** — identificador unico no portfolio
2. **Status** — active, paused, ou deprecated
3. **Tipo** — product, tenant-variant, ou devtool
4. **Dominio** — area de negocio que o produto atende
5. **Database** — PostgreSQL 16, SQLite, ou filesystem
6. **Packaging** — web-only, Tauri, ou Electron
7. **Ports** — API e web (sem conflito entre produtos)
8. **Baseline** — produto base (se tenant-variant)

## Onde encontrar

- `meta/product-map.yaml` — registro canonico de todos os produtos
- `CLAUDE.md` do produto — regras especificas
- `AGENTS.md` do produto — instrucoes para agentes

## Validacao

Antes de prosseguir, confirmar:
- [ ] Produto existe em product-map.yaml
- [ ] Status e `active` (nao paused ou deprecated)
- [ ] Stack do produto e compativel com a demanda
- [ ] Ports nao conflitam com outros produtos em execucao
