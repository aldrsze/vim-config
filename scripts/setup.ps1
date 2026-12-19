# Copies the vim config into place.
# Anything it replaces is copied to <name>.bak first.
$ErrorActionPreference = "Stop"

$scripts = Split-Path -Parent $MyInvocation.MyCommand.Path
$repo = Split-Path -Parent $scripts
$target = "$env:USERPROFILE\vimfiles"

if (Test-Path $target) {
    Copy-Item $target "$target.bak" -Recurse -Force
    Remove-Item $target -Recurse -Force
    Write-Host "backed up $target -> $target.bak"
}

Copy-Item "$repo\.vim" $target -Recurse -Force
Write-Host "installed $target"
Read-Host "Press Enter to close"
