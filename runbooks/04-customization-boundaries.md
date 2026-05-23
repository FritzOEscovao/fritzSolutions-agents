# Limites de Customizacao

Este documento define o que pode e o que nao pode ser customizado por apps derivados.

## Pode customizar

- Nome do produto
- Modulos de negocio
- Menu de features do produto
- Modelos de dados especificos
- Rotas e endpoints de dominio
- Textos, icones e metricas ligados ao produto
- Dashboards internos do dominio (dentro da content area)
- Cor accent do produto (definida em fritz-ui-lib theme config)

## Nao pode customizar sem aprovacao explicita

- Identidade Fritz como marca principal
- Conceito da barra lateral (estrutura e comportamento)
- Conceito de tiles na experiencia principal
- Arquitetura-base de shell e layout
- Stack principal (React, Fastify, TypeScript, Zod)
- Padrao de fundacao congelada
- Componentes core da fritz-ui-lib
- Login screen layout e branding Fritz

## Deve sair da fundacao e ir para o app derivado

- Integracoes externas do dominio
- Automacoes de negocio
- ETL, scraping, importadores e sincronizadores especificos
- Workflows internos de uma operacao particular
- Entidades que nao facam sentido para outros apps Fritz

## Quando abrir proposta de evolucao da fundacao

Abra proposta quando a mudanca:
- reduzir duplicacao entre multiplos apps
- melhorar extensibilidade sem acoplar dominio
- reforcar consistencia visual ou estrutural
- resolver limitacao repetida em diferentes produtos
- adicionar componente reutilizavel a fritz-ui-lib
