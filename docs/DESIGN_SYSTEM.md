# Design System Fritz

Contrato visual que todos os produtos Fritz devem seguir.

## Stack visual

- **CSS Framework:** Tailwind CSS v4
- **Component Library:** shadcn/ui
- **Icons:** Lucide React
- **Fonts:** Inter (UI), JetBrains Mono (code/data)

## Paleta de cores

### Core (imutavel entre produtos)

| Token | Light | Dark | Uso |
|-------|-------|------|-----|
| background | white | zinc-950 | Fundo principal |
| foreground | zinc-950 | zinc-50 | Texto principal |
| card | white | zinc-900 | Cards e paineis |
| border | zinc-200 | zinc-800 | Bordas e divisores |
| muted | zinc-100 | zinc-800 | Fundos secundarios |
| muted-foreground | zinc-500 | zinc-400 | Texto secundario |

### Accent (customizavel por produto)

Cada produto define sua cor de destaque. Exemplos:
- FritzFinance: emerald
- FritzLeilao: amber
- FritzLibrary: blue
- FritzTablePainter: violet

O accent so aparece em: botoes primarios, links ativos, indicadores de selecao, badges de status.

## Layout

### Shell (imutavel)

```
┌─────────────────────────────────────────────┐
│  Fritz Logo    [produto]          [usuario]  │
├──────────┬──────────────────────────────────┤
│          │                                   │
│ Sidebar  │        Content Area               │
│          │                                   │
│ - Home   │   ┌─────────┐ ┌─────────┐       │
│ - Mod 1  │   │  Tile 1 │ │  Tile 2 │       │
│ - Mod 2  │   └─────────┘ └─────────┘       │
│ - Mod 3  │                                   │
│ - Config │   ┌─────────┐ ┌─────────┐       │
│          │   │  Tile 3 │ │  Tile 4 │       │
│          │   └─────────┘ └─────────┘       │
│          │                                   │
├──────────┴──────────────────────────────────┤
│  Status bar                                  │
└─────────────────────────────────────────────┘
```

### Sidebar
- Largura fixa: 240px expandida, 64px collapsed
- Icone + label por item
- Secoes: navegacao principal, configuracoes (bottom)
- Comportamento: collapse em mobile, toggle via botao

### Content Area
- Padding: 24px (desktop), 16px (mobile)
- Max-width: 1280px para conteudo textual
- Full-width para tabelas e dashboards

### Tiles (dashboard)
- Grid responsivo: 1 col (mobile), 2 col (tablet), 3-4 col (desktop)
- Border radius: 8px
- Shadow: sm em light, none em dark
- Hover: elevacao sutil

## Componentes padrao

### Tabelas
- Header sticky
- Linhas alternadas em zebra sutil
- Acoes por linha no final (icones, nao texto)
- Paginacao no footer
- Ordenacao por coluna (click no header)

### Forms
- Labels acima do input
- Validacao inline (Zod) com mensagem abaixo do campo
- Botao primario (accent) a direita, cancelar a esquerda
- Loading state no botao durante submit

### Modais
- Overlay semi-transparente
- Max-width: 480px para forms, 640px para detalhes
- Close via X, Escape, e click no overlay
- Foco preso dentro do modal

### Toasts
- Posicao: top-right
- Tipos: success (green), error (red), warning (amber), info (blue)
- Auto-dismiss: 5s para success/info, persistente para error

## Responsividade

| Breakpoint | Nome | Comportamento |
|------------|------|---------------|
| < 640px | mobile | Sidebar oculta, grid 1 col, padding 16px |
| 640-1024px | tablet | Sidebar collapsed, grid 2 col |
| > 1024px | desktop | Sidebar expandida, grid 3-4 col |

## Dark mode

- Respeitar `prefers-color-scheme` do sistema
- Toggle manual disponivel em configuracoes
- Todos os componentes devem ter variante dark
- Nunca usar cores hardcoded — sempre tokens
