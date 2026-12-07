#requires -Version 7.0
<#
.SYNOPSIS
    Gate de validade dos IDs de padrao (PADRAO_ORIGEM) usados nos artefatos (PROTOCOL-DECISION-037).

.DESCRIPTION
    `protocol/skills.md` secao 11 exige que cada decisao tenha `PADRAO_ORIGEM`
    apontando para um ID de padrao **que existe** na SKILL.md da Skill.

    Problema: IDs inexistentes podem ser citados (ou inventados) e nao haver
    gate que detecte.

    Distincao critica (descoberta na auditoria):
      - IDs de PADRAO (DDD-D1..D5, CQRS-C1..C5, API-A1..A6, API-B1..B8,
        INFRA-I1..I6, TEST-T1..T5): devem existir na SKILL.md.
      - IDs de REGRA (ex.: INFRA-R01..R15) e de decisao (ex.: DDD-001):
        NAO sao IDs de padrao e nao entram neste gate.
      - PADRAO_ORIGEM: NAO_APLICAVEL e valido quando a SKILL.md nao cataloga
        IDs de padrao (ARQ, CLEAN, SOLID, DESIGN).

.EXAMPLE
    pwsh scripts/check-pattern-ids.ps1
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

$skillsComPadroes = @('especialista-ddd', 'especialista-cqrs', 'especialista-api',
                      'especialista-infraestrutura', 'especialista-testes')

function Get-IdsDePadrao {
    param([string]$Skill)
    $f = Join-Path $aiRoot "pua/skills/$Skill/SKILL.md"
    if (-not (Test-Path -LiteralPath $f)) { return @() }
    return @((Select-String -Path $f -Pattern '^\| `([A-Z]+-[A-Z]\d{1,2})` \|' | ForEach-Object { $_.Matches[0].Groups[1].Value }))
}

# IDs validos por Skill (extraidos da SKILL.md, nao hardcoded).
$idsValidos = @{}
foreach ($s in $skillsComPadroes) { $idsValidos[$s] = @(Get-IdsDePadrao $s) }

$mapaPrefixo = @{
    'DDD'   = 'especialista-ddd'
    'CQRS'  = 'especialista-cqrs'
    'API'   = 'especialista-api'
    'INFRA' = 'especialista-infraestrutura'
    'TEST'  = 'especialista-testes'
    'TESTES' = 'especialista-testes'
    'ARQ'   = 'especialista-arquitetura-modular'
    'CLEAN' = 'especialista-clean-code'
    'SOLID' = 'especialista-solid'
    'DESIGN' = 'especialista-design-patterns'
}

Write-Output 'Gate de validade dos IDs de padrao (PROTOCOL-DECISION-037)'
Write-Output "Raiz: $raiz"
Write-Output ''

$falhas = @()
$idsVerificados = @{}

$arquivos = @(Get-ChildItem -LiteralPath $raiz -Recurse -File -Filter '*.md' |
    Where-Object { $_.FullName -notmatch '\\.obsidian\\' -and $_.FullName -notmatch '\\references\\' })

foreach ($arquivo in $arquivos) {
    $linhas = Get-Content -LiteralPath $arquivo.FullName -Encoding utf8
    $origem = $null
    $skillMd = $null

    # Determina a Skill de origem do artefato (para validar contra a SKILL.md certa)
    $cabecalho = $linhas -join "`n"
    if ($cabecalho -match '(?mi)^origem\s*:\s*"?(?<v>especialista-[a-z-]+)"?') { $origem = $Matches['v'] }
    elseif ($cabecalho -match '(?mi)^skill_md\s*:\s*"?(?<v>[^"]+)"?') { $skillMd = $Matches['v'] }

    if ($origem) {
        if ($mapaPrefixo.ContainsValue($origem)) { $skillMd = $origem }
    }

    foreach ($l in $linhas) {
        # So analisa linhas que declaram PADRAO_ORIGEM.
        if ($l -notmatch '(?i)PADRAO_ORIGEM') { continue }

        # NAO_APLICAVEL e valido (a SKILL.md nao cataloga IDs).
        if ($l -match '(?i)NAO_APLICAVEL') { continue }

        # Extrai o ID da forma PREFIXO-Letra+Digitos (ex.: DDD-D2, INFRA-I1, API-A2).
        if ($l -match '(?<skill>\b(?:DDD|CQRS|API|INFRA|TEST|TESTES|ARQ|CLEAN|SOLID|DESIGN))-(?<letra>[A-Z])(?<num>\d{1,2})') {
            $id = $Matches[0]
            $skill = $Matches['skill']
            $letra = $Matches['letra']

            $skillEsperada = $mapaPrefixo[$skill]
            if ($skillEsperada) {
                if (-not ($idsValidos[$skillEsperada] -contains $id)) {
                    # Se a SKILL.md nao tem IDs (ARQ/CLEAN/SOLID/DESIGN), NAO_APLICAVEL
                    # seria esperado - um ID real aqui e um erro de uso.
                    if ($idsValidos[$skillEsperada].Count -eq 0) {
                        $falhas += [pscustomobject]@{ Arquivo = $arquivo.Name; Id = $id; Motivo = "ID de padrao usado em Skill sem catalogo de padroes (esperado: NAO_APLICAVEL)" }
                    } else {
                        $falhas += [pscustomobject]@{ Arquivo = $arquivo.Name; Id = $id; Motivo = "ID de padrao inexistente em $skillEsperada/SKILL.md" }
                    }
                    $idsVerificados[$id] = $true
                }
            }
        }
    }
}

Write-Output "IDs invalidos encontrados: $($idsVerificados.Count)"

if ($falhas.Count -eq 0) {
    Write-Output 'PASS - todos os IDs de padrao citados existem na SKILL.md da Skill de origem.'
    exit 0
}

Write-Output "FAIL - $($falhas.Count) ID(s) invalido(s):"
foreach ($f in $falhas) {
    Write-Output "  - $($f.Arquivo): $($f.Motivo)"
}
exit 1




