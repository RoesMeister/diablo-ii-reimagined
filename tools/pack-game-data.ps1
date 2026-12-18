param(
    [Parameter(Mandatory)] [string] $DataDirectory,
    [Parameter(Mandatory)] [string] $OutputDirectory
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$data = (Get-Item -LiteralPath $DataDirectory).FullName
$output = (Get-Item -LiteralPath $OutputDirectory).FullName
if (!(Test-Path -LiteralPath (Join-Path $data 'global/palette/act1/pal.dat') -PathType Leaf)) {
    throw 'Select the exported data directory containing global, local and optionally hd.'
}
if ($output -eq $data -or $output.StartsWith($data.TrimEnd('\', '/') + [IO.Path]::DirectorySeparatorChar,
        [StringComparison]::OrdinalIgnoreCase)) {
    throw 'Select an output directory outside the exported data directory.'
}
$archivePath = Join-Path $output 'data.zip'
if (Test-Path -LiteralPath $archivePath) {
    throw 'data.zip already exists in the output directory.'
}
$movies = (Join-Path $data 'global/video') + [IO.Path]::DirectorySeparatorChar
$sources = @(Get-ChildItem -LiteralPath $data -Recurse -File | Where-Object {
    !$_.FullName.StartsWith($movies, [StringComparison]::OrdinalIgnoreCase)
})
$seen = [Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
$pending = Join-Path $output ('data-' + [guid]::NewGuid().ToString('N') + '.pending')
try {
    $archive = [IO.Compression.ZipFile]::Open($pending, [IO.Compression.ZipArchiveMode]::Create)
    try {
        $packed = 0
        foreach ($file in $sources) {
            $relative = $file.FullName.Substring($data.Length).TrimStart('\', '/').Replace('\', '/')
            $entry = 'data/' + $relative.ToLowerInvariant()
            if ([Text.Encoding]::UTF8.GetByteCount($entry) -ge 1024 -or !$seen.Add($entry)) {
                throw "Unsupported or duplicate archive path: $relative"
            }
            [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
                $archive, $file.FullName, $entry, [IO.Compression.CompressionLevel]::NoCompression)
            $packed++
            if ($packed % 512 -eq 0) {
                Write-Progress -Activity 'Packing game data' -Status "$packed / $($sources.Count) files" `
                    -PercentComplete (100 * $packed / $sources.Count)
            }
        }
    } finally { $archive.Dispose() }
    [IO.File]::Move($pending, $archivePath)
} finally {
    Write-Progress -Activity 'Packing game data' -Completed
    if (Test-Path -LiteralPath $pending) {
        Remove-Item -LiteralPath $pending
    }
}
Get-Item -LiteralPath $archivePath
