#requires -Version 7.0
<#
.SYNOPSIS
    Gate de completude de demanda do PUA (PROTOCOL-DECISION-024).

.DESCRIPTION
    Verifica que cada demanda declarada CONCLUIDA em .ai/docs/plans/ possui TODOS os
    artefatos obrigatorios da definicao de Pronto (protocol/protocolo.md secao 7.1):

      1. Relatorio final            .ai/docs/plans/REQ-XXX-relatorio.md
      2. Eventos da demanda         .ai/docs/runtime/events/REQ-XXX.md
      3. Fila da demanda            .ai/docs/runtime/queue/REQ-XXX-queue.md
      4. Handoffs da demanda        .ai/docs/handoffs/REQ-XXX/
      5. Relatorio de validacao     .ai/docs/artifacts/validacao/REQ-XXX-validacao.md
      6. Conhecimento promovido     .ai/docs/artifacts/projeto/KNW-XXX.md (por req_origem)
      7. Contrato de API (se houver) .ai/docs/artifacts/contratos/REQ-XXX/contratos-api.md

    Problema que este gate resolve: uma demanda pode declarar status CONCLUIDA
    sem produzir nenhum desses artefatos (o caso REQ-017 e a referencia). O gate
    check-vault.ps1 valida a ESTRUTURA do vault (frontmatter, wikilinks, tags), nao
    a COMPLETUDE de uma demanda - por isso nao detectava a ausencia.

    Demandas declaradas como externas (status EXTERNO no frontmatter) sao ignoradas.

    Saida: PASS/FAIL por demanda; exit 0 se todos passarem, 1 caso contrario.

.EXAMPLE
    pwsh scripts/check-demand-complete.ps1

.EXAMPLE
    pwsh scripts/check-demand-complete.ps1 -Path .ai/docs/plans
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
$plansRoot = if ($Path) {
    if ([System.IO.Path]::IsPathRooted($Path)) { $Path } else { Join-Path $repoRoot $Path }
} else {
    Join-Path $aiRoot 'docs/plans'
}

function Get-Frontmatter([string]$arquivo) {
    $conteudo = Get-Content -LiteralPath $arquivo -Raw -Encoding utf8
    if ($conteudo -notmatch '(?s)^---\s*\r?\n(.*?)\r?\n---') { return $null }
    return $Matches[1]
}

function Get-ValorFrontmatter([string]$frontmatter, [string]$chave) {
    if ($null -eq $frontmatter) { return $null }
    if ($frontmatter -match "(?mi)^\s*${chave}\s*:\s*(?<v>.+?)\s*$") { return $Matches['v'].Trim() }
    return $null
}

Write-Output "Gate de completude de demanda (PROTOCOL-DECISION-024)"
Write-Output "Raiz dos planos: $plansRoot"
Write-Output ''

$planos = @(Get-ChildItem -LiteralPath $plansRoot -File -Filter 'REQ-*.md' -ErrorAction SilentlyContinue |
    Where-Object { $_.BaseName -notmatch '-relatorio$' })

if ($planos.Count -eq 0) {
    Write-Output 'Nenhuma demanda encontrada - PASS (vazio).'
    exit 0
}

$falhas = @()
$conferidas = 0
$ignoradas = 0

foreach ($plano in $planos) {
    $req = $plano.BaseName
    $fm = Get-Frontmatter $plano.FullName
    $status = Get-ValorFrontmatter $fm 'status'

    if ($null -eq $status) {
        # Plano sem frontmatter: nao e possivel determinar completude.
        $falhas += [pscustomobject]@{ Demanda = $req; Artefato = 'frontmatter'; Motivo = "plano sem frontmatter - status indeterminado" }
        continue
    }

    if ($status -notmatch '^(?i)CONCLUIDA$') {
        $ignoradas++
        Write-Output "  - $req : status '$status' (nao concluida - gate nao aplica)"
        continue
    }

    $conferidas++
    $exigidos = @(
        @{ Rotulo = 'relatorio final';      Caminho = Join-Path $aiRoot "docs/plans/$req-relatorio.md" },
        @{ Rotulo = 'eventos da demanda';   Caminho = Join-Path $aiRoot "docs/runtime/events/$req.md" },
        @{ Rotulo = 'fila da demanda';      Caminho = Join-Path $aiRoot "docs/runtime/queue/$req-queue.md" },
        @{ Rotulo = 'handoffs da demanda';  Caminho = Join-Path $aiRoot "docs/handoffs/$req" },
        @{ Rotulo = 'relatorio de validacao'; Caminho = Join-Path $aiRoot "docs/artifacts/validacao/$req-validacao.md" }
    )

    foreach ($ex in $exigidos) {
        if (-not (Test-Path -LiteralPath $ex.Caminho)) {
            $falhas += [pscustomobject]@{ Demanda = $req; Artefato = $ex.Rotulo; Motivo = "ausente: $([System.IO.Path]::GetRelativePath($repoRoot, $ex.Caminho))" }
        }
    }

    # Conhecimento promovido: pode ser a nota KNW-<REQ> ou qualquer nota cujo
    # frontmatter declare req_origem: REQ-XXX.
    $projetoRoot = Join-Path $aiRoot 'docs/artifacts/projeto'
    $knwDaDemanda = @()
    if (Test-Path -LiteralPath $projetoRoot) {
        $knwDaDemanda = @(Get-ChildItem -LiteralPath $projetoRoot -File -Filter 'KNW-*.md' | Where-Object {
            $fmKnw = Get-Frontmatter $_.FullName
            $origem = Get-ValorFrontmatter $fmKnw 'req_origem'
            $origem -eq $req
        })
    }
    if ($knwDaDemanda.Count -eq 0) {
        $falhas += [pscustomobject]@{ Demanda = $req; Artefato = 'conhecimento promovido'; Motivo = "nenhuma nota KNW-* com 'req_origem: $req' em .ai/docs/artifacts/projeto/" }
    }

    # Contrato de API: exigido quando a demanda expoe API. Heuristica conservadora:
    # a demanda e considerada "com API" quando o plano menciona operacoes HTTP
    # (operationId, rota /api/, Minimal API, endpoint) ou quando ja existe uma
    # pasta de contratos para a demanda.
    $contratoDir = Join-Path $aiRoot "docs/artifacts/contratos/$req"
    $contratoFile = Join-Path $contratoDir 'contratos-api.md'
    $temContrato = Test-Path -LiteralPath $contratoFile
    $planoTexto = Get-Content -LiteralPath $plano.FullName -Raw -Encoding utf8
    $mencionaApi = ($planoTexto -match '(?i)(operationId|/api/|Minimal API|endpoint|contrato de API|contratos-api)')
    $temPastaContrato = Test-Path -LiteralPath $contratoDir

    if (-not $temContrato -and ($mencionaApi -or $temPastaContrato)) {
        $falhas += [pscustomobject]@{ Demanda = $req; Artefato = 'contrato de API'; Motivo = "demanda com API sem .ai/docs/artifacts/contratos/$req/contratos-api.md" }
    }
}

Write-Output ''
Write-Output "Demandas concluidas verificadas: $conferidas"
Write-Output "Demandas nao concluidas (ignoradas): $ignoradas"

if ($falhas.Count -eq 0) {
    Write-Output 'PASS - toda demanda concluida possui os artefatos obrigatorios (secao 7.1).'
    exit 0
}

Write-Output "FAIL - $($falhas.Count) lacuna(s) de completude:"
foreach ($falha in $falhas) {
    Write-Output "  - $($falha.Demanda) [$($falha.Artefato)]: $($falha.Motivo)"
}
exit 1


