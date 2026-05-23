<#
.SYNOPSIS
    Valida que um produto Fritz esta aderente aos padroes.

.DESCRIPTION
    Executa checklist automatizado de replicacao, verifica
    arquivos obrigatorios, configuracoes e convencoes.

.PARAMETER ProductPath
    Caminho para o diretorio raiz do produto Fritz.

.EXAMPLE
    .\Validate-Product.ps1 -ProductPath "C:\Products\FritzClinic"
#>

param(
    [Parameter(Mandatory = $true)]
    [string]$ProductPath
)

$ErrorActionPreference = "Continue"
$passed = 0
$failed = 0
$warnings = 0

function Test-Check {
    param([string]$Name, [bool]$Condition)
    if ($Condition) {
        Write-Host "  PASS  $Name" -ForegroundColor Green
        $script:passed++
    } else {
        Write-Host "  FAIL  $Name" -ForegroundColor Red
        $script:failed++
    }
}

function Test-Warn {
    param([string]$Name, [bool]$Condition)
    if ($Condition) {
        Write-Host "  PASS  $Name" -ForegroundColor Green
        $script:passed++
    } else {
        Write-Host "  WARN  $Name" -ForegroundColor Yellow
        $script:warnings++
    }
}

Write-Host "Validating Fritz product: $ProductPath" -ForegroundColor Cyan
Write-Host ""

# Required files
Write-Host "Required Files:" -ForegroundColor White
Test-Check "CLAUDE.md exists" (Test-Path (Join-Path $ProductPath "CLAUDE.md"))
Test-Check "README.md exists" (Test-Path (Join-Path $ProductPath "README.md"))
Test-Check "package.json exists" (Test-Path (Join-Path $ProductPath "package.json"))
Test-Check "tsconfig.base.json exists" (Test-Path (Join-Path $ProductPath "tsconfig.base.json"))
Test-Check "biome.json exists" (Test-Path (Join-Path $ProductPath "biome.json"))
Test-Check ".gitignore exists" (Test-Path (Join-Path $ProductPath ".gitignore"))
Test-Check "pnpm-workspace.yaml exists" (Test-Path (Join-Path $ProductPath "pnpm-workspace.yaml"))

Write-Host ""
Write-Host "Directory Structure:" -ForegroundColor White
Test-Check "apps/ exists" (Test-Path (Join-Path $ProductPath "apps"))
Test-Check "apps/web/ exists" (Test-Path (Join-Path $ProductPath "apps\web"))
Test-Warn "apps/api/ exists" (Test-Path (Join-Path $ProductPath "apps\api"))
Test-Check "packages/ exists" (Test-Path (Join-Path $ProductPath "packages"))
Test-Warn "packages/shared/ exists" (Test-Path (Join-Path $ProductPath "packages\shared"))
Test-Warn "docs/ exists" (Test-Path (Join-Path $ProductPath "docs"))

Write-Host ""
Write-Host "Agent Infrastructure:" -ForegroundColor White
Test-Warn ".claude/skills/ exists" (Test-Path (Join-Path $ProductPath ".claude\skills"))
Test-Warn "AGENTS.md exists" (Test-Path (Join-Path $ProductPath "AGENTS.md"))

Write-Host ""
Write-Host "Code Conventions:" -ForegroundColor White

# Check if node_modules excluded from git
$gitignoreContent = ""
$gitignorePath = Join-Path $ProductPath ".gitignore"
if (Test-Path $gitignorePath) {
    $gitignoreContent = Get-Content $gitignorePath -Raw
}
Test-Check ".gitignore excludes node_modules" ($gitignoreContent -match "node_modules")
Test-Check ".gitignore excludes .env" ($gitignoreContent -match "\.env")

# Check package.json for pnpm
$packageJsonPath = Join-Path $ProductPath "package.json"
if (Test-Path $packageJsonPath) {
    $packageContent = Get-Content $packageJsonPath -Raw
    Test-Check "Uses pnpm as package manager" ($packageContent -match "pnpm")
    Test-Warn "Has dev script" ($packageContent -match '"dev"')
    Test-Warn "Has test script" ($packageContent -match '"test"')
    Test-Warn "Has lint script" ($packageContent -match '"lint"')
}

Write-Host ""
Write-Host "================================================" -ForegroundColor Cyan
Write-Host "Results: $passed passed, $failed failed, $warnings warnings" -ForegroundColor $(if ($failed -gt 0) { "Red" } elseif ($warnings -gt 0) { "Yellow" } else { "Green" })

if ($failed -gt 0) {
    Write-Host "Product is NOT compliant with Fritz standards." -ForegroundColor Red
    exit 1
} elseif ($warnings -gt 0) {
    Write-Host "Product is compliant with warnings." -ForegroundColor Yellow
    exit 0
} else {
    Write-Host "Product is fully compliant." -ForegroundColor Green
    exit 0
}
