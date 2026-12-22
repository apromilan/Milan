# Get exact file metadata and WinRT PDF page counts for Könyvek Decoupled/
Add-Type -AssemblyName System.Runtime.WindowsRuntime
$null = [Windows.Storage.StorageFile, Windows.Storage, ContentType=WindowsRuntime]
$null = [Windows.Data.Pdf.PdfDocument, Windows.Data.Pdf, ContentType=WindowsRuntime]

$asTaskGeneric = ([System.WindowsRuntimeSystemExtensions].GetMethods() | Where-Object {
    $_.Name -eq 'AsTask' -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperation`1'
})[0]

function Await-Op($WinRtTask, $ResultType) {
    $netTask = $asTaskGeneric.MakeGenericMethod($ResultType).Invoke($null, @($WinRtTask))
    $netTask.Wait(-1) | Out-Null
    return $netTask.Result
}

$srcDir = (Resolve-Path ".\Könyvek Decoupled").Path
$resDir = Join-Path (Resolve-Path ".\Suspension_Design_Handbook").Path "Volume_III_Decoupled_Hydraulic\_research"
if (!(Test-Path $resDir)) { New-Item -ItemType Directory -Path $resDir -Force | Out-Null }

$files = Get-ChildItem -Path $srcDir -Recurse -File | Sort-Object FullName
$rows = @()
foreach ($f in $files) {
    $pages = -1
    if ($f.Extension.ToLower() -eq ".pdf") {
        try {
            $sf = Await-Op ([Windows.Storage.StorageFile]::GetFileFromPathAsync($f.FullName)) ([Windows.Storage.StorageFile])
            $pdf = Await-Op ([Windows.Data.Pdf.PdfDocument]::LoadFromFileAsync($sf)) ([Windows.Data.Pdf.PdfDocument])
            $pages = [int]$pdf.PageCount
        } catch {
            $pages = -1
        }
    }
    $rows += [PSCustomObject]@{
        FileName = $f.Name
        FullPath = $f.FullName
        Ext      = $f.Extension
        SizeMB   = [math]::Round($f.Length / 1MB, 3)
        Pages    = $pages
    }
}

$csvPath = Join-Path $resDir "decoupled_meta.csv"
$rows | Export-Csv -Path $csvPath -NoTypeInformation -Encoding UTF8
Write-Output "Saved metadata for $($rows.Count) files to $csvPath"
$rows | Format-Table FileName, Ext, SizeMB, Pages -AutoSize
