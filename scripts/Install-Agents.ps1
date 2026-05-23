<#
.SYNOPSIS
    Instala o pacote de agentes Fritz em um produto-alvo.

.DESCRIPTION
    Copia skills, cria referencias para docs e runbooks,
    e valida que o produto esta configurado corretamente.

.PARAMETER TargetPath
    Caminho para o diretorio raiz do produto Fritz.

.EXAMPLE
    .\Install-Agents.ps1 -TargetPath "C:\Products\FritzClinic"
#>

param(
    [Parameter(Mandatory = $true)]
    [string]$TargetPath
)

$ErrorActionPreference = "Stop"
$agentsRoot = Split-Path -Parent (Split-Path -Parent $PSCommandPath)

if (-not (Test-Path $TargetPath)) {
    Write-Error "Target path does not exist: $TargetPath"
    exit 1
}

Write-Host "Installing Fritz agents into: $TargetPath" -ForegroundColor Cyan

# Create .claude/skills if not exists
$skillsTarget = Join-Path $TargetPath ".claude\skills"
if (-not (Test-Path $skillsTarget)) {
    New-Item -ItemType Directory -Path $skillsTarget -Force | Out-Null
    Write-Host "  Created .claude/skills/" -ForegroundColor Green
}

# Copy all skills
$skillsSource = Join-Path $agentsRoot ".claude\skills"
$skillFiles = Get-ChildItem -Path $skillsSource -Filter "*.md"
foreach ($skill in $skillFiles) {
    Copy-Item -Path $skill.FullName -Destination $skillsTarget -Force
    Write-Host "  Copied skill: $($skill.Name)" -ForegroundColor Green
}

# Copy settings.json if not exists
$settingsSource = Join-Path $agentsRoot ".claude\settings.json"
$settingsTarget = Join-Path $TargetPath ".claude\settings.json"
if (-not (Test-Path $settingsTarget)) {
    Copy-Item -Path $settingsSource -Destination $settingsTarget -Force
    Write-Host "  Copied settings.json" -ForegroundColor Green
} else {
    Write-Host "  Skipped settings.json (already exists)" -ForegroundColor Yellow
}

# Create docs symlink or copy
$docsTarget = Join-Path $TargetPath "docs\agents"
if (-not (Test-Path $docsTarget)) {
    New-Item -ItemType Directory -Path $docsTarget -Force | Out-Null
}
$docsSource = Join-Path $agentsRoot "docs"
$docFiles = Get-ChildItem -Path $docsSource -Filter "*.md"
foreach ($doc in $docFiles) {
    Copy-Item -Path $doc.FullName -Destination $docsTarget -Force
    Write-Host "  Copied doc: $($doc.Name)" -ForegroundColor Green
}

# Copy meta files
$metaTarget = Join-Path $TargetPath "meta"
if (-not (Test-Path $metaTarget)) {
    New-Item -ItemType Directory -Path $metaTarget -Force | Out-Null
}
$metaSource = Join-Path $agentsRoot "meta"
$metaFiles = Get-ChildItem -Path $metaSource -Filter "*.yaml"
foreach ($meta in $metaFiles) {
    Copy-Item -Path $meta.FullName -Destination $metaTarget -Force
    Write-Host "  Copied meta: $($meta.Name)" -ForegroundColor Green
}

# Validate product has CLAUDE.md
$claudeMd = Join-Path $TargetPath "CLAUDE.md"
if (-not (Test-Path $claudeMd)) {
    Write-Host "  WARNING: Product has no CLAUDE.md — consider running New-FritzProduct.ps1" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Agent installation complete." -ForegroundColor Cyan
Write-Host "Skills installed: $($skillFiles.Count)" -ForegroundColor Green
Write-Host "Docs installed: $($docFiles.Count)" -ForegroundColor Green
Write-Host "Meta files installed: $($metaFiles.Count)" -ForegroundColor Green
