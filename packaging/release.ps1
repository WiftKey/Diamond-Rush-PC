param(
    [Parameter(Mandatory=$true)][string]$LoveDir,
    [Parameter(Mandatory=$true)][string]$ISCC,
    [string]$RcEdit,
    [string]$Destination = (Join-Path $PSScriptRoot '..\..\Release')
)
$ErrorActionPreference='Stop'
$root=(Get-Item "$PSScriptRoot\..").FullName
$out=[IO.Directory]::CreateDirectory($Destination).FullName
$payload=Join-Path $out 'Portable\DiamondRush'
& "$root\build.ps1" -LoveDir $LoveDir -Destination $payload -RcEdit $RcEdit
$files=Get-ChildItem -LiteralPath $payload -Force
if ($files.Count -ne 10) {throw "Use a clean output folder. Expected 10 game files."}
$zip=Join-Path $out 'DiamondRush-Portable-Win64.zip'
Compress-Archive -LiteralPath $payload -DestinationPath $zip -Force
& $ISCC '/Qp' "/DPayload=$payload" "/DOutFolder=$out" "$PSScriptRoot\DiamondRush.iss"
if ($LASTEXITCODE) {throw "ISCC exited with $LASTEXITCODE"}
