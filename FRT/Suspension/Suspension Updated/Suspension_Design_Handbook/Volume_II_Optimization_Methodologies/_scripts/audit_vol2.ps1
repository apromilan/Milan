$ErrorActionPreference = 'Stop'
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$chDir = "Suspension_Design_Handbook\Volume_II_Optimization_Methodologies\chapters"
$figDir = "Suspension_Design_Handbook\Volume_II_Optimization_Methodologies\figures"
$files = Get-ChildItem "$chDir\V2_Ch*.md" | Sort-Object Name

$forbidden = @(
    'Suspension 2027', 'Suspension Updated', 'Optimalization', 'KinematicTools',
    'Technical_Documentation', 'gecimeleg', 'Ezt_majd', 'feismo', 'ilide',
    'pdfcoffee', 'dokumen\.pub', 'vdoc\.pub', 'Ch10_', 'I\.\s*kötet.*10\.\s*fejezet'
)

Write-Host "=== VOLUME II CLEAN-ROOM & CONSISTENCY AUDIT ==="
$violations = 0
$totalEq = 0
$totalFig = 0
$totalTables = 0
$totalWords = 0
$summary = @()

foreach ($f in $files) {
    $txt = [System.IO.File]::ReadAllText($f.FullName, $utf8NoBom)
    $chViol = 0
    foreach ($pat in $forbidden) {
        $m = [regex]::Matches($txt, $pat, [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
        if ($m.Count -gt 0) {
            Write-Host "  [VIOLATION] $($f.Name): pattern '$pat' matched $($m.Count)x" -ForegroundColor Red
            $chViol += $m.Count
            $violations += $m.Count
        }
    }
    $eqCount  = [regex]::Matches($txt, '(?s)\$\$.*?\$\$').Count
    $figCount = [regex]::Matches($txt, '!\[V2-\d+\.\d+\. ábra\]\(\.\./figures/fig_v2_\d+_\d+\.png\)').Count
    $tblCount = [regex]::Matches($txt, '(?m)^\|[\s:-]+\|[\s:-]+\|').Count
    $words    = ($txt -split '\s+').Count
    $phLeft   = [regex]::Matches($txt, '\[FIGURE V2-').Count

    $totalEq += $eqCount
    $totalFig += $figCount
    $totalTables += $tblCount
    $totalWords += $words

    $summary += [PSCustomObject]@{
        Chapter = $f.Name
        Words   = $words
        Eqs     = $eqCount
        Tables  = $tblCount
        Figures = $figCount
        Placeholders = $phLeft
        Violations = $chViol
    }
}

$summary | Format-Table -AutoSize
Write-Host "TOTALS: Words=$totalWords | DisplayEqs=$totalEq | Tables=$totalTables | Figures=$totalFig | CleanRoomViolations=$violations"

# Verify all 18 figure PNGs and SVGs exist
$pngs = Get-ChildItem "$figDir\fig_v2_*.png" -ErrorAction SilentlyContinue
$svgs = Get-ChildItem "$figDir\fig_v2_*.svg" -ErrorAction SilentlyContinue
Write-Host "FIGURE FILES: PNG=$($pngs.Count)/18 | SVG=$($svgs.Count)/18"
