#requires -Version 7.0
<#
.SYNOPSIS
    Executa todos os gates do PUA e consolida o resultado (PROTOCOL-DECISION-024).

.DESCRIPTION
    Os gates do framework eram, ate PROTOCOL-DECISION-024, documentacao: nenhum
    script ou pipeline de CI os invocava, o que tornava a verificacao dependente
    de o agente lembrar de executa-los.

    Este script executa sequencialmente todos os gates e devolve exit code != 0
    se qualquer um falhar, permitindo uso em pre-commit e CI.

    Gates:
      1. check-vault.ps1            - integridade estrutural do vault (.ai/)
      2. check-skill-catalog.ps1    - catalogo unico de Skills (INDEX.md canonico)
      3. check-demand-complete.ps1  - completude de demanda (secao 7.1)
      4. check-type-file-match.ps1  - um tipo publico por arquivo
      5. check-contract.ps1         - contrato canonico de API (se houver)
      6. check-coverage.ps1         - cobertura medida (se houver meta)

    Gates 4 e 5 sao condicionais: so executam quando existe o artefato
    correspondente. Se nao houver contrato de API em .ai/docs/artifacts/contratos/,
    o gate e considerado N/A (nao falha).

.EXAMPLE
    pwsh scripts/check-all.ps1

.EXAMPLE
    pwsh scripts/check-all.ps1 -SkipCoverage
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $false)]
    [switch]$SkipCoverage
)

$ErrorActionPreference = 'Continue'

# Localiza a raiz do repositorio (a pasta que contem .ai), subindo a partir do
# diretorio do script. Suporta o layout .ai/pua/scripts (PROTOCOL-DECISION-042).
$repoRoot = Split-Path -Parent $PSScriptRoot
while ($repoRoot -and -not (Test-Path -LiteralPath (Join-Path $repoRoot '.ai'))) {
    $pai = Split-Path -Parent $repoRoot
    if (-not $pai -or $pai -eq $repoRoot) { break }
    $repoRoot = $pai
}
$scriptDir = $PSScriptRoot
$aiRoot = Join-Path $repoRoot '.ai'

function Executar-Gate {
    param(
        [Parameter(Mandatory = $true)][string]$Nome,
        [Parameter(Mandatory = $true)][string]$Script,
        [Parameter(Mandatory = $false)][string[]]$Argumentos = @(),
        [Parameter(Mandatory = $true)][ValidateSet('OBRIGATORIO','CONDICIONAL')][string]$Tipo
    )

    Write-Host ''
    Write-Host ('=' * 78)
    Write-Host "GATE: $Nome  [$Tipo]"
    Write-Host ('=' * 78)

    $caminho = Join-Path $scriptDir $Script
    if (-not (Test-Path -LiteralPath $caminho)) {
        Write-Host "SKIP - script ausente: $Script"
        return [pscustomobject]@{ Nome = $Nome; Resultado = 'SKIP'; Detalhe = 'script ausente' }
    }

    $saida = & pwsh -NoProfile -File $caminho @Argumentos 2>&1
    $codigo = $LASTEXITCODE
    $saida | Where-Object { -not [string]::IsNullOrWhiteSpace($_) } | ForEach-Object { Write-Host ("  " + $_) }

    $resultado = if ($codigo -eq 0) { 'PASS' } else { 'FAIL' }
    return [pscustomobject]@{ Nome = $Nome; Resultado = $resultado; Detalhe = "exit $codigo" }
}

$resultados = @()

# 1. Integridade do vault (sempre)
$resultados += Executar-Gate -Nome 'Integridade do vault (.ai/)' -Script 'check-vault.ps1' -Tipo 'OBRIGATORIO'

$resultados += Executar-Gate -Nome 'Catalogo unico de Skills' -Script 'check-skill-catalog.ps1' -Tipo 'OBRIGATORIO'

# 2. Completude de demanda (sempre)
$resultados += Executar-Gate -Nome 'Completude de demanda (secao 7.1)' -Script 'check-demand-complete.ps1' -Tipo 'OBRIGATORIO'

# 3. Estrutura de arquivos (sempre - vale para todo src/)
$resultados += Executar-Gate -Nome 'Estrutura de arquivos (um tipo por arquivo)' -Script 'check-type-file-match.ps1' -Tipo 'OBRIGATORIO'

# 3.5 Integridade do runtime (sempre - eventos e fila)
$resultados += Executar-Gate -Nome 'Integridade do runtime (eventos e fila)' -Script 'check-runtime.ps1' -Tipo 'OBRIGATORIO'

# 3.6 Declaracao de origem dos derivados (sempre)
$resultados += Executar-Gate -Nome 'Origem dos documentos derivados' -Script 'check-derived-origin.ps1' -Tipo 'OBRIGATORIO'

# 3.7 Completude de Handoff de Skill (sempre)
$resultados += Executar-Gate -Nome 'Completude de Handoff de Skill' -Script 'check-handoff-completeness.ps1' -Tipo 'OBRIGATORIO'

# 3.8 Validade dos IDs de padrao (sempre)
$resultados += Executar-Gate -Nome 'Validade dos IDs de padrao' -Script 'check-pattern-ids.ps1' -Tipo 'OBRIGATORIO'

# 3.9 Referencias a templates (sempre)
$resultados += Executar-Gate -Nome 'Referencias a templates' -Script 'check-template-refs.ps1' -Tipo 'OBRIGATORIO'

# 3.10 Norma global indevida em derivado (sempre)
$resultados += Executar-Gate -Nome 'Norma global indevida em derivado' -Script 'check-derived-globals.ps1' -Tipo 'OBRIGATORIO'

# 4. Contrato de API (condicional - apenas se houver contrato em .ai/docs/artifacts/contratos/)
$contratosDir = Join-Path $aiRoot 'docs/artifacts/contratos'
$contratos = @()
if (Test-Path -LiteralPath $contratosDir) {
    $contratos = @(Get-ChildItem -LiteralPath $contratosDir -Recurse -File -Filter 'contratos-api.md' -ErrorAction SilentlyContinue)
}
if ($contratos.Count -eq 0) {
    Write-Output ''
    Write-Output ('=' * 78)
    Write-Output 'GATE: Contrato canonico de API  [CONDICIONAL]'
    Write-Output ('=' * 78)
    Write-Output 'N/A - nenhum contrato de API em .ai/docs/artifacts/contratos/'
    $resultados += [pscustomobject]@{ Nome = 'Contrato canonico de API'; Resultado = 'N/A'; Detalhe = 'sem contrato' }
} else {
    $falhas = 0
    foreach ($c in $contratos) {
        $r = Executar-Gate -Nome "Contrato: $($c.Directory.Name)" -Script 'check-contract.ps1' -Argumentos @('-Path', $c.FullName) -Tipo 'CONDICIONAL'
        $resultados += $r
        if ($r.Resultado -eq 'FAIL') { $falhas++ }
    }
}

# 5. Cobertura (condicional - apenas se houver artefato de medicao)
if ($SkipCoverage) {
    Write-Output ''
    Write-Output 'GATE: Cobertura medida  [CONDICIONAL] -> SKIP (flag -SkipCoverage)'
    $resultados += [pscustomobject]@{ Nome = 'Cobertura medida'; Resultado = 'SKIP'; Detalhe = 'flag -SkipCoverage' }
} else {
    $coverageDirs = @(Get-ChildItem -LiteralPath (Join-Path $aiRoot 'docs/artifacts/validacao') -Directory -Filter '*-coverage' -ErrorAction SilentlyContinue)
    if ($coverageDirs.Count -eq 0) {
        Write-Output ''
        Write-Output 'GATE: Cobertura medida  [CONDICIONAL]'
        Write-Output 'N/A - nenhum artefato de medicao em .ai/docs/artifacts/validacao/*-coverage'
        $resultados += [pscustomobject]@{ Nome = 'Cobertura medida'; Resultado = 'N/A'; Detalhe = 'sem artefato' }
    } else {
        foreach ($d in $coverageDirs) {
            $req = $d.Name -replace '-coverage$',''
            $resultados += Executar-Gate -Nome "Cobertura: $req" -Script 'check-coverage.ps1' -Argumentos @('-Path', $d.FullName) -Tipo 'CONDICIONAL'
        }
    }
}

Write-Output ''
Write-Output ('=' * 78)
Write-Output 'RESUMO DOS GATES'
Write-Output ('=' * 78)
$resultados | ForEach-Object {
    Write-Output ("  {0,-10} {1}" -f $_.Resultado, $_.Nome)
}

$falhas = @($resultados | Where-Object { $_.Resultado -eq 'FAIL' })
Write-Output ''
if ($falhas.Count -eq 0) {
    Write-Output 'RESULTADO GERAL: PASS'
    exit 0
}

Write-Output "RESULTADO GERAL: FAIL ($($falhas.Count) gate(s) com falha)"
exit 1



