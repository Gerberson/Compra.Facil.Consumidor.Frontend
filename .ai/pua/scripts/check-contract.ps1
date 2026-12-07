#requires -Version 7.0
<#
.SYNOPSIS
    Gate estrutural de contratos de API do PUA (PROTOCOL-DECISION-013).

.DESCRIPTION
    Valida que cada artefato canônico de contrato de API
    (.ai/docs/docs/artifacts/contratos/REQ-XXX/contratos-api.md) contém as seções
    obrigatórias definidas em .ai/templates/contrato-api.md.

    Contratos marcados como "NÃO APLICÁVEL" (demandas sem alteração de contrato)
    são ignorados.

    Saída: PASS/FAIL por arquivo; exit code 0 se todos passarem, 1 caso contrário.

.PARAMETER Path
    Arquivo ou diretório. Default: todos os contratos sob .ai/docs/docs/artifacts/contratos.

.PARAMETER LegacyThreshold
    Patamar de legado (default: automático — PROTOCOL-DECISION-019). O threshold
    efetivo é 0 quando não existe nenhum contrato com número >= 13 no repositório
    (repositório novo, que começa na REQ-001); caso contrário, é 13. Informar um
    valor explícito desativa a detecção automática.

.EXAMPLE
    pwsh scripts/check-contract.ps1
    pwsh scripts/check-contract.ps1 -Path .ai/docs/docs/artifacts/contratos/REQ-014/contratos-api.md
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $false)]
    [string]$Path,

    # Patamar de legado. -1 = automático (PROTOCOL-DECISION-019): 0 quando não
    # existe contrato com número >= 13 no repositório; 13 caso contrário.
    # Um valor explícito desativa a detecção automática.
    [Parameter(Mandatory = $false)]
    [int]$LegacyThreshold = -1,

    [Parameter(Mandatory = $false)]
    [switch]$IncludeLegacy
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
if (-not (Test-Path -LiteralPath (Join-Path $repoRoot '.ai'))) {
    $repoRoot = $PSScriptRoot
}

$requiredSections = @(
    '^## Identificação',
    '^## 1\. Convenções Globais',
    '^## 2\. Schemas de Request',
    '^## 3\. Schemas de Response',
    '^## 4\. Contratos por Endpoint',
    '^## 6\. Documentação OpenAPI',
    '^## 7\. Regras de Contrato',
    '^## Sincronização'
)

function Get-ContratosAlvo {
    param([string]$Caminho, [string]$Raiz)

    if ($Caminho) {
        $resolvido = if ([System.IO.Path]::IsPathRooted($Caminho)) { $Caminho } else { Join-Path $Raiz $Caminho }
        if (Test-Path -LiteralPath $resolvido -PathType Leaf) {
            return @((Resolve-Path -LiteralPath $resolvido).Path)
        }
        if (Test-Path -LiteralPath $resolvido -PathType Container) {
            return (Get-ChildItem -LiteralPath $resolvido -Recurse -Filter 'contratos-api.md' -File |
                ForEach-Object { $_.FullName })
        }
        throw "Caminho não encontrado: $Caminho"
    }

    $base = Join-Path $Raiz '.ai/docs/docs/artifacts/contratos'
    if (-not (Test-Path -LiteralPath $base)) {
        throw "Diretório de contratos não encontrado: $base"
    }

    return (Get-ChildItem -LiteralPath $base -Recurse -Filter 'contratos-api.md' -File |
        ForEach-Object { $_.FullName })
}

function Get-LegacyThresholdEfetivo {
    param([int]$Solicitado, [string]$Raiz)

    if ($Solicitado -ge 0) { return $Solicitado }

    $base = Join-Path $Raiz '.ai/docs/docs/artifacts/contratos'
    if (-not (Test-Path -LiteralPath $base)) { return 0 }

    $possuiPatamar = Get-ChildItem -LiteralPath $base -Recurse -Filter 'contratos-api.md' -File |
        Where-Object { $_.FullName -match 'REQ-(\d+)' -and [int]$Matches[1] -ge 13 } |
        Select-Object -First 1

    if ($possuiPatamar) { return 13 }
    return 0
}

$legacyThresholdEfetivo = Get-LegacyThresholdEfetivo -Solicitado $LegacyThreshold -Raiz $repoRoot

$arquivos = @(Get-ContratosAlvo -Caminho $Path -Raiz $repoRoot)
if ($arquivos.Count -eq 0) {
    Write-Output 'Nenhum contrato encontrado.'
    exit 0
}

$houveFalha = $false
$resultados = @()

foreach ($arquivo in $arquivos) {
    $relativo = [System.IO.Path]::GetRelativePath($repoRoot, $arquivo)

    if (-not $IncludeLegacy -and $relativo -match 'REQ-(\d+)') {
        $numero = [int]$Matches[1]
        if ($numero -lt $legacyThresholdEfetivo) {
            Write-Output "LEGADO $relativo (pré-padrão; não retro-migrado)"
            $resultados += [pscustomobject]@{ Arquivo = $relativo; Status = 'LEGADO'; Faltando = '' }
            continue
        }
    }

    $conteudo = Get-Content -LiteralPath $arquivo -Raw -Encoding utf8

    if ($conteudo -match '(?im)^\s*(>?\s*)?(##\s*)?Resultado:\s*N[ÃA]O APLIC[ÁA]VEL' -or
        $conteudo -match '(?im)N[ÃA]O APLIC[ÁA]VEL') {
        Write-Output "SKIP  $relativo (não aplicável)"
        $resultados += [pscustomobject]@{ Arquivo = $relativo; Status = 'SKIP'; Faltando = '' }
        continue
    }

    $faltando = @()
    foreach ($padrao in $requiredSections) {
        if (-not [regex]::IsMatch($conteudo, $padrao, [System.Text.RegularExpressions.RegexOptions]::Multiline)) {
            $faltando += $padrao.Replace('^', '').Replace('\.', '.')
        }
    }

    $temEndpoint = [regex]::IsMatch($conteudo, '^### CONTRACT-', [System.Text.RegularExpressions.RegexOptions]::Multiline)
    $temOperationId = [regex]::IsMatch($conteudo, 'operationId', [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
    $temErro = [regex]::IsMatch($conteudo, '(?i)(erro|400|401|403|404|409)')

    if (-not $temEndpoint) { $faltando += 'Seção 4 sem endpoints (### CONTRACT-...)' }
    if (-not $temOperationId) { $faltando += 'operationId ausente' }
    if (-not $temErro) { $faltando += 'formato/status de erro ausente' }

    if ($faltando.Count -gt 0) {
        $houveFalha = $true
        Write-Output "FAIL  $relativo"
        foreach ($f in $faltando) { Write-Output "        - $f" }
        $resultados += [pscustomobject]@{ Arquivo = $relativo; Status = 'FAIL'; Faltando = ($faltando -join '; ') }
    }
    else {
        Write-Output "PASS  $relativo"
        $resultados += [pscustomobject]@{ Arquivo = $relativo; Status = 'PASS'; Faltando = '' }
    }
}

Write-Output ''
Write-Output ("Resumo: {0} PASS, {1} FAIL, {2} SKIP, {3} LEGADO" -f `
    ($resultados | Where-Object Status -eq 'PASS').Count, `
    ($resultados | Where-Object Status -eq 'FAIL').Count, `
    ($resultados | Where-Object Status -eq 'SKIP').Count, `
    ($resultados | Where-Object Status -eq 'LEGADO').Count)

if ($houveFalha) { exit 1 }
exit 0


