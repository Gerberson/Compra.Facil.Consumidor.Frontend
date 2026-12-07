#requires -Version 7.0
<#
.SYNOPSIS
    Gate de norma global indevida em documento derivado (PROTOCOL-DECISION-040).

.DESCRIPTION
    Um derivado (canonicidade secao 4) nao pode criar **norma global nova**. Ele
    resume, exemplifica ou aponta para o canonico. Regra global nova so pode
    nascer no canonico (PROTOCOL-DECISION-027).

    Este gate detecta a forma mais comum e objetiva de infracao: o derivado
    declara uma **constante global normativa** (MAIUSCULO_COM_UNDERSCORE = valor)
    sem que ela exista no canonico de origem.

    Exemplos que devem FALHAR:
      - `MAX_CICLOS = 5` em um derivado
      - `MAX_TENTATIVAS = 3` (altera a regra global de retry)

    Exemplos que NAO devem falhar:
      - `CICLO = 1`, `TENTATIVA = 1` (valores de uma execucao, nao de norma global)
      - `pagina = 20` (parametro de exemplo)
      - `StatusProduto.Ativo` (enum, nao constante global)

    LIMITACAO REGISTRADA: este gate detecta apenas a forma "constante global =
    valor". Nao detecta regra nova em prosa (ex.: "Toda demanda deve X") porque
    isso exigiria comparacao semantica, que produz falso positivo. E uma
    cobertura parcial, deliberadamente estreita, para nao gerar falso positivo.

.EXAMPLE
    pwsh scripts/check-derived-globals.ps1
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

$canonicidadePath = Join-Path $aiRoot 'pua/protocol/canonicidade.md'

function Get-ValorFrontmatter([string]$arquivo, [string]$chave) {
    $conteudo = Get-Content -LiteralPath $arquivo -Raw -Encoding utf8
    if ($conteudo -notmatch '(?s)^---\s*\r?\n(.*?)\r?\n---') { return $null }
    $fm = $Matches[1]
    if ($fm -match "(?mi)^\s*${chave}\s*:\s*(?<v>.+?)\s*$") { return $Matches['v'].Trim() }
    return $null
}

Write-Output 'Gate de norma global indevida em derivado (PROTOCOL-DECISION-040)'

if (-not (Test-Path -LiteralPath $canonicidadePath)) {
    Write-Output 'FAIL - .ai/pua/protocol/canonicidade.md nao encontrado.'
    exit 1
}

$can = Get-Content -LiteralPath $canonicidadePath -Raw -Encoding utf8

$secao4 = [regex]::Match($can, '(?s)# 4\. Documentos derivados.*?(?=\n# 5\.)')
if (-not $secao4.Success) {
    Write-Output 'FAIL - secao 4 (Documentos derivados) nao encontrada.'
    exit 1
}

$tabelaPrincipal = ($secao4.Value -split '(?m)^###\s+4\.1')[0]
$derivados = @([regex]::Matches($tabelaPrincipal, '(?m)^\|\s*`(?<p>(?:protocol|agents|skills|framework)/[^`]+)`') |
    ForEach-Object { $_.Groups['p'].Value } | Sort-Object -Unique)

Write-Output "Derivados declarados: $($derivados.Count)"
Write-Output ''

$falhas = @()
$verificados = 0

# Forma de constante global normativa: MAIUSCULO_COM_UNDERSCORE = valor.
# Exemplos que devem ser detectados: MAX_CICLOS = 5, MAX_TENTATIVAS = 3.
$padraoConstante = '(?m)^\s*(?<nome>[A-Z][A-Z0-9_]{3,})\s*=\s*(?<valor>.+)$'

# Nomes que sao permitidos: variaveis de execucao, parametros de exemplo,
# enumeradores e tokens de execucao de agente.
# Permitidos: variaveis de execucao, parametros de exemplo e tokens de agente.
# MAX_CICLOS, MAX_TENTATIVAS e MAX_RETRIES NAO estao aqui: sao normas globais
# que queremos detectar se forem alteradas em um derivado.
$permitidos = @('CICLO', 'TENTATIVA', 'PAGINA', 'TAMANHO_PAGINA', 'STATUS',
                'STATUS_PRODUTO', 'MODELO_NIVEL', 'TENTATIVA_ATUAL')

# Constantes globais validas ja existentes no canonico: um derivado pode CITAR
# a constante do canonico (com o mesmo valor). So falha se for constante nova
# ou com valor diferente.
function Get-ConstantesDoCanone {
    param([string]$Canone)
    $f = Join-Path $aiRoot ($Canone -replace '/', [System.IO.Path]::DirectorySeparatorChar)
    if (-not $f.EndsWith('.md')) { $f = $f + '.md' }
    if (-not (Test-Path -LiteralPath $f)) { return @{} }
    $resultado = @{}
    foreach ($l in (Get-Content -LiteralPath $f -Encoding utf8)) {
        if ($l -match $padraoConstante) {
            $resultado[$Matches['nome']] = $Matches['valor']
        }
    }
    return $resultado
}

foreach ($d in $derivados) {
    $arquivo = Join-Path $aiRoot ($d -replace '/', [System.IO.Path]::DirectorySeparatorChar)
    if (-not $arquivo.EndsWith('.md')) { $arquivo = $arquivo + '.md' }
    if (-not (Test-Path -LiteralPath $arquivo)) { continue }

    $verificados++
    $origem = Get-ValorFrontmatter -arquivo $arquivo -chave 'derivado_de'
    if (-not $origem) { continue }  # ja coberto pelo gate de origem

    $linhas = Get-Content -LiteralPath $arquivo -Encoding utf8
    foreach ($l in $linhas) {
        if ($l -notmatch $padraoConstante) { continue }

        $nome = $Matches['nome']
        if ($permitidos -contains $nome) { continue }

        # So conta como infracao se for uma norma GLOBAL (nome que implica regra
        # de execucao do framework, nao um parametro de exemplo).
        if ($nome -notmatch '(?i)MAX_|LIMITE|OBRIGATORIO|PROIBIDO|REQUIRED|BLOQUEANTE|GATE') { continue }

        # Se a constante ja existe no canonico com o mesmo valor, e CITACAO valida.
        $constantesCanone = Get-ConstantesDoCanone $origem
        if ($constantesCanone.ContainsKey($nome) -and $constantesCanone[$nome] -eq $Matches['valor']) { continue }

        $falhas += [pscustomobject]@{ Documento = $d; Motivo = "norma global declarada em derivado (deveria estar no canonico $origem): $nome = $($Matches['valor'])" }
    }
}

Write-Output "Derivados verificados: $verificados"

if ($falhas.Count -eq 0) {
    Write-Output 'PASS - nenhuma norma global indevida em documento derivado.'
    exit 0
}

Write-Output "FAIL - $($falhas.Count) infracao(oes):"
foreach ($f in $falhas) {
    Write-Output "  - $($f.Documento): $($f.Motivo)"
}
exit 1




