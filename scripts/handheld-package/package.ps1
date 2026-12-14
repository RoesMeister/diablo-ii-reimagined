param(
    [Parameter(Mandatory)] [string] $Version,
    [Parameter(Mandatory)] [string] $Binary,
    [Parameter(Mandatory)] [string] $PatchNotes,
    [Parameter(Mandatory)] [string] $OutputDirectory,
    [string] $Cover,
    [string] $Marquee = (Join-Path $PSScriptRoot 'Diablo II Reimagined-marquee.png'),
    [string] $Thumbnail,
    [string] $Preview,
    [string] $WarlockIdle
)
$ErrorActionPreference = 'Stop'
if ($Version -notmatch '^V[0-9]+\.[0-9]+$') {
    throw 'Expected a version such as V0.2001.'
}
$root = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
$binaryPath = (Resolve-Path -LiteralPath $Binary).Path
$notesPath = (Resolve-Path -LiteralPath $PatchNotes).Path
$out = (Resolve-Path -LiteralPath $OutputDirectory).Path
$archive = Join-Path $out "Diablo II $Version.zip"
if (Test-Path -LiteralPath $archive) {
    throw "Archive already exists: $archive"
}
Add-Type -AssemblyName System.IO.Compression.FileSystem
$files = [ordered]@{
    'INSTALL.md' = (Join-Path $PSScriptRoot 'INSTALL.md')
    'PATCH-NOTES.txt' = $notesPath
    'Diablo II.sh' = (Join-Path $PSScriptRoot 'Diablo II.sh')
    'diablo-ii/diablo-ii' = $binaryPath
    'diablo-ii/licenses/LICENSE.txt' = (Join-Path $root 'LICENSE')
    'diablo-ii/licenses/THIRD-PARTY-NOTICES.txt' = (Join-Path $root 'THIRD-PARTY-NOTICES.md')
}
if ($Cover) {
    $files['images/Diablo II.png'] = (Resolve-Path -LiteralPath $Cover).Path
}
if ($Marquee) {
    $files['images/Diablo II-marquee.png'] = (Resolve-Path -LiteralPath $Marquee).Path
}
if ($Thumbnail) {
    $files['images/Diablo II-thumb.png'] = (Resolve-Path -LiteralPath $Thumbnail).Path
}
if ($Preview) {
    $files['videos/Diablo II-video.mp4'] = (Resolve-Path -LiteralPath $Preview).Path
}
if ($WarlockIdle) {
    $files['diablo-ii/warlock-town-idle.d2rw'] = (Resolve-Path -LiteralPath $WarlockIdle).Path
}
foreach ($source in $files.Values) {
    if (!(Test-Path -LiteralPath $source -PathType Leaf)) {
        throw "Packaging input is missing: $source"
    }
}
$pending = "$archive.pending"
$zip = [IO.Compression.ZipFile]::Open($pending, 'Create')
try {
    foreach ($entry in $files.GetEnumerator()) {
        $null = [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $entry.Value, $entry.Key)
    }
} finally {
    $zip.Dispose()
}
$zip = [IO.Compression.ZipFile]::OpenRead($pending)
try {
    if ($zip.Entries.Count -ne $files.Count) {
        throw 'Unexpected archive contents.'
    }
    foreach ($entry in $files.GetEnumerator()) {
        $stream = $zip.GetEntry($entry.Key).Open()
        try {
            $actual = [Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($stream))
        } finally {
            $stream.Dispose()
        }
        if ($actual -ne (Get-FileHash -LiteralPath $entry.Value).Hash) {
            throw "Archive entry did not verify: $($entry.Key)"
        }
    }
} finally {
    $zip.Dispose()
}
Move-Item -LiteralPath $pending -Destination $archive
Get-Item -LiteralPath $archive
