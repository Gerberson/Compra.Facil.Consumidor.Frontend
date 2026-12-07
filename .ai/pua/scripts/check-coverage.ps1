#requires -Version 7.0
<#
.SYNOPSIS
    Gate de cobertura automatizado do PUA (PROTOCOL-DECISION-017).

.DESCRIPTION
    Lê relatórios de cobertura em formato Cobertura (XML) e compara as taxas de
    linha e de branch de cada escopo com as metas configuradas. Imprime PASS/FAIL
    por escopo e retorna exit code 0 somente quando todos os escopos atingirem as
    metas.

    Escopos avaliados: Domain, Application, WebAPI e Global (linha).
    A classificação do escopo é feita pelo nome do assembly (atributo `name` do
    elemento `package`). Quando o mesmo assembly aparece em mais de um XML
    (ex.: execução unitária e de integração), as linhas são unidas: uma linha
    conta como coberta se foi coberta em qualquer execução, evitando contagem
    dupla.

    Exclusões da contagem (compatíveis com o relatório de cobertura do REQ-001):
      - qualquer caminho que contenha um diretório `obj/`;
      - arquivos gerados `*.g.cs`, `*.generated.cs`;
      - `AssemblyInfo` e `GlobalUsings` gerados pelo SDK;
      - qualquer caminho que contenha um diretório `Migrations/`.

    Um escopo sem linhas válidas após as exclusões é reportado como `SEM DADOS`
    e conta como falha do gate (nunca PASS silencioso).

    Este script apenas mede. A decisão de bloquear ou não a aprovação é do
    Validador (meta bloqueante não atingida impede `APROVADO`, salvo decisão
    registrada do Orquestrador — regra anti-inflação TEST-R017).

.PARAMETER Path
    Diretório (ou arquivo XML) com os relatórios de cobertura.
    Ex.: .ai/docs/docs/artifacts/validacao/REQ-001-coverage

.PARAMETER MetasPath
    Artefato com as metas de cobertura da demanda (REQ-XXX-cobertura-metas.md).
    Quando ausente, o artefato e inferido a partir do diretorio de medicao.

.PARAMETER IgnorarMetas
    Ignora o artefato de metas e usa apenas os defaults globais.

.PARAMETER MinLineDomain
    Meta mínima de cobertura de linha do Domain (%). Default: 75.

.PARAMETER MinBranchDomain
    Meta mínima de cobertura de branch do Domain (%). Default: 65.

.PARAMETER MinLineApplication
    Meta mínima de cobertura de linha da Application (%). Default: 75.

.PARAMETER MinBranchApplication
    Meta mínima de cobertura de branch da Application (%). Default: 60.

.PARAMETER MinLineWebAPI
    Meta mínima de cobertura de linha da WebAPI (%). Default: 70.

.PARAMETER MinGlobalLine
    Meta mínima de cobertura de linha global (%). Default: 75.

.OUTPUTS
    Texto PASS/FAIL/SEM DADOS por escopo. Exit code: 0 = todas as metas
    atingidas; 1 = pelo menos uma meta não atingida ou sem dados; 2 = nenhum XML
    de cobertura encontrado.

.EXAMPLE
    pwsh scripts/check-coverage.ps1 -Path .ai/docs/docs/artifacts/validacao/REQ-001-coverage

.EXAMPLE
    pwsh scripts/check-coverage.ps1 -Path .ai/docs/docs/artifacts/validacao/REQ-001-coverage `
        -MinLineDomain 0 -MinBranchDomain 0 -MinLineApplication 0 `
        -MinBranchApplication 0 -MinLineWebAPI 0 -MinGlobalLine 0
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$Path,

    [Parameter(Mandatory = $false)]
    [double]$MinLineDomain = 75,

    [Parameter(Mandatory = $false)]
    [double]$MinBranchDomain = 65,

    [Parameter(Mandatory = $false)]
    [double]$MinLineApplication = 75,

    [Parameter(Mandatory = $false)]
    [double]$MinBranchApplication = 60,

    [Parameter(Mandatory = $false)]
    [double]$MinLineWebAPI = 70,

    [Parameter(Mandatory = $false)]
    [double]$MinGlobalLine = 75
)

$ErrorActionPreference = 'Stop'

function Get-MetasDoArtefato {
    <#
        Le as metas de cobertura do artefato REQ-XXX-cobertura-metas.md
        (PROTOCOL-DECISION-032). O artefato e a fonte da verdade da demanda.
        Retorna hashtable: Escopo -> @{ Linha = n; Branch = n; Bloqueante = bool }
    #>
    param([string]$CaminhoMetas)

    $resultado = @{}
    if (-not $CaminhoMetas -or -not (Test-Path -LiteralPath $CaminhoMetas)) { return $resultado }

    $linhas = Get-Content -LiteralPath $CaminhoMetas -Encoding utf8
    $naSecao = $false

    foreach ($l in $linhas) {
        if ($l -match '^##\s+Metas\s*$') { $naSecao = $true; continue }
        if ($naSecao -and $l -match '^##\s+') { break }
        if (-not $naSecao) { continue }
        if ($l -notmatch '^\|') { continue }

        $celulas = @($l.Split('|') | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne '' })
        if ($celulas.Count -lt 3) { continue }

        $escopo = $celulas[0].Trim('`')
        if ($escopo -notmatch '^(Domain|Application|WebAPI|Infrastructure|Global)$') { continue }

        $valorLinha = $celulas[1] -replace '[^0-9\.]', ''
        $valorBranch = $celulas[2] -replace '[^0-9\.]', ''
        $classificacao = if ($celulas.Count -ge 4) { $celulas[3] } else { '' }

        $resultado[$escopo] = @{
            Linha      = if ($valorLinha)  { [double]$valorLinha }  else { $null }
            Branch     = if ($valorBranch) { [double]$valorBranch } else { $null }
            Bloqueante = ($classificacao -match '(?i)BLOQUEANTE')
        }
    }

    return $resultado
}

# --- Metas da demanda (PROTOCOL-DECISION-032) ---------------------------------
# O artefato REQ-XXX-cobertura-metas.md e a fonte da verdade das metas desta
# demanda. Se existir, sobrepoe os defaults globais. Se nao existir, os
# defaults sao aplicados (retrocompativel).
$metasArtefato = @{}
if (-not $IgnorarMetas) {
    $caminhoMetas = $MetasPath
    if (-not $caminhoMetas) {
        $dir = if (Test-Path -LiteralPath $Path -PathType Container) {
            (Resolve-Path -LiteralPath $Path).Path
        } else {
            Split-Path -Parent (Resolve-Path -LiteralPath $Path).Path
        }
        # Tenta os dois padroes de nome: <REQ>-coverage-metas.md e <REQ>-cobertura-metas.md
        $nomeDir = Split-Path -Leaf $dir
        $paiDir = Split-Path -Parent $dir
        $reqId = $nomeDir -replace '-(coverage|cobertura)$', ''
        foreach ($padrao in @("$reqId-cobertura-metas.md", "$reqId-coverage-metas.md")) {
            $candidato = [System.IO.Path]::Combine($paiDir, $padrao)
            if (Test-Path -LiteralPath $candidato) { $caminhoMetas = $candidato; break }
        }
    }
    if ($caminhoMetas) {
        $metasArtefato = Get-MetasDoArtefato -CaminhoMetas $caminhoMetas
        if ($metasArtefato.Count -gt 0) {
            Write-Output "METAS: lidas de $caminhoMetas"
            if ($metasArtefato.ContainsKey('Domain')) {
                if ($null -ne $metasArtefato['Domain'].Linha) { $MinLineDomain = $metasArtefato['Domain'].Linha }
                if ($null -ne $metasArtefato['Domain'].Branch) { $MinBranchDomain = $metasArtefato['Domain'].Branch }
            }
            if ($metasArtefato.ContainsKey('Application')) {
                if ($null -ne $metasArtefato['Application'].Linha) { $MinLineApplication = $metasArtefato['Application'].Linha }
                if ($null -ne $metasArtefato['Application'].Branch) { $MinBranchApplication = $metasArtefato['Application'].Branch }
            }
            if ($metasArtefato.ContainsKey('WebAPI') -and $null -ne $metasArtefato['WebAPI'].Linha) {
                $MinLineWebAPI = $metasArtefato['WebAPI'].Linha
            }
            if ($metasArtefato.ContainsKey('Global') -and $null -ne $metasArtefato['Global'].Linha) {
                $MinGlobalLine = $metasArtefato['Global'].Linha
            }
        } else {
            Write-Output "METAS: artefato sem tabela de metas utilizavel em $caminhoMetas - defaults globais aplicados"
        }
    } else {
        Write-Output "METAS: nenhum artefato de metas encontrado - defaults globais aplicados"
    }
}

function Get-ArquivosCobertura {
    param([string]$Caminho)

    if (-not (Test-Path -LiteralPath $Caminho)) {
        throw "Caminho de cobertura não encontrado: $Caminho"
    }

    $item = Get-Item -LiteralPath $Caminho
    if (-not $item.PSIsContainer) { return @($item.FullName) }

    return @(Get-ChildItem -LiteralPath $item.FullName -Recurse -Filter '*.xml' -File |
        ForEach-Object { $_.FullName })
}

function Get-Escopo {
    param([string]$Nome)

    if ($Nome -match '(?i)(\.|^)Domain(\.|$)') { return 'Domain' }
    if ($Nome -match '(?i)(\.|^)Application(\.|$)') { return 'Application' }
    if ($Nome -match '(?i)(\.|^)WebAPI(\.|$)|(\.|^)WebApi(\.|$)|(\.|^)Api(\.|$)') { return 'WebAPI' }
    return 'Outro'
}

function Test-ArquivoExcluido {
    param([string]$Caminho)

    if (-not $Caminho) { return $false }

    # obj/ de qualquer projeto, em caminho relativo (barra invertida ou normal).
    if ($Caminho -match '(?i)(^|[\\/])obj[\\/]') { return $true }
    # Código gerado pelo SDK / source generators.
    if ($Caminho -match '(?i)\.g\.cs$') { return $true }
    if ($Caminho -match '(?i)\.generated\.cs$') { return $true }
    if ($Caminho -match '(?i)(^|[\\/])AssemblyInfo\.cs$') { return $true }
    if ($Caminho -match '(?i)(^|[\\/])GlobalUsings[^\\/]*\.cs$') { return $true }
    # Migrations e snapshots de modelo EF.
    if ($Caminho -match '(?i)(^|[\\/])Migrations[\\/]') { return $true }

    return $false
}

$arquivos = @(Get-ArquivosCobertura -Caminho $Path)
if ($arquivos.Count -eq 0) {
    Write-Output "SEM ARTEFATO  nenhum XML de cobertura em $Path"
    exit 2
}

# Chave: assembly | arquivo | numero-da-linha. Valor: linha coberta em alguma
# execução e dados de branch (cobertos/validos) daquela linha.
$linhas = @{}
$assemblyEscopo = @{}

foreach ($arquivo in $arquivos) {
    $xml = [xml](Get-Content -LiteralPath $arquivo -Raw -Encoding utf8)
    $raiz = $xml.DocumentElement
    if ($null -eq $raiz -or $raiz.Name -ne 'coverage') { continue }

    foreach ($pacote in @($xml.SelectNodes('/coverage/packages/package'))) {
        $assembly = [string]$pacote.GetAttribute('name')
        if (-not $assembly) {
            $assembly = [System.IO.Path]::GetFileNameWithoutExtension($arquivo)
        }
        if (-not $assemblyEscopo.ContainsKey($assembly)) {
            $assemblyEscopo[$assembly] = Get-Escopo -Nome $(if ($pacote.GetAttribute('name')) { $assembly } else { $arquivo })
        }

        # As linhas ficam em classes/class/methods/method/lines/line; o caminho
        # relativo do arquivo está em classes/class/@filename.
        foreach ($classe in @($pacote.SelectNodes('./classes/class'))) {
            $caminhoClasse = [string]$classe.GetAttribute('filename')
            if (Test-ArquivoExcluido -Caminho $caminhoClasse) { continue }
            if (-not $caminhoClasse) { $caminhoClasse = [string]$classe.GetAttribute('name') }

            foreach ($no in @($classe.SelectNodes('.//lines/line'))) {
                $numero = [string]$no.GetAttribute('number')
                if (-not $numero) { continue }
                $chave = '{0}|{1}|{2}' -f $assembly, $caminhoClasse, $numero

                $coberta = ([int]$no.GetAttribute('hits') -gt 0)
                $cond = [string]$no.GetAttribute('condition-coverage')
                $branchValidos = 0
                $branchCobertos = 0
                if ($cond -match '\((\d+)\s*/\s*(\d+)\)') {
                    $branchCobertos = [int]$Matches[1]
                    $branchValidos = [int]$Matches[2]
                }

                if ($linhas.ContainsKey($chave)) {
                    $atual = $linhas[$chave]
                    $atual.Coberta = $atual.Coberta -or $coberta
                    if ($branchCobertos -gt $atual.BranchCobertos) { $atual.BranchCobertos = $branchCobertos }
                    if ($branchValidos -gt $atual.BranchValidos) { $atual.BranchValidos = $branchValidos }
                }
                else {
                    $linhas[$chave] = [pscustomobject]@{
                        Assembly       = $assembly
                        Coberta        = $coberta
                        BranchCobertos = $branchCobertos
                        BranchValidos  = $branchValidos
                    }
                }
            }
        }
    }
}

$porAssembly = @()
foreach ($grupo in ($linhas.Values | Group-Object Assembly)) {
    $total = $grupo.Count
    $cobertos = @($grupo.Group | Where-Object Coberta).Count
    $branchValidos = ($grupo.Group | Measure-Object BranchValidos -Sum).Sum
    $branchCobertos = ($grupo.Group | Measure-Object BranchCobertos -Sum).Sum
    $porAssembly += [pscustomobject]@{
        Assembly      = $grupo.Name
        Escopo        = $assemblyEscopo[$grupo.Name]
        LinesValid    = [double]$total
        LinesCovered  = [double]$cobertos
        BranchValid   = [double]$branchValidos
        BranchCovered = [double]$branchCobertos
    }
}

if ($porAssembly.Count -eq 0) {
    Write-Output "SEM DADOS  nenhuma linha de código válida em $Path"
    Write-Output 'Resultado: FAIL'
    exit 1
}

$metas = @(
    [pscustomobject]@{ Escopo = 'Domain';      Metrica = 'Linha';  Minimo = $MinLineDomain;        Filtro = { param($r) $r.Escopo -eq 'Domain' } },
    [pscustomobject]@{ Escopo = 'Domain';      Metrica = 'Branch'; Minimo = $MinBranchDomain;      Filtro = { param($r) $r.Escopo -eq 'Domain' } },
    [pscustomobject]@{ Escopo = 'Application'; Metrica = 'Linha';  Minimo = $MinLineApplication;   Filtro = { param($r) $r.Escopo -eq 'Application' } },
    [pscustomobject]@{ Escopo = 'Application'; Metrica = 'Branch'; Minimo = $MinBranchApplication; Filtro = { param($r) $r.Escopo -eq 'Application' } },
    [pscustomobject]@{ Escopo = 'WebAPI';      Metrica = 'Linha';  Minimo = $MinLineWebAPI;        Filtro = { param($r) $r.Escopo -eq 'WebAPI' } },
    [pscustomobject]@{ Escopo = 'Global';      Metrica = 'Linha';  Minimo = $MinGlobalLine;        Filtro = { param($r) $true } }
)

$houveFalha = $false

foreach ($meta in $metas) {
    $selecionados = @($porAssembly | Where-Object { & $meta.Filtro $_ })

    if ($selecionados.Count -eq 0) {
        Write-Output ("SEM DADOS  {0,-11} {1,-6} (meta {2:0.#}%)" -f $meta.Escopo, $meta.Metrica, $meta.Minimo)
        $houveFalha = $true
        continue
    }

    if ($meta.Metrica -eq 'Branch') {
        $validas = ($selecionados | Measure-Object BranchValid -Sum).Sum
        $cobertas = ($selecionados | Measure-Object BranchCovered -Sum).Sum
    }
    else {
        $validas = ($selecionados | Measure-Object LinesValid -Sum).Sum
        $cobertas = ($selecionados | Measure-Object LinesCovered -Sum).Sum
    }

    if ($validas -le 0) {
        Write-Output ("SEM DADOS  {0,-11} {1,-6} (meta {2:0.#}%)" -f $meta.Escopo, $meta.Metrica, $meta.Minimo)
        $houveFalha = $true
        continue
    }

    $taxa = [math]::Round(($cobertas / $validas) * 100, 2)
    if ($taxa -ge $meta.Minimo) {
        $status = 'PASS'
    }
    else {
        $status = 'FAIL'
        $houveFalha = $true
    }

    Write-Output ("{0}  {1,-11} {2,-6} {3,6:0.##}% (meta {4,4:0.#}%)  {5}/{6}" -f `
        $status, $meta.Escopo, $meta.Metrica, $taxa, $meta.Minimo, $cobertas, $validas)
}

Write-Output ''
if ($houveFalha) {
    Write-Output 'Resultado: FAIL'
    exit 1
}

Write-Output 'Resultado: PASS'
exit 0




