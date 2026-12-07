#requires -Version 7.0
<#
.SYNOPSIS
    Gate "uma classe por arquivo" do PUA (PROTOCOL-DECISION-014).

.DESCRIPTION
    Verifica que cada arquivo .cs de src/ contém exatamente um tipo público de
    alto nível, e que o nome do arquivo é igual ao nome do tipo.

    Exceções:
      - Migrations do EF Core: arquivos em Migrations/ no padrão
        `<Timestamp>_<Name>.cs` são aceitos quando o arquivo contém apenas o
        tipo `<Name>`.
      - `*.Designer.cs` e `AppDbContextModelSnapshot.cs` são ignorados.
      - `GlobalUsings.cs` (sem tipo) é permitido.
      - Pasta bin/ e obj/ são ignoradas.

    Saída: PASS/FAIL por arquivo; exit 0 se todos passarem, 1 caso contrário.

.EXAMPLE
    pwsh scripts/check-type-file-match.ps1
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
if (-not (Test-Path -LiteralPath (Join-Path $repoRoot 'src'))) {
    Write-Output 'PASS - sem src/ neste projeto (nada a validar).'
    exit 0
}

$srcRoot = Join-Path $repoRoot 'src'
$raizBusca = if ($Path) { if ([System.IO.Path]::IsPathRooted($Path)) { $Path } else { Join-Path $repoRoot $Path } } else { $srcRoot }

function Get-TiposPublicos([string]$texto) {
    $decl = [regex]'(?m)^\s*(?:public|internal)(?:\s+(?:sealed|abstract|partial|static|readonly|unsafe|new|ref))*\s+(?<kind>record|class|interface|struct|enum)\s+(?<name>[A-Za-z_][A-Za-z0-9_]*)'
    return @($decl.Matches($texto) | ForEach-Object { $_.Groups['name'].Value })
}

$arquivos = Get-ChildItem -LiteralPath $raizBusca -Recurse -File -Filter *.cs |
    Where-Object { $_.FullName -notmatch '\\(bin|obj)\\' }

$falhas = @()
$checados = 0

foreach ($f in $arquivos) {
    $rel = [System.IO.Path]::GetRelativePath($repoRoot, $f.FullName).Replace('\', '/')
    $nomeBase = $f.BaseName

    if ($nomeBase -eq 'GlobalUsings') { continue }
    if ($f.Name -match '\.Designer\.cs$') { continue }
    if ($f.Name -eq 'AppDbContextModelSnapshot.cs') { continue }

    $checados++
    $texto = Get-Content -LiteralPath $f.FullName -Raw -Encoding utf8
    $tipos = @(Get-TiposPublicos $texto)
    $nomes = @($tipos | Select-Object -Unique)

    $emMigrations = $rel -match '/Migrations/'
    $ehMigrationTimestamp = $nomeBase -match '^\d{14}_(?<nome>.+)$'

    if ($emMigrations -and $ehMigrationTimestamp) {
        $nomeEsperado = $Matches['nome']
        if ($nomes.Count -eq 1 -and $nomes[0] -eq $nomeEsperado) { continue }
        $falhas += [pscustomobject]@{ Arquivo = $rel; Motivo = "migration deve conter somente o tipo '$nomeEsperado' (encontrados: $($nomes -join ', '))" }
        continue
    }

    if ($nomes.Count -eq 0) {
        $falhas += [pscustomobject]@{ Arquivo = $rel; Motivo = 'nenhum tipo público de alto nível encontrado' }
        continue
    }

    if ($nomes.Count -gt 1) {
        $falhas += [pscustomobject]@{ Arquivo = $rel; Motivo = "mais de um tipo no arquivo: $($nomes -join ', ')" }
        continue
    }

    if ($nomes[0] -ne $nomeBase) {
        $falhas += [pscustomobject]@{ Arquivo = $rel; Motivo = "tipo '$($nomes[0])' difere do nome do arquivo '$nomeBase'" }
    }
}

Write-Output "Arquivos .cs verificados: $checados"
if ($falhas.Count -eq 0) {
    Write-Output 'PASS - um tipo por arquivo, nomes consistentes.'
    exit 0
}

Write-Output "FAIL - $($falhas.Count) arquivo(s) fora do padrão:"
foreach ($falha in $falhas) {
    Write-Output "  - $($falha.Arquivo): $($falha.Motivo)"
}
exit 1

