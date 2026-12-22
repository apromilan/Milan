$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Runtime.WindowsRuntime
$null = [Windows.Storage.StorageFile, Windows.Storage, ContentType=WindowsRuntime]
$null = [Windows.Data.Pdf.PdfDocument, Windows.Data.Pdf, ContentType=WindowsRuntime]
$null = [Windows.Storage.Streams.InMemoryRandomAccessStream, Windows.Storage.Streams, ContentType=WindowsRuntime]
$null = [Windows.Storage.Streams.DataReader, Windows.Storage.Streams, ContentType=WindowsRuntime]

function Await($WinRtTask, $ResultType) {
    $asTask = ([System.WindowsRuntimeSystemExtensions].GetMethods() | Where-Object {
        $_.Name -eq 'AsTask' -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperation`1'
    })[0].MakeGenericMethod($ResultType)
    $netTask = $asTask.Invoke($null, @($WinRtTask))
    $netTask.Wait(-1) | Out-Null
    return $netTask.Result
}

function AwaitAction($WinRtAction) {
    $asTask = ([System.WindowsRuntimeSystemExtensions].GetMethods() | Where-Object {
        $_.Name -eq 'AsTask' -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncAction'
    })[0]
    $netTask = $asTask.Invoke($null, @($WinRtAction))
    $netTask.Wait(-1) | Out-Null
}

$pdfPath = (Resolve-Path "Suspension_Design_Handbook\Volume_III_Decoupled_Hydraulic\Formula_Student_Decoupled_and_Hydraulic_Suspension_Vol3.pdf").Path
$outDir  = "Suspension_Design_Handbook\Volume_III_Decoupled_Hydraulic\_research\pdf_preview"
if (-not (Test-Path $outDir)) { New-Item -ItemType Directory -Path $outDir | Out-Null }

$file = Await ([Windows.Storage.StorageFile]::GetFileFromPathAsync($pdfPath)) ([Windows.Storage.StorageFile])
$doc  = Await ([Windows.Data.Pdf.PdfDocument]::LoadFromFileAsync($file)) ([Windows.Data.Pdf.PdfDocument])
$nPages = [int]$doc.PageCount
Write-Host "PDF PageCount: $nPages"

# Render Cover (1), TOC (2), Nomenclature/Glossary (~7), Equation-heavy (~25%), Figure/Circuit-heavy (~50%), and Last page (Bibliography)
$pNom = [Math]::Min(7, $nPages)
$pEq  = [int][math]::Floor($nPages * 0.25)
$pFig = [int][math]::Floor($nPages * 0.50)
$pagesToRender = @(1, 2, $pNom, $pEq, $pFig, $nPages) | Select-Object -Unique

foreach ($p in $pagesToRender) {
    $page = $doc.GetPage($p - 1)
    $stream = New-Object Windows.Storage.Streams.InMemoryRandomAccessStream
    $opts = New-Object Windows.Data.Pdf.PdfPageRenderOptions
    $opts.DestinationWidth = 1100
    AwaitAction ($page.RenderToStreamAsync($stream, $opts))
    $stream.Seek(0)
    $reader = New-Object Windows.Storage.Streams.DataReader($stream)
    $len = [uint32]$stream.Size
    $null = Await ($reader.LoadAsync($len)) ([uint32])
    $bytes = New-Object byte[] $len
    $reader.ReadBytes($bytes)
    $outPng = Join-Path $outDir ("page_{0:D3}.png" -f $p)
    [System.IO.File]::WriteAllBytes($outPng, $bytes)
    $page.Dispose()
    Write-Host "  [OK] Rendered page $p -> $outPng"
}
