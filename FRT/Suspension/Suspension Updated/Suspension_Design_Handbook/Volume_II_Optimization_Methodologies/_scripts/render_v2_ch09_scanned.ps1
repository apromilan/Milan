# Render 2 targeted pages from Milliken & Milliken (Ch. 22 Dampers: road holding & valving)
Add-Type -AssemblyName System.Runtime.WindowsRuntime
$null = [Windows.Storage.StorageFile, Windows.Storage, ContentType=WindowsRuntime]
$null = [Windows.Data.Pdf.PdfDocument, Windows.Data.Pdf, ContentType=WindowsRuntime]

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
$imgDir = (Resolve-Path ".\Suspension_Design_Handbook\Volume_II_Optimization_Methodologies\_research\scanned_pages").Path
$folder = Await-Op ([Windows.Storage.StorageFolder]::GetFolderFromPathAsync($imgDir)) ([Windows.Storage.StorageFolder])

$fM = Get-ChildItem $kdir -File | Where-Object { $_.Name -like "*Milliken*" } | Select-Object -First 1
$sfM = Await-Op ([Windows.Storage.StorageFile]::GetFileFromPathAsync($fM.FullName)) ([Windows.Storage.StorageFile])
$pdfM = Await-Op ([Windows.Data.Pdf.PdfDocument]::LoadFromFileAsync($sfM)) ([Windows.Data.Pdf.PdfDocument])

# Milliken Ch 22 book pp. 810-811 -> PDF 424; book pp. 822-823 -> PDF 430
foreach ($p in @(424, 430)) {
    $page = $pdfM.GetPage([uint32]($p - 1))
    $fname = "Milliken_Ch22_Dampers_p{0:D3}.png" -f $p
    $outFile = Await-Op ($folder.CreateFileAsync($fname, [Windows.Storage.CreationCollisionOption]::ReplaceExisting)) ([Windows.Storage.StorageFile])
    $stream = Await-Op ($outFile.OpenAsync([Windows.Storage.FileAccessMode]::ReadWrite)) ([Windows.Storage.Streams.IRandomAccessStream])
    $opts = New-Object Windows.Data.Pdf.PdfPageRenderOptions
    $opts.DestinationWidth = [uint32]1400
    Await-Act ($page.RenderToStreamAsync($stream, $opts))
    $stream.Dispose(); $page.Dispose()
    Write-Output "Saved $fname"
}
