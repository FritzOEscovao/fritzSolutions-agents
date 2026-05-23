# fritz-ui-lib — Biblioteca de Componentes Fritz

## Visao geral

A fritz-ui-lib e a biblioteca obrigatoria de componentes UI para todos os produtos Fritz.
Inspirada no modelo SAP Fiori, ela garante que qualquer app Fritz tenha aparencia, comportamento
e experiencia identicos nos elementos estruturais e comuns.

## Principios

1. **Obrigatoriedade** — Componentes shell sao obrigatorios, sem excecao
2. **Tokens, nao valores** — Toda estilizacao via CSS custom properties
3. **Dark mode nativo** — Todo componente funciona em light e dark
4. **Responsividade embutida** — Mobile, tablet e desktop sem config extra
5. **Acessibilidade basica** — ARIA labels, keyboard navigation, focus management
6. **Composicao sobre heranca** — Props para customizar, nao fork para alterar

## Onde vive

A fritz-ui-lib vive como um package compartilhado dentro de cada produto:

```
packages/
  fritz-ui-lib/
    src/
      shell/        Componentes de chrome (LOCKED)
      layout/       Layouts de pagina
      data/         Display de dados (tabelas, tiles, badges)
      forms/        Inputs e formularios
      feedback/     Toasts, modais, alerts
      nav/          Tabs, breadcrumbs, paginacao
      theme/        Tokens CSS, provider de tema
    index.ts        Re-export de todos os componentes
    package.json
```

## Hierarquia de componentes

```
FritzShell
  ├── FritzTopBar
  │     ├── Fritz Logo (locked)
  │     ├── Product Name
  │     └── User Area
  ├── FritzSidebar
  │     ├── Logo (locked)
  │     ├── Nav Items (customizavel)
  │     └── Config Section (locked position)
  └── Content Area
        ├── PageLayout
        │     ├── Page Title + Actions
        │     └── Page Content
        │           ├── FritzTile (dashboard)
        │           ├── FritzTable (listagem)
        │           ├── FritzForm (cadastro)
        │           └── [Domain Components]
        ├── FritzModal (overlay)
        ├── FritzDrawer (lateral)
        └── FritzToast (notificacao)
```

## Catalogo completo

### Shell (LOCKED — nao customizavel)

#### FritzLoader
Tela de carregamento padrao. Exibida durante boot do app.
```tsx
<FritzLoader />
```
- Logo Fritz centralizado (64x64)
- Spinner abaixo do logo
- Texto "Carregando..."
- Fullscreen, z-index maximo

#### FritzShell
Layout master. Wrapper de toda a aplicacao.
```tsx
<FritzShell sidebarItems={items}>
  <Routes />
</FritzShell>
```
- Controla sidebar + topbar + content area
- Gerencia estado de collapse da sidebar
- Aplica tema e tokens

#### FritzSidebar
Barra lateral de navegacao.
```tsx
<FritzSidebar
  items={[
    { icon: Home, label: "Dashboard", path: "/" },
    { icon: Users, label: "Clientes", path: "/clientes" },
  ]}
  activeItem="/clientes"
  collapsed={false}
  onToggle={() => {}}
/>
```
Props:
- `items`: array de { icon, label, path, badge? }
- `activeItem`: path ativo
- `collapsed`: boolean
- `onToggle`: callback de collapse

#### FritzTopBar
Barra superior.
```tsx
<FritzTopBar
  productName="FritzFinance"
  user={{ name: "Hamilton", avatar: "/avatar.jpg" }}
  onLogout={() => {}}
/>
```

#### FritzLogin
Tela de login padrao.
```tsx
<FritzLogin
  productName="FritzFinance"
  onSubmit={({ email, password }) => {}}
/>
```

### Layout

#### PageLayout
```tsx
<PageLayout
  title="Clientes"
  subtitle="Gerencie seus clientes"
  actions={<Button>Novo Cliente</Button>}
>
  {children}
</PageLayout>
```

#### PageSkeleton
```tsx
<PageSkeleton rows={5} cols={3} />
```

#### ErrorState
```tsx
<ErrorState message="Erro ao carregar dados" onRetry={() => refetch()} />
```

#### EmptyState
```tsx
<EmptyState
  title="Nenhum cliente encontrado"
  description="Adicione seu primeiro cliente para comecar."
  action={<Button>Adicionar</Button>}
/>
```

### Data Display

#### FritzTile
```tsx
<FritzTile
  title="Receitas"
  value="R$ 12.500,00"
  icon={DollarSign}
  trend={{ value: 12, direction: "up" }}
  onClick={() => navigate("/receitas")}
/>
```

#### FritzTable
```tsx
<FritzTable
  columns={[
    { key: "name", label: "Nome", sortable: true },
    { key: "email", label: "Email" },
    { key: "status", label: "Status", render: (v) => <FritzBadge label={v} /> },
  ]}
  data={clientes}
  paginated
  pageSize={20}
  onRowClick={(row) => navigate(`/clientes/${row.id}`)}
/>
```

#### FritzBadge
```tsx
<FritzBadge label="Ativo" variant="success" />
<FritzBadge label="Pendente" variant="warning" />
<FritzBadge label="Cancelado" variant="error" />
```

### Forms

#### FritzForm (Zod-integrated)
```tsx
<FritzForm
  schema={createClienteSchema}
  defaultValues={{ name: "", email: "" }}
  onSubmit={(data) => api.post("/clientes", data)}
>
  <FritzInput label="Nome" name="name" />
  <FritzInput label="Email" name="email" type="email" />
  <FritzSelect label="Tipo" name="type" options={typeOptions} />
  <FritzCombobox label="Cidade" name="city" options={cities} searchable />
  <FritzDatePicker label="Data de nascimento" name="birthDate" />
</FritzForm>
```

#### FritzCombobox (resolve o problema de combos inconsistentes)
```tsx
<FritzCombobox
  label="Banco"
  name="bankId"
  options={banks}
  searchable
  placeholder="Selecione ou busque..."
/>
```
- Dropdown com busca integrada
- Keyboard navigation (setas, enter, escape)
- Estilo identico entre todos os produtos
- Dark mode automatico

### Feedback

#### FritzToast
```tsx
toast.success("Cliente criado com sucesso")
toast.error("Erro ao salvar")
toast.warning("Conexao instavel")
toast.info("Sincronizando dados...")
```

#### FritzModal
```tsx
<FritzModal
  title="Detalhes do Cliente"
  open={isOpen}
  onClose={() => setIsOpen(false)}
  size="md"  // sm | md | lg
>
  {content}
</FritzModal>
```

#### FritzConfirm
```tsx
<FritzConfirm
  title="Excluir cliente?"
  message="Esta acao nao pode ser desfeita."
  onConfirm={() => deleteCliente(id)}
  onCancel={() => {}}
/>
```

## Como adicionar a fritz-ui-lib a um produto

1. Criar `packages/fritz-ui-lib/` no produto (ou copiar do template)
2. Adicionar ao `pnpm-workspace.yaml`
3. Importar no `apps/web/`:
   ```typescript
   import { FritzShell, FritzTile, FritzTable } from '@fritz/ui-lib'
   ```
4. Aplicar theme provider no root:
   ```tsx
   import { FritzThemeProvider } from '@fritz/ui-lib'

   function App() {
     return (
       <FritzThemeProvider product="fritz-finance">
         <FritzShell sidebarItems={items}>
           <Routes />
         </FritzShell>
       </FritzThemeProvider>
     )
   }
   ```

## Versionamento

- fritz-ui-lib segue semver dentro do repo agentesFritzSolutions
- Major: breaking changes em componentes shell
- Minor: novos componentes ou props
- Patch: bugfixes visuais

## Roadmap

- v1.0: Shell + Layout + Tiles + Table + Form basics + Toast + Modal
- v1.1: Combobox, DatePicker, FileUpload, Drawer
- v1.2: Chart, Stepper, Breadcrumb
- v2.0: Component library como npm package independente
