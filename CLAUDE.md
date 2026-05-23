# agentesFritzSolutions

## Stack summary
- Pacote de agentes AI para a plataforma Fritz Solutions.
- Contem skills Claude Code, runbooks operacionais, contratos tecnicos e templates de produto.
- Nao contem codigo executavel — apenas instrucoes, contratos e automacoes de scaffolding.

## Architecture overview
- Este repositorio e o ponto canonico de verdade para agentes, politicas e workflows Fritz.
- Produtos Fritz referenciam este pacote via path relativo ou submodulo git.
- Todos os CLAUDE.md e AGENTS.md de produtos derivados apontam para artefatos deste repositorio.

## Critical NEVER/ALWAYS rules
- ALWAYS trate este repositorio como infraestrutura — nunca adicione logica de produto aqui.
- ALWAYS mantenha meta/product-map.yaml atualizado quando um novo produto for criado.
- ALWAYS mantenha meta/agent-registry.yaml atualizado quando um agente for adicionado ou removido.
- NEVER adicione node_modules, dist, ou artefatos de build neste repositorio.
- NEVER duplique instrucoes de agente entre skills e runbooks — skills sao executaveis, runbooks sao referencia.

## Reference table
- Product registry: `meta/product-map.yaml`
- Agent registry: `meta/agent-registry.yaml`
- Policy rules: `meta/policy-rules.yaml`
- Startup order: `docs/STARTUP_ORDER.md`
- Engineering workflow: `docs/ENGINEERING_WORKFLOW.md`
- Design system: `docs/DESIGN_SYSTEM.md`
- Locked UI chrome: `docs/LOCKED_UI_CHROME.md`
