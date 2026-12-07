#requires -Version 7.0
<#
.SYNOPSIS
    Gate de declaracao de origem dos documentos derivados (PROTOCOL-DECISION-033).

.DESCRIPTION
    Um documento derivado (canonicidade secao 4) nao pode criar regra nova: ele
    resume, exemplifica ou aponta para o seu canonico de origem. Sem uma
    declaracao explicita, um derivado pode divergir do canonico sem que nada
    detecte.

    Este gate exige que todo documento derivado:
      1. declare `derivado_de: <caminho-do-canonico>` no frontmatter;
      2. aponte para um documento que EXISTE e e declarado na canonicidade.

    Problema que este gate resolve: sem a declaracao, nao ha como saber de qual
    canonico um derivado depende, e portanto nao ha como detectar deriva.

    NOTA: este gate nao detecta regra nova escrita dentro de um derivado que ja
    declara a origem. Detectar isso exigiria comparacao semantica, que produz
    falso positivo (ver PROTOCOL-DECISION-033, limite registrado).

.EXAMPLE
    pwsh scripts/check-derived-origin.ps1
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
$canonicidadePath = Join-Path $aiRoot 'pua/protocol/canonicidade.md'

function Get-ValorFrontmatter([string]$arquivo, [string]$chave) {
    $conteudo = Get-Content -LiteralPath $arquivo -Raw -Encoding utf8
    if ($conteudo -notmatch '(?s)^---\s*\r?\n(.*?)\r?\n---') { return $null }
    $fm = $Matches[1]
    if ($fm -match "(?mi)^\s*${chave}\s*:\s*(?<v>.+?)\s*$") { return $Matches['v'].Trim() }
    return $null
}

Write-Output 'Gate de declaracao de origem dos derivados (PROTOCOL-DECISION-033)'

if (-not (Test-Path -LiteralPath $canonicidadePath)) {
    Write-Output 'FAIL - .ai/pua/protocol/canonicidade.md nao encontrado.'
    exit 1
}

$can = Get-Content -LiteralPath $canonicidadePath -Raw -Encoding utf8

# Documentos declarados como derivados na secao 4 da canonicidade.
$secao4 = [regex]::Match($can, '(?s)# 4\. Documentos derivados.*?(?=\n# 5\.)')
if (-not $secao4.Success) {
    Write-Output 'FAIL - secao 4 (Documentos derivados) nao encontrada na canonicidade.'
    exit 1
}

# Somente a tabela principal da secao 4. A subsecao 4.1 (visao geral e indice)
# nao contem derivados com canonico de origem unico.
$tabelaPrincipal = ($secao4.Value -split '(?m)^###\s+4\.1')[0]
$derivados = @([regex]::Matches($tabelaPrincipal, '(?m)^\|\s*`(?<p>(?:protocol|agents|skills|framework)/[^`]+)`') |
    ForEach-Object { $_.Groups['p'].Value } | Sort-Object -Unique)

# Documentos declarados como canonicos na secao 3.
$secao3 = [regex]::Match($can, '(?s)# 3\. Documentos canônicos.*?(?=\n# 4\.)')
$canonicos = @([regex]::Matches($secao3.Value, '`(?<p>(?:protocol|agents|skills|framework)/[^`]+)`') |
    ForEach-Object { $_.Groups['p'].Value } | Sort-Object -Unique)

Write-Output "Derivados declarados: $($derivados.Count) | Canonicos declarados: $($canonicos.Count)"
Write-Output ''

$falhas = @()
$verificados = 0

foreach ($d in $derivados) {
    $arquivo = Join-Path $aiRoot ($d -replace '/', [System.IO.Path]::DirectorySeparatorChar)
    if (-not $arquivo.EndsWith('.md')) { $arquivo = $arquivo + '.md' }

    if (-not (Test-Path -LiteralPath $arquivo)) {
        # ja reportado pelo gate de canonicidade (O7)
        continue
    }

    $verificados++
    $origem = Get-ValorFrontmatter -arquivo $arquivo -chave 'derivado_de'

    if ([string]::IsNullOrWhiteSpace($origem)) {
        $falhas += [pscustomobject]@{ Documento = $d; Motivo = "frontmatter sem 'derivado_de:' - declara de qual canonico este derivado depende" }
        continue
    }

    if ($origem -notmatch '\.md$') { $origem = $origem + '.md' }
    if (-not (Test-Path -LiteralPath (Join-Path $aiRoot ($origem -replace '/', [System.IO.Path]::DirectorySeparatorChar)))) {
        $falhas += [pscustomobject]@{ Documento = $d; Motivo = "derivado_de aponta para documento inexistente: $origem" }
        continue
    }

    if ($canonicos -notcontains $origem) {
        $falhas += [pscustomobject]@{ Documento = $d; Motivo = "derivado_de aponta para documento que nao e canonico declarado: $origem" }
    }
}

Write-Output "Derivados verificados: $verificados"

if ($falhas.Count -eq 0) {
    Write-Output 'PASS - todo derivado declara a origem e aponta para um canonico valido.'
    exit 0
}

Write-Output "FAIL - $($falhas.Count) problema(s):"
foreach ($f in $falhas) {
    Write-Output "  - $($f.Documento): $($f.Motivo)"
}
exit 1



