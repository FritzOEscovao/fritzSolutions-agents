# agentesFritzSolutions

Pacote de agentes, skills, runbooks e contratos para a plataforma Fritz.

## O que e este repositorio

Este repositorio contem a infraestrutura de agentes AI que opera sobre qualquer produto Fritz.
Ele e independente dos repositorios de produto e deve ser clonado/instalado como submodulo ou
pasta adjacente em qualquer ambiente de desenvolvimento Fritz.

## Estrutura

```
agentesFritzSolutions/
  .claude/skills/       9 agentes + 2 skills de roteamento
  meta/                 Registros canonicos (produtos, agentes, politicas)
  docs/                 Contratos tecnicos transversais
  runbooks/             Playbooks operacionais para agentes
  templates/product/    Templates para gerar novos produtos
  scripts/              Automacoes de instalacao e validacao
```

## Como usar

### 1. Clonar ao lado de um produto Fritz

```
projeto/
  agentesFritzSolutions/   <-- este repo
  MeuProdutoFritz/          <-- repo do produto
```

### 2. Instalar agentes no produto

```powershell
powershell -File agentesFritzSolutions/scripts/Install-Agents.ps1 -TargetPath ./MeuProdutoFritz
```

Isso copia os skills e cria symlinks para runbooks e docs no produto-alvo.

### 3. Criar um produto novo a partir do template

```powershell
powershell -File agentesFritzSolutions/scripts/New-FritzProduct.ps1 -Name "FritzClinic" -TargetPath ../Products
```

## Agentes disponiveis

| Camada | Agente | Papel |
|--------|--------|-------|
| 0 | fritz-orchestrator | Orquestrador e roteador de demandas |
| 1 | fritz-product-planner | Planejamento de produto e dominio |
| 1 | fritz-architect | Decisoes de arquitetura e stack |
| 2 | fritz-scaffolder | Geracao de apps derivados |
| 2 | fritz-frontend-builder | Construcao de UI React |
| 2 | fritz-backend-builder | Construcao de API Fastify |
| 3 | fritz-reviewer | Auditoria de codigo e arquitetura |
| 3 | fritz-db-analyst | Modelagem e otimizacao de banco |
| 3 | fritz-ui-guardian | Guardiao do shell, sidebar, login e chrome |
| 3 | fritz-theme-enforcer | Enforcement de tokens, cores e dark mode |
| 2 | fritz-component-librarian | Catalogo e evolucao da fritz-ui-lib |
| 4 | fritz-release-ops | Build, packaging e distribuicao |

## Versionamento

- `v1.x` — Fundacao inicial, agentes core
- Tags seguem semver: `v1.0.0`, `v1.1.0`, etc.
- Cada produto referencia a versao do pacote de agentes no seu CLAUDE.md

## Licenca

Proprietario — Fritz Solutions.
