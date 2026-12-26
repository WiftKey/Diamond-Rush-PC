param(
    [Parameter(Mandatory=$true)][string]$LoveDir,
    [string]$Destination = (Join-Path $PSScriptRoot '..\DiamondRush-Win64'),
    [string]$RcEdit
)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$runtime = (Resolve-Path -LiteralPath $LoveDir).Path
$runner = Join-Path $runtime 'love.exe'
if (!(Test-Path -LiteralPath $runner)) {throw 'Expected love.exe in LoveDir'}
[void][IO.Directory]::CreateDirectory($Destination)
$dest = (Resolve-Path -LiteralPath $Destination).Path
if ($dest.StartsWith($PSScriptRoot+'\',[StringComparison]::OrdinalIgnoreCase) -or $dest -eq $PSScriptRoot) {
    throw 'Choose a destination outside the source tree'
}
$exe=Join-Path $dest 'DiamondRush.exe'
Copy-Item -LiteralPath $runner -Destination $exe -Force
if ($RcEdit) {
    & $RcEdit $exe --set-icon (Join-Path $PSScriptRoot 'packaging\DiamondRush.ico') --set-version-string ProductName 'Diamond Rush' --set-version-string CompanyName 'WiftKey' --set-version-string FileDescription 'Diamond Rush for Windows' --set-version-string OriginalFilename 'DiamondRush.exe' --set-product-version '1.0.0' --set-file-version '1.0.0'
    if ($LASTEXITCODE) {throw 'Resource editing failed'}
}
# Append the game after replacing the executable icon so the ZIP is never truncated.
$zip = [IO.MemoryStream]::new()
$pkg = [IO.Compression.ZipArchive]::new($zip,[IO.Compression.ZipArchiveMode]::Create,$true)
try {
    foreach ($file in Get-ChildItem -LiteralPath $PSScriptRoot -Recurse -File) {
        $key = $file.FullName.Substring($PSScriptRoot.Length+1).Replace('\','/')
        if ($key -match '^(assets/(original|sounds|ui)/|tests/fixtures/tibet3\.bin$|[a-zA-Z0-9_/.-]+\.(lua|glsl)$)') {
            [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($pkg,$file.FullName,$key)
        }
    }
} finally { $pkg.Dispose() }
$stream=[IO.File]::Open($exe,[IO.FileMode]::Append)
try { $zip.WriteTo($stream) } finally { $stream.Dispose(); $zip.Dispose() }
foreach ($name in 'love.dll','lua51.dll','mpg123.dll','msvcp120.dll','msvcr120.dll','OpenAL32.dll','SDL2.dll','license.txt'){
    Copy-Item -LiteralPath (Join-Path $runtime $name) -Destination $dest -Force
}
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'packaging\Readme.txt') -Destination $dest -Force
Write-Output $exe
