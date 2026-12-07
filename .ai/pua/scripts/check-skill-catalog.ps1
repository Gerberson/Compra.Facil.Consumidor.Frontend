<#
.SYNOPSIS
    Gate de catálogo único de Skills (PROTOCOL-DECISION-043).

.DESCRIPTION
    Problema que este gate resolve: o catálogo de Skills existia em três fontes
    (skills/INDEX.md, framework/runbook.md e agents/catalogo-agentes.md) e já
    havia divergido (9 listadas vs 12 na pasta).

    Regras verificadas (ARQ-002 / CA-001):

      1. Toda pasta `.ai/pua/skills/<skill>/` (exceto `_template`) possui SKILL.md.
      2. Toda Skill da pasta aparece em `.ai/pua/skills/INDEX.md`
         (link `[[pua/skills/<skill>/SKILL|...]]` ou menção ao nome da pasta).
      3. Toda entrada do INDEX aponta para uma Skill existente na pasta.

    O INDEX e o catalogo unico. Derivados (runbook, catalogo-agentes) podem
    listar, mas devem citar o INDEX como fonte canonica.

.EXAMPLE
    pwsh .ai/pua/scripts/check-skill-catalog.ps1
#>
[CmdletBinding()]
param(
    [string]$Path
)

$ErrorActionPreference = 'Stop'

# Repo root: sobe ate achar um diretorio contendo .ai (layout .ai/pua/scripts).
$repoRoot = Split-Path -Parent $PSScriptRoot
while ($repoRoot -and -not (Test-Path -LiteralPath (Join-Path $repoRoot '.ai'))) {
    $pai = Split-Path -Parent $repoRoot
    if (-not $pai -or $pai -eq $repoRoot) { break }
    $repoRoot = $pai
}
if (-not (Test-Path -LiteralPath (Join-Path $repoRoot '.ai'))) { $repoRoot = $PSScriptRoot }

$skillsRoot = if ($Path) {
    if ([System.IO.Path]::IsPathRooted($Path)) { $Path } else { Join-Path $repoRoot $Path }
} else {
    Join-Path $repoRoot '.ai/pua/skills'
}

$indexArquivo = Join-Path $skillsRoot 'INDEX.md'

Write-Output 'Gate de catalogo unico de Skills (PROTOCOL-DECISION-043)'
Write-Output "Raiz: $skillsRoot"
Write-Output ''

$falhas = @()

if (-not (Test-Path -LiteralPath $indexArquivo)) {
    Write-Output "FAIL - INDEX.md ausente em $skillsRoot"
    exit 1
}

$indexTexto = Get-Content -LiteralPath $indexArquivo -Raw -Encoding utf8

# 1-2. Skills existentes devem estar catalogadas.
$pastas = @(Get-ChildItem -LiteralPath $skillsRoot -Directory |
    Where-Object { $_.Name -notlike '_*' })

foreach ($pasta in $pastas) {
    $skillMd = Join-Path $pasta.FullName 'SKILL.md'
    if (-not (Test-Path -LiteralPath $skillMd)) {
        $falhas += [pscustomobject]@{ Alvo = $pasta.Name; Motivo = 'pasta de Skill sem SKILL.md' }
        continue
    }
    $link = "pua/skills/$($pasta.Name)/SKILL"
    $mencionada = ($indexTexto -match [regex]::Escape($link)) -or
                  ($indexTexto -match [regex]::Escape($pasta.Name))
    if (-not $mencionada) {
        $falhas += [pscustomobject]@{ Alvo = $pasta.Name; Motivo = 'Skill ausente do catalogo (skills/INDEX.md)' }
    }
}

# 3. Entradas do INDEX devem apontar para Skills existentes.
$links = @([regex]::Matches($indexTexto, '\[\[pua/skills/(?<n>[a-z0-9-]+)/SKILL') | ForEach-Object { $_.Groups['n'].Value })
foreach ($nome in ($links | Select-Object -Unique)) {
    if ($nome -eq '_template') { continue }
    if (-not (Test-Path -LiteralPath (Join-Path $skillsRoot $nome))) {
        $falhas += [pscustomobject]@{ Alvo = $nome; Motivo = 'entrada do INDEX aponta para Skill inexistente' }
    }
}

Write-Output "Skills na pasta:    $($pastas.Count)"
Write-Output "Entradas no INDEX:  $(@($links | Select-Object -Unique).Count)"
Write-Output ''

if ($falhas.Count -eq 0) {
    Write-Output 'PASS - catalogo unico de Skills integro (INDEX.md = fonte canonica).'
    exit 0
}

Write-Output "FAIL - $($falhas.Count) problema(s) no catalogo de Skills:"
foreach ($f in $falhas) {
    Write-Output "  - $($f.Alvo): $($f.Motivo)"
}
exit 1
