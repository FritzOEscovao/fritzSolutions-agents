<#
.SYNOPSIS
    Cria um novo produto Fritz a partir do template.

.DESCRIPTION
    Gera a estrutura de pastas, configura arquivos base,
    e registra o produto no product-map.yaml.

.PARAMETER Name
    Nome do novo produto (ex: FritzClinic).

.PARAMETER TargetPath
    Caminho onde o produto sera criado.

.PARAMETER Database
    Tipo de banco: postgresql, sqlite, ou filesystem. Default: postgresql.

.PARAMETER Packaging
    Tipo de packaging: web-only, tauri, ou electron. Default: web-only.

.PARAMETER PortApi
    Porta da API. Default: auto-detectada.

.PARAMETER PortWeb
    Porta do frontend. Default: auto-detectada.

.EXAMPLE
    .\New-FritzProduct.ps1 -Name "FritzClinic" -TargetPath "C:\Products" -Database "sqlite"
#>

param(
    [Parameter(Mandatory = $true)]
    [string]$Name,

    [Parameter(Mandatory = $true)]
    [string]$TargetPath,

    [string]$Database = "postgresql",

    [string]$Packaging = "web-only",

    [int]$PortApi = 0,

    [int]$PortWeb = 0
)

$ErrorActionPreference = "Stop"
$agentsRoot = Split-Path -Parent (Split-Path -Parent $PSCommandPath)
$productPath = Join-Path $TargetPath $Name

if (Test-Path $productPath) {
    Write-Error "Product already exists: $productPath"
    exit 1
}

# Auto-detect ports if not specified
if ($PortApi -eq 0) {
    $PortApi = 3100 + (Get-Random -Minimum 5 -Maximum 99)
}
if ($PortWeb -eq 0) {
    $PortWeb = 5100 + (Get-Random -Minimum 73 -Maximum 199)
}

Write-Host "Creating Fritz product: $Name" -ForegroundColor Cyan
Write-Host "  Path: $productPath" -ForegroundColor Gray
Write-Host "  Database: $Database" -ForegroundColor Gray
Write-Host "  Packaging: $Packaging" -ForegroundColor Gray
Write-Host "  API port: $PortApi" -ForegroundColor Gray
Write-Host "  Web port: $PortWeb" -ForegroundColor Gray

# Create directory structure
$dirs = @(
    "apps\api\src\db\schema",
    "apps\api\src\db\queries",
    "apps\api\src\db\migrations",
    "apps\api\src\routes",
    "apps\api\src\services",
    "apps\api\src\plugins",
    "apps\api\src\types",
    "apps\api\src\__tests__",
    "apps\web\src\components",
    "apps\web\src\features",
    "apps\web\src\hooks",
    "apps\web\src\lib",
    "apps\web\src\config",
    "packages\shared\src\schemas",
    "docs"
)

foreach ($dir in $dirs) {
    New-Item -ItemType Directory -Path (Join-Path $productPath $dir) -Force | Out-Null
}
Write-Host "  Directory structure created" -ForegroundColor Green

# Determine backend stack string
$backendStack = switch ($Database) {
    "postgresql" { "Fastify 5 + Drizzle + PostgreSQL 16" }
    "sqlite" { "Fastify 5 + better-sqlite3" }
    "filesystem" { "No backend (File System Access API)" }
}

# Generate CLAUDE.md from template
$claudeTemplate = Get-Content (Join-Path $agentsRoot "templates\product\CLAUDE.md.template") -Raw
$claudeContent = $claudeTemplate `
    -replace '\{\{PRODUCT_NAME\}\}', $Name `
    -replace '\{\{BACKEND_STACK\}\}', $backendStack
$claudeContent | Out-File -FilePath (Join-Path $productPath "CLAUDE.md") -Encoding utf8
Write-Host "  Generated CLAUDE.md" -ForegroundColor Green

# Generate AGENTS.md from template
$agentsTemplate = Get-Content (Join-Path $agentsRoot "templates\product\AGENTS.md.template") -Raw
$agentsContent = $agentsTemplate `
    -replace '\{\{PRODUCT_NAME\}\}', $Name `
    -replace '\{\{STACK_DESCRIPTION\}\}', "React 19 + Vite + TypeScript frontend. $backendStack backend."
$agentsContent | Out-File -FilePath (Join-Path $productPath "AGENTS.md") -Encoding utf8
Write-Host "  Generated AGENTS.md" -ForegroundColor Green

# Generate README.md from template
$readmeTemplate = Get-Content (Join-Path $agentsRoot "templates\product\README.md.template") -Raw
$readmeContent = $readmeTemplate `
    -replace '\{\{PRODUCT_NAME\}\}', $Name `
    -replace '\{\{PRODUCT_DESCRIPTION\}\}', "Produto Fritz — $Name." `
    -replace '\{\{BACKEND_STACK\}\}', $backendStack `
    -replace '\{\{PORT_API\}\}', $PortApi `
    -replace '\{\{PORT_WEB\}\}', $PortWeb
$readmeContent | Out-File -FilePath (Join-Path $productPath "README.md") -Encoding utf8
Write-Host "  Generated README.md" -ForegroundColor Green

# Generate root package.json
$packageJson = @"
{
  "name": "$($Name.ToLower())",
  "private": true,
  "packageManager": "pnpm@10.0.0",
  "scripts": {
    "dev": "concurrently \"pnpm dev:api\" \"pnpm dev:web\"",
    "dev:api": "cd apps/api && pnpm dev",
    "dev:web": "cd apps/web && pnpm dev",
    "build": "pnpm build:shared && pnpm build:api && pnpm build:web",
    "build:shared": "cd packages/shared && pnpm build",
    "build:api": "cd apps/api && pnpm build",
    "build:web": "cd apps/web && pnpm build",
    "test": "vitest run",
    "lint": "biome check .",
    "typecheck": "tsc --noEmit"
  }
}
"@
$packageJson | Out-File -FilePath (Join-Path $productPath "package.json") -Encoding utf8
Write-Host "  Generated package.json" -ForegroundColor Green

# Generate pnpm-workspace.yaml
$workspace = @"
packages:
  - 'apps/*'
  - 'packages/*'
"@
$workspace | Out-File -FilePath (Join-Path $productPath "pnpm-workspace.yaml") -Encoding utf8
Write-Host "  Generated pnpm-workspace.yaml" -ForegroundColor Green

# Generate tsconfig.base.json
$tsconfig = @"
{
  "compilerOptions": {
    "target": "ES2022",
    "module": "ESNext",
    "moduleResolution": "bundler",
    "strict": true,
    "esModuleInterop": true,
    "skipLibCheck": true,
    "forceConsistentCasingInFileNames": true,
    "resolveJsonModule": true,
    "declaration": true,
    "declarationMap": true,
    "sourceMap": true
  }
}
"@
$tsconfig | Out-File -FilePath (Join-Path $productPath "tsconfig.base.json") -Encoding utf8
Write-Host "  Generated tsconfig.base.json" -ForegroundColor Green

# Generate biome.json
$biome = @"
{
  "`$schema": "https://biomejs.dev/schemas/1.9.4/schema.json",
  "organizeImports": { "enabled": true },
  "linter": {
    "enabled": true,
    "rules": { "recommended": true }
  },
  "formatter": {
    "enabled": true,
    "indentStyle": "space",
    "indentWidth": 2
  }
}
"@
$biome | Out-File -FilePath (Join-Path $productPath "biome.json") -Encoding utf8
Write-Host "  Generated biome.json" -ForegroundColor Green

# Generate .gitignore
$gitignore = @"
node_modules/
dist/
.env
.env.local
*.log
.DS_Store
Thumbs.db
*.sqlite
*.sqlite-journal
"@
$gitignore | Out-File -FilePath (Join-Path $productPath ".gitignore") -Encoding utf8
Write-Host "  Generated .gitignore" -ForegroundColor Green

# Install agents into the new product
Write-Host ""
Write-Host "Installing agents..." -ForegroundColor Cyan
$installScript = Join-Path $agentsRoot "scripts\Install-Agents.ps1"
& $installScript -TargetPath $productPath

Write-Host ""
Write-Host "Product '$Name' created successfully at: $productPath" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "  1. cd $productPath" -ForegroundColor Yellow
Write-Host "  2. git init && git add -A && git commit -m 'feat: scaffold $Name from Fritz template'" -ForegroundColor Yellow
Write-Host "  3. Register in meta/product-map.yaml" -ForegroundColor Yellow
Write-Host "  4. Run fritz-product-planner to define domain entities" -ForegroundColor Yellow
