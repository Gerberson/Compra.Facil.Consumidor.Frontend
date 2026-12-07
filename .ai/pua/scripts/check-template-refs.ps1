#requires -Version 7.0
<#
.SYNOPSIS
    Gate de referencia a templates (PROTOCOL-DECISION-038).

.DESCRIPTION
    O framework diz "use o template X" em varios documentos normativos. Este gate
    verifica que:

      1. Todo template referenciado em documento normativo existe em
         .ai/templates/ (ou e um arquivo de plans/).
      2. Nao ha referencia a template inexistente (ponteiro morto).

    Isso e diferente de "template<->documento semantico", que daria falso positivo
    (Gap 1). Aqui so verificamos que a **referencia** aponta para um arquivo real.

.EXAMPLE
    pwsh scripts/check-template-refs.ps1
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $false)]
    [string]$Path
)

$ErrorActionPreference = 'Stop'

# Localiza a raiz do repositorio (a pasta que contem .ai), subindo a partir do
# diretorio do script. Suporta o layout .ai/pua/scripts (PROTOCOL-DECISION-042).
$repoRoot = Split-Path -Parent $PSScriptRoot
while ($repoRoot -and -not (Test-Path -LiteralPath (Join-Path $repoRoot '.ai'))) {
    $pai = Split-Path -Parent $repoRoot
    if (-not $pai -or $pai -eq $repoRoot) { break }
    $repoRoot = $pai
}
if (-not (Test-Path -LiteralPath (Join-Path $repoRoot '.ai'))) { $repoRoot = $PSScriptRoot }

$aiRoot = Join-Path $repoRoot '.ai'
$raiz = if ($Path) { if ([System.IO.Path]::IsPathRooted($Path)) { $Path } else { Join-Path $repoRoot $Path } } else { $aiRoot }

Write-Output 'Gate de referencia a templates (PROTOCOL-DECISION-038)'
Write-Output "Raiz: $raiz"
Write-Output ''

$falhas = @()
$referencias = 0

# Templates existentes (templates/ + pua/templates/plano-demanda*.md)
$templatesExistentes = @()
foreach ($d in @('pua/templates')) {
    $dir = Join-Path $aiRoot $d
    if (Test-Path -LiteralPath $dir) {
        $templatesExistentes += @(Get-ChildItem -LiteralPath $dir -File -Filter '*.md' | ForEach-Object { $_.Name })
    }
}

$arquivos = @(Get-ChildItem -LiteralPath $raiz -Recurse -File -Filter '*.md' |
    Where-Object { $_.FullName -notmatch '\\.obsidian\\' -and $_.FullName -notmatch '\\references\\' })

foreach ($arquivo in $arquivos) {
    $linhas = Get-Content -LiteralPath $arquivo.FullName -Encoding utf8

    foreach ($l in $linhas) {
        # Captura referencias a templates: "templates/X.md" ou "pua/templates/plano-demanda*.md"
        # PROTOCOL-DECISION-042: so planos-template (pua/templates/plano-demanda*.md) e
        # templates/ sao templates. plans/REQ-XXX.md e artefato, nao template.
        if ($l -match '(?<p>(?:templates/[A-Za-z0-9_-]+\.md|pua/templates/plano-demanda[A-Za-z0-9_-]*\.md))') {
            $ref = $Matches['p']
            $nome = [System.IO.Path]::GetFileName($ref)

            # Placeholders (REQ-XXX, REQ-{{...}}, <REQ>, {{...}}) nao sao referencias
            # reais - sao variaveis de template.
            if ($nome -match '(?i)REQ[-_]?X+|REQ-\{\{|\{\{|<[A-Z_]+>' -or $ref -match '\{\{') { continue }

            $referencias++
            if ($templatesExistentes -notcontains $nome) {
                $falhas += [pscustomobject]@{ Arquivo = $arquivo.Name; Referencia = $ref; Motivo = "template referenciado nao existe: $ref" }
            }
        }
    }
}

Write-Output "Referencias a templates encontradas: $referencias"

if ($falhas.Count -eq 0) {
    Write-Output 'PASS - toda referencia a template aponta para um arquivo existente.'
    exit 0
}

Write-Output "FAIL - $($falhas.Count) referencia(s) morta(s):"
foreach ($f in $falhas) {
    Write-Output "  - $($f.Arquivo): $($f.Motivo)"
}
exit 1






