#requires -Version 7.0
<#
.SYNOPSIS
    Gate de completude de Handoff de Skill (PROTOCOL-DECISION-036).

.DESCRIPTION
    `protocol/skills.md` secao 20 exige que todo Handoff de Skill contenha:

      - SKILL_MD_PATH
      - SKILL_MD_VERSAO
      - SKILL_MD_REVISADA: true
      - PADROES_APLICADOS

    E cada decisao deve ter PADRAO_ORIGEM (secao 11).

    Origens IMPLEMENTADOR/VALIDADOR/ORQUESTRADOR usam `N/A` (handoff.md secao 29).

    Problema que este gate resolve: o HANDOFF_CHECK_SKILL_MD e aplicado pelo
    Orquestrador, mas e MANUAL. Handoffs incompletos passavam sem gate.

    Excecoes aceitas:
      - Origem nao-Skill: campos SKILL_MD_* podem ser N/A.
      - PADROES_APLICADOS: NAO_APLICAVEL quando a SKILL.md da Skill nao cataloga
        IDs de padrao (ex.: ARQ, CLEAN, SOLID, DESIGN) - justificativa exigida.

.EXAMPLE
    pwsh scripts/check-handoff-completeness.ps1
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

$handoffsRoot = if ($Path) {
    if ([System.IO.Path]::IsPathRooted($Path)) { $Path } else { Join-Path $repoRoot $Path }
} else {
    Join-Path $repoRoot '.ai/docs/handoffs'
}

$skillsComPadroes = @('especialista-ddd', 'especialista-cqrs', 'especialista-api',
                      'especialista-infraestrutura', 'especialista-testes')
$skillsSemPadroes = @('especialista-arquitetura-modular', 'especialista-clean-code',
                      'especialista-solid', 'especialista-design-patterns',
                      'especialista-arquiteto-frontend', 'especialista-implementador-frontend',
                      'especialista-validador-frontend')

function Get-SkillDeOrigem {
    param([string]$Conteudo)
    # Prioridade 1: frontmatter "origem" (valor completo, pode conter hifen).
    if ($Conteudo -match '(?m)^origem\s*:\s*"?(?<v>[A-Za-z0-9_-]+)"?') { return $Matches['v'] }
    # Prioridade 2: cabecalho AGENTE_ORIGEM.
    if ($Conteudo -match '(?m)^AGENTE_ORIGEM\s*:\s*(?<v>[A-Za-z0-9_-]+)') { return $Matches['v'] }
    # Prioridade 3: cabecalho "Origem:".
    if ($Conteudo -match '(?m)^Origem\s*:\s*(?<v>[A-Za-z0-9_-]+)') { return $Matches['v'] }
    return $null
}

function Get-IdsDePadrao {
    param([string]$Skill)
    $f = Join-Path $repoRoot ".ai/pua/skills/$Skill/SKILL.md"
    if (-not (Test-Path -LiteralPath $f)) { return @() }
    return @((Select-String -Path $f -Pattern '^\| `([A-Z]+-[A-Z]\d{1,2})` \|' | ForEach-Object { $_.Matches[0].Groups[1].Value }))
}

Write-Output 'Gate de completude de Handoff de Skill (PROTOCOL-DECISION-036)'
Write-Output "Raiz: $handoffsRoot"
Write-Output ''

$falhas = @()
$verificados = 0

if (-not (Test-Path -LiteralPath $handoffsRoot)) {
    Write-Output 'PASS - sem docs/handoffs neste projeto (nada a validar).'
    exit 0
}

$arquivos = @(Get-ChildItem -LiteralPath $handoffsRoot -Recurse -File -Filter '*.md' |
    Where-Object { $_.Name -match '^HANDOFF-\d+' })

if ($arquivos.Count -eq 0) {
    Write-Output 'Nenhum Handoff encontrado - PASS (vazio).'
    exit 0
}

foreach ($arquivo in $arquivos) {
    $conteudo = Get-Content -LiteralPath $arquivo.FullName -Raw -Encoding utf8
    $origem = Get-SkillDeOrigem $conteudo
    $nome = $arquivo.Name

    # Apenas Handoffs cuja origem seja uma Skill especialista.
    if ($null -eq $origem) {
        # Heuristica: o nome do arquivo indica a Skill (HANDOFF-NNN-<SKILL>-to-...)
        if ($nome -match '^HANDOFF-\d+-(?<s>[A-Z]+)-to-') { $origem = $Matches['s'] }
        else { continue }
    }

    # Origem pode vir como "especialista-testes (implementacao de testes)".
    $origemBase = ($origem -replace '\s*\(.*\)', '').Trim()
    $ehSkill = $origemBase -in @('DDD', 'CQRS', 'API', 'ARQ', 'CLEAN', 'SOLID', 'DESIGN', 'INFRA', 'TEST', 'INFRAESTRUTURA', 'TESTES',
                                 'especialista-ddd', 'especialista-cqrs', 'especialista-api',
                                 'especialista-arquitetura-modular', 'especialista-clean-code',
                                 'especialista-solid', 'especialista-design-patterns',
                                 'especialista-infraestrutura', 'especialista-testes',
                                 'ARQFE', 'IMPFE', 'VALFE',
                                 'especialista-arquiteto-frontend', 'especialista-implementador-frontend',
                                 'especialista-validador-frontend')
    if (-not $ehSkill) { continue }

    $verificados++

    # SKILL.md correspondente
    $skillMd = switch -Regex ($origemBase) {
        '^(DDD|especialista-ddd)$'                              { 'especialista-ddd' }
        '^(CQRS|especialista-cqrs)$'                            { 'especialista-cqrs' }
        '^(API|especialista-api)$'                              { 'especialista-api' }
        '^(ARQ|ARQUITETURA|especialista-arquitetura-modular)$'  { 'especialista-arquitetura-modular' }
        '^(CLEAN|especialista-clean-code)$'                     { 'especialista-clean-code' }
        '^(SOLID|especialista-solid)$'                          { 'especialista-solid' }
        '^(DESIGN|especialista-design-patterns)$'               { 'especialista-design-patterns' }
        '^(INFRA|INFRAESTRUTURA|especialista-infraestrutura)$'  { 'especialista-infraestrutura' }
        '^(TEST|TESTES|especialista-testes)$'                   { 'especialista-testes' }
        '^(ARQFE|especialista-arquiteto-frontend)$'             { 'especialista-arquiteto-frontend' }
        '^(IMPFE|especialista-implementador-frontend)$'         { 'especialista-implementador-frontend' }
        '^(VALFE|especialista-validador-frontend)$'             { 'especialista-validador-frontend' }
        default                                                 { $null }
    }

    if ($null -eq $skillMd) {
        $falhas += [pscustomobject]@{ Arquivo = $nome; Motivo = "origem '$origem' nao mapeada para SKILL.md" }
        continue
    }

    $idsValidos = @(Get-IdsDePadrao $skillMd)

    foreach ($campo in @('SKILL_MD_PATH', 'SKILL_MD_VERSAO', 'SKILL_MD_REVISADA')) {
        if ($conteudo -notmatch $campo) {
            $falhas += [pscustomobject]@{ Arquivo = $nome; Motivo = "campo obrigatorio ausente: $campo" }
        }
    }

    if ($conteudo -notmatch '(?m)^SKILL_MD_REVISADA\s*:\s*true\s*$') {
        $falhas += [pscustomobject]@{ Arquivo = $nome; Motivo = "SKILL_MD_REVISADA deve ser 'true' (protocolo secao 20)" }
    }

    # PADROES_APLICADOS pode aparecer como o campo (EN) ou como a secao
    # "Padrões aplicados da SKILL.md" (PT) - ambas sao validas.
    # Aceita o campo PADROES_APLICADOS (EN) ou a secao "Padrões aplicados"
    # (PT). A busca e case-insensitive e ignora acentuacao via classe.
    $temPadroes = ($conteudo -match 'PADROES_APLICADOS') -or
                  ($conteudo -match '(?mi)^#{1,3}\s*Padr\S+es aplicados')
    if (-not $temPadroes) {
        if ($idsValidos.Count -gt 0) {
            $falhas += [pscustomobject]@{ Arquivo = $nome; Motivo = "PADROES_APLICADOS ausente (a SKILL.md cataloga $($idsValidos.Count) IDs de padrao)" }
        }
    }
    elseif ($conteudo -match 'PADROES_APLICADOS\s*:\s*\[?"?NAO_APLICAVEL') {
        if ($idsValidos.Count -gt 0) {
            $falhas += [pscustomobject]@{ Arquivo = $nome; Motivo = "PADROES_APLICADOS: NAO_APLICAVEL, mas a SKILL.md cataloga IDs de padrao" }
        }
    }
}

Write-Output "Handoffs de Skill verificados: $verificados"

if ($falhas.Count -eq 0) {
    Write-Output 'PASS - todo Handoff de Skill tem os campos obrigatorios (protocol/skills.md secao 20).'
    exit 0
}

Write-Output "FAIL - $($falhas.Count) problema(s):"
foreach ($f in $falhas) {
    Write-Output "  - $($f.Arquivo): $($f.Motivo)"
}
exit 1







