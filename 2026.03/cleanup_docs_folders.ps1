$ErrorActionPreference = 'Stop'

$docsRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$keepDirectories = @('docs_assets', 'javascripts', 'stylesheets')
$keepFiles = @(
    'index.md',
    'index.es.md',
    'index.en.md',
    (Split-Path -Leaf $MyInvocation.MyCommand.Path)
)
$confirmDelete = $false

foreach ($arg in $args) {
    $value = [string]$arg
    if ($value -match '^(?i)-confirm(?::\$(true|false))?$') {
        if ($Matches[1]) {
            $confirmDelete = ($Matches[1].ToLower() -eq 'true')
        } else {
            $confirmDelete = $true
        }
    }
}

$targetDirectories = Get-ChildItem -Path $docsRoot -Directory -Force |
    Where-Object { $keepDirectories -notcontains $_.Name }

$targetFiles = Get-ChildItem -Path $docsRoot -File -Force |
    Where-Object { $keepFiles -notcontains $_.Name }

if (-not $targetDirectories -and -not $targetFiles) {
    Write-Host 'No hay elementos para eliminar.' -ForegroundColor Yellow
    exit 0
}

Write-Host 'Carpetas protegidas:' -ForegroundColor Cyan
$keepDirectories | ForEach-Object { Write-Host " - $_" }

Write-Host ''
Write-Host 'Ficheros protegidos:' -ForegroundColor Cyan
$keepFiles | ForEach-Object { Write-Host " - $_" }

if ($targetDirectories) {
    Write-Host ''
    Write-Host 'Carpetas que se eliminarian:' -ForegroundColor Yellow
    $targetDirectories | ForEach-Object { Write-Host " - $($_.FullName)" }
}

if ($targetFiles) {
    Write-Host ''
    Write-Host 'Ficheros que se eliminarian:' -ForegroundColor Yellow
    $targetFiles | ForEach-Object { Write-Host " - $($_.FullName)" }
}

if (-not $confirmDelete) {
    Write-Host ''
    Write-Host 'Vista previa completada. Ejecuta con -Confirm para borrar de verdad.' -ForegroundColor Green
    exit 0
}

foreach ($target in $targetDirectories) {
    Remove-Item -LiteralPath $target.FullName -Recurse -Force
    Write-Host "Eliminada: $($target.FullName)" -ForegroundColor Red
}

foreach ($target in $targetFiles) {
    Remove-Item -LiteralPath $target.FullName -Force
    Write-Host "Eliminado: $($target.FullName)" -ForegroundColor Red
}

Write-Host ''
Write-Host 'Limpieza terminada.' -ForegroundColor Green
