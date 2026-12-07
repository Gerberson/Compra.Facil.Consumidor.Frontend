#requires -Version 7.0
<#
.SYNOPSIS
    Gate de integridade do runtime do PUA (PROTOCOL-DECISION-034).

.DESCRIPTION
    Valida tres coisas que nenhum gate cobria:

    1. Schema de evento - cada evento deve ter os campos exigidos por
       protocol/eventos.md secao 2 (Timestamp, Tipo, Origem, Destino, Ciclo,
       Tentativa, Estado anterior, Estado atual, Referencias, Resumo,
       Evidencias, Proxima acao). O ID do evento e o proprio heading
       "## EVT-XXX" e o REQ consta no frontmatter do arquivo, por isso nao
       sao exigidos como campos dentro do bloco.

    2. Schema da fila - cada arquivo de fila deve ter as colunas declaradas por
       runtime/queue/README-queue.md. A ultima coluna pode ser PROXIMA_ACAO
       (schema canonico) ou RESPONSABILIDADE (variante registrada para
       demandas com todas as requests concluidas).

    3. Tipo de evento - todo "Tipo:" usado deve pertencer ao enum canonico de
       runtime/events/README-events.md.

    Problema que este gate resolve: o runtime era documentacao pura. Um evento
    sem Evidencias ou uma fila com colunas erradas passava sem nenhum gate.

.EXAMPLE
    pwsh scripts/check-runtime.ps1

.EXAMPLE
    pwsh scripts/check-runtime.ps1 -Path .ai/runtime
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

$runtimeRoot = if ($Path) {
    if ([System.IO.Path]::IsPathRooted($Path)) { $Path } else { Join-Path $repoRoot $Path }
} else {
    Join-Path $repoRoot '.ai/docs/runtime'
}

# Mapa de acentuacao para base, construido por codepoint (independe do encoding).
$mapaAcentos = @{}
$pares = @(
    @(0x00E1, 'a'), @(0x00E0, 'a'), @(0x00E3, 'a'), @(0x00E2, 'a'), @(0x00E4, 'a'),
    @(0x00E9, 'e'), @(0x00E8, 'e'), @(0x00EA, 'e'), @(0x00EB, 'e'),
    @(0x00ED, 'i'), @(0x00EC, 'i'), @(0x00EE, 'i'), @(0x00EF, 'i'),
    @(0x00F3, 'o'), @(0x00F2, 'o'), @(0x00F5, 'o'), @(0x00F4, 'o'), @(0x00F6, 'o'),
    @(0x00FA, 'u'), @(0x00F9, 'u'), @(0x00FB, 'u'), @(0x00FC, 'u'),
    @(0x00E7, 'c'), @(0x00F1, 'n'),
    @(0x00C1, 'A'), @(0x00C0, 'A'), @(0x00C3, 'A'), @(0x00C2, 'A'), @(0x00C4, 'A'),
    @(0x00C9, 'E'), @(0x00C8, 'E'), @(0x00CA, 'E'), @(0x00CB, 'E'),
    @(0x00CD, 'I'), @(0x00CC, 'I'), @(0x00CE, 'I'), @(0x00CF, 'I'),
    @(0x00D3, 'O'), @(0x00D2, 'O'), @(0x00D5, 'O'), @(0x00D4, 'O'), @(0x00D6, 'O'),
    @(0x00DA, 'U'), @(0x00D9, 'U'), @(0x00DB, 'U'), @(0x00DC, 'U'),
    @(0x00C7, 'C'), @(0x00D1, 'N')
)
foreach ($par in $pares) { $mapaAcentos[[string][char]$par[0]] = $par[1] }

function Remove-Acentos([string]$texto) {
    if ($null -eq $texto) { return '' }
    $sb = [System.Text.StringBuilder]::new($texto.Length)
    foreach ($c in $texto.ToCharArray()) {
        $ch = [string]$c
        if ($mapaAcentos.ContainsKey($ch)) { [void]$sb.Append($mapaAcentos[$ch]) } else { [void]$sb.Append($ch) }
    }
    return $sb.ToString()
}

function Get-EnumEventos {
    $readme = Join-Path $repoRoot '.ai/docs/runtime/events/README-events.md'
    if (-not (Test-Path -LiteralPath $readme)) { return @() }
    $linhas = Get-Content -LiteralPath $readme -Encoding utf8
    $tipos = @()
    $inEnum = $false
    foreach ($l in $linhas) {
        if ($l -match '^##\s+Tipos de evento') { $inEnum = $true; continue }
        if ($inEnum -and $l -match '^##\s+') { break }
        if ($inEnum -and $l -match '^- `([A-Z][A-Z_]+)`') { $tipos += $Matches[1] }
    }
    return $tipos
}

Write-Output 'Gate de integridade do runtime (PROTOCOL-DECISION-034)'
Write-Output "Raiz: $runtimeRoot"
Write-Output ''

$falhas = @()
$eventosVerificados = 0
$filasVerificadas = 0

$camposObrigatorios = @(
    'Timestamp', 'Tipo', 'Origem', 'Destino',
    'Ciclo', 'Tentativa', 'Estado anterior', 'Estado atual',
    'Referencias', 'Resumo', 'Evidencias', 'Proxima acao'
)

$enumTipos = @(Get-EnumEventos)
Write-Output "Tipos no enum canonico: $($enumTipos.Count)"

# ---------------------------------------------------------------- 1. Eventos ---
$eventosDir = Join-Path $runtimeRoot 'events'
$arquivosEvento = @()
if (Test-Path -LiteralPath $eventosDir) {
    $arquivosEvento = @(Get-ChildItem -LiteralPath $eventosDir -File -Filter '*.md' |
        Where-Object { $_.Name -notlike 'README-*' })
}

foreach ($arquivo in $arquivosEvento) {
    $linhas = @(Get-Content -LiteralPath $arquivo.FullName -Encoding utf8)

    $indices = @()
    for ($i = 0; $i -lt $linhas.Count; $i++) {
        if ($linhas[$i] -match '^##\s+EVT-\d+') { $indices += $i }
    }

    if ($indices.Count -eq 0) {
        $falhas += [pscustomobject]@{ Arquivo = $arquivo.Name; Alvo = 'evento'; Motivo = 'nenhum evento (## EVT-XXX) encontrado' }
        continue
    }

    for ($b = 0; $b -lt $indices.Count; $b++) {
        $ini = $indices[$b]
        $fim = if ($b + 1 -lt $indices.Count) { $indices[$b + 1] - 1 } else { $linhas.Count - 1 }
        $bloco = $linhas[$ini..$fim]
        $idEvento = ($bloco[0] -replace '^##\s+', '').Trim()
        $eventosVerificados++

        $texto = Remove-Acentos ($bloco -join "`n")
        foreach ($campo in $camposObrigatorios) {
            if ($texto -notmatch "(?m)^$([regex]::Escape($campo))\s*:") {
                $falhas += [pscustomobject]@{ Arquivo = $arquivo.Name; Alvo = $idEvento; Motivo = "campo obrigatorio ausente: $campo" }
            }
        }

        if ($texto -match '(?m)^Tipo\s*:\s*(\w+)') {
            $tipo = $Matches[1]
            if ($enumTipos.Count -gt 0 -and $enumTipos -notcontains $tipo) {
                $falhas += [pscustomobject]@{ Arquivo = $arquivo.Name; Alvo = $idEvento; Motivo = "tipo fora do enum canonico: $tipo" }
            }
        }
    }
}

# ------------------------------------------------------------------ 2. Fila ---
$colunasObrigatoriasFila = @('REQUEST_ID', 'AGENTE', 'SKILL', 'ESTADO', 'DEPENDS_ON', 'CREATED_AT')
$colunasAlternativasFila = @('PROXIMA_ACAO', 'RESPONSABILIDADE')

$filaDir = Join-Path $runtimeRoot 'queue'
$arquivosFila = @()
if (Test-Path -LiteralPath $filaDir) {
    $arquivosFila = @(Get-ChildItem -LiteralPath $filaDir -File -Filter '*.md' |
        Where-Object { $_.Name -notlike 'README-*' })
}

foreach ($arquivo in $arquivosFila) {
    $linhas = @(Get-Content -LiteralPath $arquivo.FullName -Encoding utf8)
    $cabecalho = $linhas | Where-Object { $_ -match '^\|' } | Select-Object -First 1

    if (-not $cabecalho) {
        $falhas += [pscustomobject]@{ Arquivo = $arquivo.Name; Alvo = 'fila'; Motivo = 'nenhuma tabela de requests encontrada' }
        continue
    }

    $celulas = @($cabecalho.Split('|') | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne '' })
    $faltando = @($colunasObrigatoriasFila | Where-Object { $celulas -notcontains $_ })

    if ($faltando.Count -gt 0) {
        $falhas += [pscustomobject]@{ Arquivo = $arquivo.Name; Alvo = 'fila'; Motivo = "colunas ausentes no schema da fila: $($faltando -join ', ')" }
    }
    elseif (-not (@($colunasAlternativasFila | Where-Object { $celulas -contains $_ }).Count -gt 0)) {
        $falhas += [pscustomobject]@{ Arquivo = $arquivo.Name; Alvo = 'fila'; Motivo = "nenhuma coluna de acao presente (esperada: $($colunasAlternativasFila -join ' ou '))" }
    }

    $filasVerificadas++
}

Write-Output ''
Write-Output "Eventos verificados: $eventosVerificados"
Write-Output "Filas verificadas:   $filasVerificadas"

if ($falhas.Count -eq 0) {
    Write-Output 'PASS - runtime integro: schema de evento, schema da fila e tipos de evento conferidos.'
    exit 0
}

Write-Output "FAIL - $($falhas.Count) problema(s) no runtime:"
foreach ($f in $falhas) {
    Write-Output "  - $($f.Arquivo) [$($f.Alvo)]: $($f.Motivo)"
}
exit 1

