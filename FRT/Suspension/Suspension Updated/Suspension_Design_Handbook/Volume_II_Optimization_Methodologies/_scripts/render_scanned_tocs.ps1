# Render selected pages from scanned PDFs in Könyvek/Könyvek/ using WinRT Windows.Data.Pdf
Add-Type -AssemblyName System.Runtime.WindowsRuntime
$null = [Windows.Storage.StorageFile, Windows.Storage, ContentType=WindowsRuntime]
$null = [Windows.Data.Pdf.PdfDocument, Windows.Data.Pdf, ContentType=WindowsRuntime]
$null = [Windows.Storage.Streams.InMemoryRandomAccessStream, Windows.Storage.Streams, ContentType=WindowsRuntime]

$asTaskGeneric = ([System.WindowsRuntimeSystemExtensions].GetMethods() | Where-Object {
    $_.Name -eq 'AsTask' -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperation`1'
})[0]
$asTaskAction = ([System.WindowsRuntimeSystemExtensions].GetMethods() | Where-Object {
    $_.Name -eq 'AsTask' -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncAction'
})[0]

function Await-Op($WinRtTask, $ResultType) {
    $netTask = $asTaskGeneric.MakeGenericMethod($ResultType).Invoke($null, @($WinRtTask))
    $netTask.Wait(-1) | Out-Null
    return $netTask.Result
}
function Await-Act($WinRtTask) {
    $netTask = $asTaskAction.Invoke($null, @($WinRtTask))
    $netTask.Wait(-1) | Out-Null
}

$kdir = (Resolve-Path ".\Könyvek\Könyvek").Path
$outDir = (Resolve-Path ".\Suspension_Design_Handbook\Volume_II_Optimization_Methodologies\_research").Path
$imgDir = Join-Path $outDir "scanned_pages"
if (!(Test-Path $imgDir)) { New-Item -ItemType Directory -Path $imgDir | Out-Null }

function Render-PdfPages($pattern, $pages, $prefix) {
    $f = Get-ChildItem $kdir -File | Where-Object { $_.Name -like "*$pattern*" } | Select-Object -First 1
    if (!$f) { Write-Output "NOT FOUND: $pattern"; return }
    Write-Output "Rendering $($f.Name) pages $($pages -join ',')..."
    $sf = Await-Op ([Windows.Storage.StorageFile]::GetFileFromPathAsync($f.FullName)) ([Windows.Storage.StorageFile])
    $pdf = Await-Op ([Windows.Data.Pdf.PdfDocument]::LoadFromFileAsync($sf)) ([Windows.Data.Pdf.PdfDocument])
    foreach ($p in $pages) {
        if ($p -lt 1 -or $p -gt $pdf.PageCount) { continue }
        $page = $pdf.GetPage([uint32]($p - 1))
        $outPath = Join-Path $imgDir ("{0}_p{1:D3}.png" -f $prefix, $p)
        $folder = Await-Op ([Windows.Storage.StorageFolder]::GetFolderFromPathAsync($imgDir)) ([Windows.Storage.StorageFolder])
        $outFile = Await-Op ($folder.CreateFileAsync(("{0}_p{1:D3}.png" -f $prefix, $p), [Windows.Storage.CreationCollisionOption]::ReplaceExisting)) ([Windows.Storage.StorageFile])
        $stream = Await-Op ($outFile.OpenAsync([Windows.Storage.FileAccessMode]::ReadWrite)) ([Windows.Storage.Streams.IRandomAccessStream])
        $opts = New-Object Windows.Data.Pdf.PdfPageRenderOptions
        $opts.DestinationWidth = [uint32]1200
        Await-Act ($page.RenderToStreamAsync($stream, $opts))
        $stream.Dispose()
        $page.Dispose()
        Write-Output "  Saved $outPath"
    }
}

# Render TOC pages of scanned reference books (2-3 pages each)
Render-PdfPages "Theory of ground vehicles" @(8, 9, 10) "Wong_TOC"
Render-PdfPages "THE AUTOMOTIVE CHASSIS" @(6, 7, 8) "Reimpell_TOC"
Render-PdfPages "Competition_Car_Suspension" @(4, 5) "Staniforth_TOC"
Render-PdfPages "tune-to-win" @(4, 5) "Smith_TuneToWin_TOC"
Write-Output "WINRT_RENDER_DONE"
