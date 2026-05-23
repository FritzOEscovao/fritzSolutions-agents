# Locked UI Chrome

Elementos visuais e estruturais que sao imutaveis entre produtos Fritz.
Nenhum agente ou produto derivado pode alterar estes elementos sem aprovacao explicita.

## Elementos bloqueados

### 1. App Loader
- Tela de carregamento com logo Fritz centralizado
- Animacao de loading padrao (spinner ou pulse)
- Fundo: background token do tema
- Texto: "Carregando..." em pt-BR
- Nenhum produto pode substituir esta tela por splash screen customizada

### 2. Shell sidebar
- Posicao: esquerda fixa
- Largura: 240px / 64px
- Conteudo: icone Fritz no topo, itens de navegacao, configuracoes no bottom
- Comportamento de collapse: preservado entre produtos
- Estilo: conforme DESIGN_SYSTEM.md

### 3. Top bar
- Logo Fritz a esquerda
- Nome do produto ao centro ou a direita do logo
- Area de usuario a direita
- Altura fixa: 56px

### 4. Layout grid
- Sidebar + Content Area como estrutura primaria
- Content Area com padding e max-width padrao
- Nao substituir por layout alternativo (full-bleed, multi-column lateral, etc.)

### 5. Identidade Fritz
- Logo Fritz: sempre presente no shell
- Favicon: icone Fritz padrao
- Title pattern: "[Produto] — Fritz Solutions"

## O que pode variar

- Nome do produto na top bar
- Itens do menu lateral (modulos do dominio)
- Icones dos modulos (Lucide React)
- Cor accent do produto
- Conteudo da content area (100% livre)
- Dashboards, tabelas, forms, modais dentro da content area

## Como validar aderencia

Checklist para todo agente que toque em UI:
- [ ] Loader Fritz esta intacto e funcional
- [ ] Sidebar segue o padrao de largura e comportamento
- [ ] Top bar tem logo Fritz + nome do produto
- [ ] Layout e sidebar + content, nao alternativo
- [ ] Favicon e title seguem o padrao Fritz
- [ ] Nenhum componente de dominio invade o shell
