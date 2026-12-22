$ErrorActionPreference = 'Stop'
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$chDir = "Suspension_Design_Handbook\Volume_III_Decoupled_Hydraulic\chapters"
$figDir = "Suspension_Design_Handbook\Volume_III_Decoupled_Hydraulic\figures"

# 1. Add Part II header to V3_Ch07 if not present
$ch7Path = Join-Path $chDir "V3_Ch07_modal_sweetspot_selection.md"
$ch7Txt = [System.IO.File]::ReadAllText($ch7Path, $utf8NoBom)
if ($ch7Txt -notmatch 'II\. RÉSZ') {
    $ch7Txt = "# II. RÉSZ — OPTIMALIZÁLÁSI MÓDSZERTANOK ÉS VERIFIKÁCIÓ (*VOLUME II MIRROR*)`r`n`r`n" + $ch7Txt
    [System.IO.File]::WriteAllText($ch7Path, $ch7Txt, $utf8NoBom)
    Write-Host "[OK] Added Part II header to V3_Ch07"
}

# 2. Tag all display equations $$...$$ sequentially per chapter as \tag{V3-X.Y}
$files = Get-ChildItem "$chDir\V3_Ch*.md" | Sort-Object Name
$totalEq = 0
foreach ($f in $files) {
    if ($f.Name -match 'V3_Ch(\d+)') {
        $chNum = [int]$Matches[1]
        if ($chNum -eq 0) { continue }
        $txt = [System.IO.File]::ReadAllText($f.FullName, $utf8NoBom)
        # Strip any existing \tag{V3-...} first for idempotency
        $txt = [regex]::Replace($txt, '\s*\\tag\{V3-[\d\.]+\}', '')
        $script:eqIdx = 0
        $txt = [regex]::Replace($txt, '(?s)\$\$(.+?)\$\$', {
            param($m)
            $script:eqIdx++
            $inner = $m.Groups[1].Value.Trim()
            "`$`$$inner \tag{V3-$chNum.$($script:eqIdx)}`$`$"
        })
        [System.IO.File]::WriteAllText($f.FullName, $txt, $utf8NoBom)
        $totalEq += $script:eqIdx
        Write-Host ("  [EQ] {0,-48} -> {1} numbered equations (V3-{2}.1..V3-{2}.{1})" -f $f.Name, $script:eqIdx, $chNum)
    }
}
Write-Host "Total numbered display equations: $totalEq"
