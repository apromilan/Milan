# Render 3 targeted pages from Reimpell, Stoll & Betzler (The Automotive Chassis) Ch. 1.2.6 Multi-link suspension (book pp. 19-21)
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

$f = Get-ChildItem $kdir -File | Where-Object { $_.Name -like "*THE AUTOMOTIVE CHASSIS*" } | Select-Object -First 1
$sf = Await-Op ([Windows.Storage.StorageFile]::GetFileFromPathAsync($f.FullName)) ([Windows.Storage.StorageFile])
$pdf = Await-Op ([Windows.Data.Pdf.PdfDocument]::LoadFromFileAsync($sf)) ([Windows.Data.Pdf.PdfDocument])
$folder = Await-Op ([Windows.Storage.StorageFolder]::GetFolderFromPathAsync($imgDir)) ([Windows.Storage.StorageFolder])

# TOC p. v was PDF 6, preface xi -> PDF ~12, book p. 1 -> PDF ~14 => book pp. 19-21 -> PDF 32..34
foreach ($p in @(32, 33, 34)) {
    $page = $pdf.GetPage([uint32]($p - 1))
    $fname = "Reimpell_Multilink_p{0:D3}.png" -f $p
    $outFile = Await-Op ($folder.CreateFileAsync($fname, [Windows.Storage.CreationCollisionOption]::ReplaceExisting)) ([Windows.Storage.StorageFile])
    $stream = Await-Op ($outFile.OpenAsync([Windows.Storage.FileAccessMode]::ReadWrite)) ([Windows.Storage.Streams.IRandomAccessStream])
    $opts = New-Object Windows.Data.Pdf.PdfPageRenderOptions
    $opts.DestinationWidth = [uint32]1200
    Await-Act ($page.RenderToStreamAsync($stream, $opts))
    $stream.Dispose(); $page.Dispose()
    Write-Output "Saved $fname"
}
