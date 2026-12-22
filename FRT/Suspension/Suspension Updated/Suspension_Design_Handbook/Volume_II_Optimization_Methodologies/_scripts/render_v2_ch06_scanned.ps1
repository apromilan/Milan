# Render 4 targeted pages from Milliken & Milliken (Ch. 16 Rising Rate / Ride Rates) and Katz (Ch. 6 Ground Effect)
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

# 1. Milliken & Milliken (1995) - Ch. 16 (2-up scan, 465 PDF pages -> book pp. 594-598 ~ PDF 308-310)
$fM = Get-ChildItem $kdir -File | Where-Object { $_.Name -like "*Milliken*" } | Select-Object -First 1
$sfM = Await-Op ([Windows.Storage.StorageFile]::GetFileFromPathAsync($fM.FullName)) ([Windows.Storage.StorageFile])
$pdfM = Await-Op ([Windows.Data.Pdf.PdfDocument]::LoadFromFileAsync($sfM)) ([Windows.Data.Pdf.PdfDocument])
foreach ($p in @(308, 309)) {
    $page = $pdfM.GetPage([uint32]($p - 1))
    $fname = "Milliken_Ch16_p{0:D3}.png" -f $p
    $outFile = Await-Op ($folder.CreateFileAsync($fname, [Windows.Storage.CreationCollisionOption]::ReplaceExisting)) ([Windows.Storage.StorageFile])
    $stream = Await-Op ($outFile.OpenAsync([Windows.Storage.FileAccessMode]::ReadWrite)) ([Windows.Storage.Streams.IRandomAccessStream])
    $opts = New-Object Windows.Data.Pdf.PdfPageRenderOptions
    $opts.DestinationWidth = [uint32]1400
    Await-Act ($page.RenderToStreamAsync($stream, $opts))
    $stream.Dispose(); $page.Dispose()
    Write-Output "Saved $fname"
}

# 2. Katz (1995) - Race Car Aerodynamics, Ch. 6 Ground Effect (book pp. 202-204 -> PDF ~206-207)
$fK = Get-ChildItem $kdir -File | Where-Object { $_.Name -like "*Race Car Aerodynamics*" } | Select-Object -First 1
$sfK = Await-Op ([Windows.Storage.StorageFile]::GetFileFromPathAsync($fK.FullName)) ([Windows.Storage.StorageFile])
$pdfK = Await-Op ([Windows.Data.Pdf.PdfDocument]::LoadFromFileAsync($sfK)) ([Windows.Data.Pdf.PdfDocument])
foreach ($p in @(206, 208)) {
    $page = $pdfK.GetPage([uint32]($p - 1))
    $fname = "Katz_Ch6_GroundEffect_p{0:D3}.png" -f $p
    $outFile = Await-Op ($folder.CreateFileAsync($fname, [Windows.Storage.CreationCollisionOption]::ReplaceExisting)) ([Windows.Storage.StorageFile])
    $stream = Await-Op ($outFile.OpenAsync([Windows.Storage.FileAccessMode]::ReadWrite)) ([Windows.Storage.Streams.IRandomAccessStream])
    $opts = New-Object Windows.Data.Pdf.PdfPageRenderOptions
    $opts.DestinationWidth = [uint32]1200
    Await-Act ($page.RenderToStreamAsync($stream, $opts))
    $stream.Dispose(); $page.Dispose()
    Write-Output "Saved $fname"
}
