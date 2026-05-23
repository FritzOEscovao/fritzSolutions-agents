# Checklist de Integracao de Entregas

Use esta lista quando varios agentes tiverem produzido entregas paralelas.

## Escopo e Ownership

- [ ] Cada arquivo alterado tem um responsavel claro
- [ ] Nao houve edicao indevida fora do workstream combinado
- [ ] A fundacao permaneceu intacta
- [ ] Mudancas transversais foram registradas como proposta

## Consistencia Tecnica

- [ ] Nomes de modulos, entidades e rotas estao consistentes entre entregas
- [ ] Contratos Zod compartilhados nao divergem entre frontend e backend
- [ ] Dependencias entre workstreams foram reconciliadas
- [ ] Nao existem duplicacoes conflitantes
- [ ] fritz-ui-lib usada consistentemente

## Consistencia Documental

- [ ] Cada agente deixou handoff preenchido
- [ ] Brief, handoff e entrega final contam a mesma historia
- [ ] Decisoes abertas estao explicitadas
- [ ] README reflete o estado atual

## Validacao

- [ ] pnpm install funciona
- [ ] pnpm dev inicia sem erros
- [ ] pnpm test passa
- [ ] pnpm biome check passa
- [ ] TypeScript compila sem erros

## Pronto para Fechar

- [ ] product-map.yaml atualizado
- [ ] Arquivos finais nos caminhos esperados
- [ ] Nenhum item critico ficou apenas em conversa
- [ ] A integracao pode ser retomada por outro agente sem contexto oral
