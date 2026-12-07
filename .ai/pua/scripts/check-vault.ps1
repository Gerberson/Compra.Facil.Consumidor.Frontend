#requires -Version 7.0
<#
.SYNOPSIS
    Gate estrutural do vault Obsidian em .ai/.

.DESCRIPTION
    Valida todas as notas Markdown do vault, ignorando os diretorios
    "contratos/" e "ignore/":

    - Frontmatter: primeira linha "---", bloco fechado por "---", com
      "id:" e "tipo:" nao vazios.
    - Wikilinks: [[destino]] e [[destino|alias]] resolvidos por caminho
      relativo ao root do vault, por caminho relativo a pasta do arquivo ou
      por basename unico. Links quebrados e ambiguos reprovam. O conteudo
      dentro de blocos de codigo cercados por ``` e ignorado.
    - Tags: linha "tags:" presente (formato inline "[...]" ou lista em
      bloco). Cada tag deve ser minuscula e casar
      ^[a-z0-9-]+(/[a-z0-9-]+)?$. Tags com placeholder "{{...}}"
      (templates) sao aceitas sem validacao de padrao.
    - Basenames duplicados: listados como informativo; reprovam apenas
      quando usados em link ambiguo.
    - Backlink bidirecional (O4): notas com "req: REQ-xxx" e tipo em
      handoff, relatorio, validacao, implementacao, analise, contexto,
      contrato ou decisao devem linkar "plans/REQ-xxx"; o plano deve
      linkar cada uma dessas notas (por caminho ou basename).
    - Conhecimento (O6): notas "tipo: conhecimento" exigem status em
      ATIVO, SUBSTITUIDO ou INVALIDADO e "req_origem" nao vazio;
      SUBSTITUIDO exige "substituido_por"; cada ID em "decisoes" deve
      existir em artefato de decisoes/handoff da mesma demanda; ATIVO
      deve linkar "plans/<req_origem>".
    - Simbolo de secao U+00A7: reprova quando presente.

    Cada arquivo recebe PASS/FAIL, seguido de resumo e exit code 1 em
    qualquer falha.

.PARAMETER Path
    Raiz do vault. Padrao: .ai na raiz do repositorio.

.EXAMPLE
    pwsh scripts/check-vault.ps1

.EXAMPLE
    pwsh scripts/check-vault.ps1 -Path .ai

.EXAMPLE
    pwsh scripts/check-vault.ps1 -Path C:\Projetos\App\.ai
#>
[CmdletBinding()]
param(
    [string]$Path
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Localiza a raiz do repositorio (a pasta que contem .ai), subindo a partir do
# diretorio do script. Suporta o layout .ai/pua/scripts (PROTOCOL-DECISION-042).
$repoRoot = Split-Path -Parent $PSScriptRoot
while ($repoRoot -and -not (Test-Path -LiteralPath (Join-Path $repoRoot '.ai'))) {
    $pai = Split-Path -Parent $repoRoot
    if (-not $pai -or $pai -eq $repoRoot) { break }
    $repoRoot = $pai
}

if ([string]::IsNullOrWhiteSpace($Path)) {
    $Path = Join-Path $repoRoot '.ai'
}
elseif (-not [System.IO.Path]::IsPathRooted($Path)) {
    $Path = Join-Path (Get-Location).Path $Path
}

if (-not (Test-Path -LiteralPath $Path -PathType Container)) {
    Write-Host "FAIL: vault nao encontrado: $Path" -ForegroundColor Red
    exit 1
}

$root = (Resolve-Path -LiteralPath $Path).Path.TrimEnd('\', '/')

# Layout do vault (PROTOCOL-DECISION-041): o ecossistema do PUA e os artefatos
# do projeto vivem em pastas separadas. O gate usa estes prefixos para localizar
# planos, artefatos e demais notas.
$layoutPlans    = 'docs/plans'
$layoutArtifacts = 'docs/artifacts'
$layoutRuntime  = 'docs/runtime'
$layoutHandoffs = 'docs/handoffs'
$layoutPua      = 'pua'
$tagPattern = '^[a-z0-9-]+(/[a-z0-9-]+)?$'
$sectionSymbol = [string][char]0x00A7

function Get-RelativePath {
    param([string]$FullName)
    return $FullName.Substring($root.Length).TrimStart('\', '/').Replace('\', '/')
}

function Normalize-Segments {
    param([string]$Value)
    $segments = [System.Collections.Generic.List[string]]::new()
    foreach ($segment in ($Value -split '/')) {
        if ($segment -eq '' -or $segment -eq '.') { continue }
        if ($segment -eq '..') {
            if ($segments.Count -gt 0) { $segments.RemoveAt($segments.Count - 1) }
            continue
        }
        $segments.Add($segment)
    }
    return ($segments -join '/')
}

function Get-FrontmatterValue {
    param([string[]]$Lines, [string]$Key)
    $pattern = '^\s*' + [regex]::Escape($Key) + '\s*:\s*(.*)$'
    foreach ($line in $Lines) {
        if ($line -match $pattern) {
            $value = $Matches[1].Trim()
            if ($value.Length -ge 2) {
                if (($value.StartsWith('"') -and $value.EndsWith('"')) -or
                    ($value.StartsWith("'") -and $value.EndsWith("'"))) {
                    $value = $value.Substring(1, $value.Length - 2)
                }
            }
            return $value.Trim()
        }
    }
    return ''
}

function Get-Tags {
    param([string[]]$Lines)
    $tags = [System.Collections.Generic.List[string]]::new()
    for ($i = 0; $i -lt $Lines.Count; $i++) {
        $line = $Lines[$i]
        if ($line -match '^\s*tags\s*:\s*\[(.*)\]\s*$') {
            $inline = $Matches[1].Trim()
            if ($inline.Length -gt 0) {
                foreach ($item in ($inline -split ',')) {
                    $tag = $item.Trim().Trim('"').Trim("'").Trim()
                    if ($tag.Length -gt 0) { $tags.Add($tag) }
                }
            }
            break
        }
        if ($line -match '^\s*tags\s*:\s*$') {
            for ($j = $i + 1; $j -lt $Lines.Count; $j++) {
                if ($Lines[$j] -match '^\s*-\s+(.+?)\s*$') {
                    $tag = $Matches[1].Trim().Trim('"').Trim("'").Trim()
                    if ($tag.Length -gt 0) { $tags.Add($tag) }
                    continue
                }
                break
            }
            break
        }
    }
    return ,$tags
}

function Read-TextFile {
    param([string]$FullName)
    return [System.IO.File]::ReadAllLines($FullName, [System.Text.Encoding]::UTF8)
}

function Get-FrontmatterList {
    param([string[]]$Lines, [string]$Key)
    $items = [System.Collections.Generic.List[string]]::new()
    $escaped = [regex]::Escape($Key)
    for ($i = 0; $i -lt $Lines.Count; $i++) {
        $line = $Lines[$i]
        if ($line -match ('^\s*' + $escaped + '\s*:\s*\[(.*)\]\s*$')) {
            $inline = $Matches[1].Trim()
            if ($inline.Length -gt 0) {
                foreach ($item in ($inline -split ',')) {
                    $value = $item.Trim().Trim('"').Trim("'").Trim()
                    if ($value.Length -gt 0) { $items.Add($value) }
                }
            }
            break
        }
        if ($line -match ('^\s*' + $escaped + '\s*:\s*$')) {
            for ($j = $i + 1; $j -lt $Lines.Count; $j++) {
                if ($Lines[$j] -match '^\s*-\s+(.+?)\s*$') {
                    $value = $Matches[1].Trim().Trim('"').Trim("'").Trim()
                    if ($value.Length -gt 0) { $items.Add($value) }
                    continue
                }
                break
            }
            break
        }
    }
    return ,$items
}

function Get-LinkDestinations {
    param([string[]]$Lines)
    $destinations = [System.Collections.Generic.List[string]]::new()
    $inFence = $false
    foreach ($line in $Lines) {
        if ($line.TrimStart().StartsWith('```')) {
            $inFence = -not $inFence
            continue
        }
        if ($inFence) { continue }
        $scanLine = [regex]::Replace($line, '`[^`]*`', '')
        foreach ($match in [regex]::Matches($scanLine, '\[\[([^\[\]]+)\]\]')) {
            $raw = $match.Groups[1].Value
            $destination = ($raw -split '\|')[0].Trim()
            if ($destination -eq '' -or $destination.StartsWith('#')) { continue }
            if ($destination -match '\{\{[^}]+\}\}') { continue }
            if ($destination.Contains('#')) {
                $destination = $destination.Substring(0, $destination.IndexOf('#'))
            }
            $destination = $destination.Trim().TrimStart('/') -replace '\.md$', ''
            if ($destination -eq '') { continue }
            $destinations.Add($destination.Replace('\', '/'))
        }
    }
    return ,$destinations
}

function Resolve-LinkTargets {
    param([string]$Destination, [string]$NoteNoExt)
    $targets = [System.Collections.Generic.List[string]]::new()
    if ($Destination -match '\{\{[^}]+\}\}') { return ,$targets }

    $candidates = [System.Collections.Generic.List[string]]::new()
    $candidates.Add($Destination)
    if ($NoteNoExt.Contains('/')) {
        $directory = $NoteNoExt.Substring(0, $NoteNoExt.LastIndexOf('/'))
        $candidates.Add((Normalize-Segments ($directory + '/' + $Destination)))
    }

    foreach ($candidate in $candidates) {
        if ($byPath.ContainsKey($candidate)) {
            $resolved = $byPath[$candidate].NoExt
            if (-not ($targets -contains $resolved)) { $targets.Add($resolved) }
        }
    }

    if ($targets.Count -eq 0 -and -not $Destination.Contains('/') -and $byBase.ContainsKey($Destination)) {
        if ($byBase[$Destination].Count -eq 1) {
            $targets.Add($byBase[$Destination][0].NoExt)
        }
    }

    return ,$targets
}

$allFiles = Get-ChildItem -LiteralPath $root -Recurse -File -Filter '*.md' | Sort-Object FullName

# Universo de resolucao: todas as notas, inclusive as nao varridas.
$universe = [System.Collections.Generic.List[object]]::new()
foreach ($file in $allFiles) {
    $relative = Get-RelativePath $file.FullName
    $universe.Add([pscustomobject]@{
        FullName = $file.FullName
        Rel      = $relative
        NoExt    = ($relative -replace '\.md$', '')
    })
}

# Varredura: ignora apenas os diretorios de topo "contratos/" e "ignore/".
$notes = [System.Collections.Generic.List[object]]::new()
foreach ($note in $universe) {
    if ($note.Rel -match '^(docs/contratos|docs/ignore|contratos|ignore)/') { continue }
    $notes.Add($note)
}

$byPath = @{}
$byBase = @{}
foreach ($note in $universe) {
    $byPath[$note.NoExt] = $note
    $base = ($note.NoExt -split '/')[-1]
    if (-not $byBase.ContainsKey($base)) {
        $byBase[$base] = [System.Collections.Generic.List[object]]::new()
    }
    $byBase[$base].Add($note)
}

$failedFiles = 0
$passedFiles = 0
$brokenLinks = [System.Collections.Generic.List[string]]::new()
$ambiguousLinks = [System.Collections.Generic.List[string]]::new()
$missingFrontmatter = [System.Collections.Generic.List[string]]::new()
$duplicateBasenames = [System.Collections.Generic.List[string]]::new()
$backlinkFailures = [System.Collections.Generic.List[string]]::new()
$knowledgeFailures = [System.Collections.Generic.List[string]]::new()

foreach ($base in ($byBase.Keys | Sort-Object)) {
    $scanned = @($byBase[$base] | Where-Object { $_.Rel -notmatch '^(docs/contratos|docs/ignore|contratos|ignore)/' })
    if ($scanned.Count -gt 1) {
        $paths = ($scanned | ForEach-Object { $_.NoExt }) -join ', '
        $duplicateBasenames.Add("${base}: $paths")
    }
}

foreach ($note in $notes) {
    $problems = [System.Collections.Generic.List[string]]::new()
    $lines = Read-TextFile $note.FullName

    if ($lines.Count -eq 0 -or $lines[0].Trim() -ne '---') {
        $problems.Add('frontmatter ausente na primeira linha')
        $missingFrontmatter.Add($note.Rel)
        $frontmatter = @()
    }
    else {
        $closing = -1
        for ($i = 1; $i -lt $lines.Count; $i++) {
            if ($lines[$i].Trim() -eq '---') { $closing = $i; break }
        }
        if ($closing -lt 0) {
            $problems.Add('frontmatter sem delimitador de fechamento')
            $missingFrontmatter.Add($note.Rel)
            $frontmatter = $lines[1..($lines.Count - 1)]
        }
        else {
            $frontmatter = if ($closing -gt 1) { $lines[1..($closing - 1)] } else { @() }
        }
    }

    $id = Get-FrontmatterValue -Lines $frontmatter -Key 'id'
    $tipo = Get-FrontmatterValue -Lines $frontmatter -Key 'tipo'
    $req = Get-FrontmatterValue -Lines $frontmatter -Key 'req'
    $status = Get-FrontmatterValue -Lines $frontmatter -Key 'status'
    $reqOrigem = Get-FrontmatterValue -Lines $frontmatter -Key 'req_origem'
    $substituidoPor = Get-FrontmatterValue -Lines $frontmatter -Key 'substituido_por'
    if ([string]::IsNullOrWhiteSpace($id)) { $problems.Add('id ausente ou vazio') }
    if ([string]::IsNullOrWhiteSpace($tipo)) { $problems.Add('tipo ausente ou vazio') }

    $tags = Get-Tags -Lines $frontmatter
    if ($tags.Count -eq 0) {
        $problems.Add('linha tags ausente ou vazia')
    }
    foreach ($tag in $tags) {
        if ($tag -match '\{\{[^}]+\}\}') { continue }
        # Prefixos de Skill sao canonicos em maiusculas (ex.: prefixo/DDD).
        if ($tag -cmatch '^prefixo/[A-Za-z0-9-]+$') { continue }
        if ($tag -cnotmatch $tagPattern) {
            $problems.Add("tag invalida: $tag")
        }
    }

    $inFence = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $line = $lines[$i]
        if ($line.TrimStart().StartsWith('```')) {
            $inFence = -not $inFence
            continue
        }
        if ($inFence) { continue }

        # Templates sao modelos: seus wikilinks so passam a existir quando o
        # artefato e instanciado em docs/ (PROTOCOL-DECISION-042). Nao validar links.
        if ($note.Rel -match '^pua/templates/') { break }

        # Ignora wikilinks dentro de inline code.
        $scanLine = [regex]::Replace($line, '`[^`]*`', '')

        foreach ($match in [regex]::Matches($scanLine, '\[\[([^\[\]]+)\]\]')) {
            $raw = $match.Groups[1].Value
            $destination = ($raw -split '\|')[0].Trim()
            if ($destination -eq '' -or $destination.StartsWith('#')) { continue }
            # Links de template com placeholder {{...}} nao sao resolviveis.
            if ($destination -match '\{\{[^}]+\}\}') { continue }
            if ($destination.Contains('#')) {
                $destination = $destination.Substring(0, $destination.IndexOf('#'))
            }
            $destination = $destination.Trim().TrimStart('/')
            $destination = $destination -replace '\.md$', ''
            if ($destination -eq '') { continue }

            $target = $destination.Replace('\', '/')
            $resolved = $false
            $ambiguous = $false

            if ($byPath.ContainsKey($target)) {
                $resolved = $true
            }
            else {
                $directory = ''
                if ($note.NoExt.Contains('/')) {
                    $directory = $note.NoExt.Substring(0, $note.NoExt.LastIndexOf('/'))
                }
                if ($directory -ne '') {
                    $candidate = Normalize-Segments ($directory + '/' + $target)
                    if ($byPath.ContainsKey($candidate)) { $resolved = $true }
                }
            }

            if (-not $resolved -and -not $target.Contains('/')) {
                if ($byBase.ContainsKey($target)) {
                    if ($byBase[$target].Count -eq 1) {
                        $resolved = $true
                    }
                    elseif ($byBase[$target].Count -gt 1) {
                        $ambiguous = $true
                        $candidates = ($byBase[$target] | ForEach-Object { $_.NoExt }) -join ', '
                        $ambiguousLinks.Add("$($note.Rel):$($i + 1) [[$destination]] -> $candidates")
                        $problems.Add("link ambiguo na linha $($i + 1): [[$destination]]")
                    }
                }
            }

            if (-not $resolved -and -not $ambiguous) {
                $brokenLinks.Add("$($note.Rel):$($i + 1) [[$destination]]")
                $problems.Add("link quebrado na linha $($i + 1): [[$destination]]")
            }
        }

        if ($line.Contains($sectionSymbol)) {
            $problems.Add("simbolo de secao U+00A7 na linha $($i + 1)")
        }
    }

    # O4 - backlink bidirecional entre notas de demanda e o plano.
    $backlinkTypes = @('handoff', 'relatorio', 'validacao', 'implementacao', 'analise', 'contexto', 'contrato', 'decisao')
    if ($req -match '^REQ-\d+$' -and ($backlinkTypes -contains $tipo.ToLowerInvariant())) {
        $planKey = "$layoutPlans/$req"
        $planNote = $null
        if ($byPath.ContainsKey($planKey)) { $planNote = $byPath[$planKey] }

        if ($null -eq $planNote) {
            $problems.Add("backlink: plano $planKey ausente no vault")
            $backlinkFailures.Add("$($note.Rel) -> $planKey (plano ausente)")
        }
        else {
            $linksPlan = $false
            foreach ($destination in (Get-LinkDestinations -Lines $lines)) {
                foreach ($resolved in (Resolve-LinkTargets -Destination $destination -NoteNoExt $note.NoExt)) {
                    if ($resolved -ieq $planKey) { $linksPlan = $true }
                }
            }
            if (-not $linksPlan) {
                $problems.Add("backlink: nota nao linka o plano [[$planKey]]")
                $backlinkFailures.Add("$($note.Rel) -> $planKey (ausente)")
            }

            $planLinksNote = $false
            foreach ($destination in (Get-LinkDestinations -Lines (Read-TextFile $planNote.FullName))) {
                foreach ($resolved in (Resolve-LinkTargets -Destination $destination -NoteNoExt $planNote.NoExt)) {
                    if ($resolved -ieq $note.NoExt) { $planLinksNote = $true }
                }
            }
            if (-not $planLinksNote) {
                $problems.Add("backlink: plano $planKey nao linka esta nota")
                $backlinkFailures.Add("$planKey -> $($note.Rel) (ausente)")
            }
        }
    }

    # O6 - campos e referencias das notas de conhecimento.
    if ($tipo -ieq 'conhecimento' -and $reqOrigem -notmatch '\{\{[^}]+\}\}') {
        if ([string]::IsNullOrWhiteSpace($reqOrigem)) {
            $problems.Add('conhecimento: req_origem ausente ou vazio')
            $knowledgeFailures.Add("$($note.Rel): req_origem ausente")
        }
        if ($status -cnotin @('ATIVO', 'SUBSTITUIDO', 'INVALIDADO')) {
            $problems.Add("conhecimento: status invalido ou ausente ($status)")
            $knowledgeFailures.Add("$($note.Rel): status invalido ou ausente")
        }
        if ($status -ieq 'SUBSTITUIDO' -and [string]::IsNullOrWhiteSpace($substituidoPor)) {
            $problems.Add('conhecimento: status SUBSTITUIDO sem substituido_por')
            $knowledgeFailures.Add("$($note.Rel): substituido_por ausente")
        }

        if ($status -ieq 'ATIVO' -and -not [string]::IsNullOrWhiteSpace($reqOrigem)) {
            $planKey = "$layoutPlans/$reqOrigem"
            $linksPlan = $false
            foreach ($destination in (Get-LinkDestinations -Lines $lines)) {
                foreach ($resolved in (Resolve-LinkTargets -Destination $destination -NoteNoExt $note.NoExt)) {
                    if ($resolved -ieq $planKey) { $linksPlan = $true }
                }
            }
            if (-not $linksPlan) {
                $problems.Add("conhecimento: nota ATIVO nao linka o plano [[$planKey]]")
                $knowledgeFailures.Add("$($note.Rel) -> $planKey (ausente)")
            }
        }

        foreach ($decisao in (Get-FrontmatterList -Lines $frontmatter -Key 'decisoes')) {
            $found = $false
            foreach ($source in $universe) {
                if ($source.Rel -ieq $note.Rel) { continue }
                $isDecisionArtifact = $source.Rel -like "$layoutArtifacts/decisoes/*"
                $isHandoff = $source.Rel -like "$layoutHandoffs/$reqOrigem/*"
                if (-not ($isDecisionArtifact -or $isHandoff)) { continue }
                $text = [System.IO.File]::ReadAllText($source.FullName, [System.Text.Encoding]::UTF8)
                if ($text.IndexOf($decisao, [System.StringComparison]::OrdinalIgnoreCase) -ge 0) {
                    $found = $true
                    break
                }
            }
            if (-not $found) {
                $problems.Add("conhecimento: decisao referenciada nao encontrada ($decisao)")
                $knowledgeFailures.Add("$($note.Rel): decisao $decisao ausente em decisoes/handoff de $reqOrigem")
            }
        }
    }

    if ($problems.Count -gt 0) {
        $failedFiles++
        Write-Host "FAIL $($note.Rel)" -ForegroundColor Red
        foreach ($problem in $problems) {
            Write-Host "  - $problem" -ForegroundColor Red
        }
    }
    else {
        $passedFiles++
        Write-Host "PASS $($note.Rel)" -ForegroundColor Green
    }
}

Write-Host ''
Write-Host 'Resumo do vault' -ForegroundColor Cyan
Write-Host "  raiz:                       $root"
Write-Host "  arquivos:                   $($notes.Count)"
Write-Host "  PASS:                       $passedFiles"
Write-Host "  FAIL:                       $failedFiles"
Write-Host "  sem frontmatter:            $($missingFrontmatter.Count)"
Write-Host "  links quebrados:            $($brokenLinks.Count)"
Write-Host "  links ambiguos:             $($ambiguousLinks.Count)"
Write-Host "  falhas de backlink:         $($backlinkFailures.Count)"
Write-Host "  falhas de conhecimento:     $($knowledgeFailures.Count)"
Write-Host "  basenames duplicados:       $($duplicateBasenames.Count) (informativo)"

if ($backlinkFailures.Count -gt 0) {
    Write-Host ''
    Write-Host 'Backlinks incompletos (O4)' -ForegroundColor Red
    foreach ($failure in $backlinkFailures) {
        Write-Host "  - $failure" -ForegroundColor Red
    }
}

if ($knowledgeFailures.Count -gt 0) {
    Write-Host ''
    Write-Host 'Falhas de conhecimento (O6)' -ForegroundColor Red
    foreach ($failure in $knowledgeFailures) {
        Write-Host "  - $failure" -ForegroundColor Red
    }
}

# --- O7: Canonicidade (PROTOCOL-DECISION-029) --------------------------------
# Verifica que todo documento derivado declarado em .ai/pua/protocol/canonicidade.md
# existe, e que todo documento canonico declarado tambem existe. Divergencia
# entre derivado e canonico e um bug, nao uma ambiguidade.
$canonicidadeFailures = @()
$canonicidadePath = Join-Path $root 'protocol/canonicidade.md'

if (Test-Path -LiteralPath $canonicidadePath) {
    $canText = Get-Content -LiteralPath $canonicidadePath -Raw -Encoding utf8

    # Documentos canonicos: linhas da secao 3 - primeira coluna com caminho .ai/...
    $canonicos = @()
    foreach ($m in [regex]::Matches($canText, '(?m)^\|\s*[^|]*\|\s*`(?<p>(?:protocol|agents|skills|framework|artifacts|runtime|handoffs|templates|plans)/[^`]+)`\s*\|')) {
        $canonicos += $m.Groups['p'].Value
    }

    # Documentos derivados: secao 4 principal (antes da 4.1).
    $derivados = @()
    $tabelaDerivados = ($canText -split '(?m)^###\s+4\.1')[0]
    foreach ($m in [regex]::Matches($tabelaDerivados, '(?m)^\|\s*`(?<p>(?:protocol|agents|skills|framework|artifacts|runtime|handoffs|templates|plans)/[^`]+)`\s*\|')) {
        $derivados += $m.Groups['p'].Value
    }

    # Documentos de visao geral (secao 4.1) - sem canonico de origem unico.
    $visaoGeral = @()
    if ($canText -match '(?s)###\s+4\.1(.*?)(?=\n#\s+5\.)') {
        foreach ($m in [regex]::Matches($Matches[1], '(?m)^\|\s*`(?<p>(?:protocol|agents|skills|framework)/[^`]+)`\s*\|')) {
            $visaoGeral += $m.Groups['p'].Value
        }
    }

    foreach ($p in ($canonicos + $derivados)) {
        $full = Join-Path $root ($p -replace '/', [System.IO.Path]::DirectorySeparatorChar)
        if (-not (Test-Path -LiteralPath $full)) {
            $canonicidadeFailures += "canonicidade: documento declarado inexistente -> $p"
        }
    }

    # Todo documento do framework (protocol/, agents/, skills/, framework/) deve estar
    # declarado na canonicidade - canonico, derivado ou de visao geral. Um documento
    # nao declarado nao e validado por nenhum gate.
    $declarados = @($canonicos + $derivados + $visaoGeral)
    $naoDeclarados = @()
    foreach ($dir in @('protocol', 'agents', 'skills', 'framework')) {
        $dirPath = Join-Path $root $dir
        if (-not (Test-Path -LiteralPath $dirPath)) { continue }
        foreach ($f in (Get-ChildItem -LiteralPath $dirPath -File -Filter '*.md' -Recurse)) {
            $rel = [System.IO.Path]::GetRelativePath($root, $f.FullName).Replace('\', '/')
            if ($rel -match '/references/' -or $rel -match '/decisoes/' -or $f.Name -eq 'INDEX.md' -or $f.Name -eq 'SKILL.md') { continue }
            if ($declarados -notcontains $rel) { $naoDeclarados += $rel }
        }
    }
    foreach ($rel in $naoDeclarados) {
        $canonicidadeFailures += "canonicidade: documento do framework nao declarado -> $rel"
    }

    Write-Host "  canonicidade:                $($canonicos.Count) canonicos, $($derivados.Count) derivados, $($visaoGeral.Count) visao geral"
    if ($naoDeclarados.Count -gt 0) {
        Write-Host "  nao declarados:               $($naoDeclarados.Count)"
    }
}
if ($canonicidadeFailures.Count -gt 0) {
    Write-Host ''
    Write-Host 'Falhas de canonicidade (O7)' -ForegroundColor Red
    foreach ($failure in $canonicidadeFailures) {
        Write-Host "  - $failure" -ForegroundColor Red
    }
}

if ($duplicateBasenames.Count -gt 0) {
    Write-Host ''
    Write-Host 'Basenames duplicados (informativo)' -ForegroundColor Yellow
    foreach ($duplicate in $duplicateBasenames) {
        Write-Host "  - $duplicate" -ForegroundColor Yellow
    }
}


$failureCount = $failedFiles + $missingFrontmatter.Count + $brokenLinks.Count + $ambiguousLinks.Count + $backlinkFailures.Count + $knowledgeFailures.Count + $canonicidadeFailures.Count
if ($failureCount -gt 0) {
    Write-Host ''
    Write-Host 'RESULTADO: FAIL' -ForegroundColor Red
    exit 1
}

Write-Host ''
Write-Host 'RESULTADO: PASS' -ForegroundColor Green
exit 0











