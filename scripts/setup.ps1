# Downloads and installs the vim config into ~/vimfiles.
# Anything it replaces is copied to <name>.bak first.
$ErrorActionPreference = "Stop"

$target = "$env:USERPROFILE\vimfiles"
$tmp = Join-Path $env:TEMP "vim-config-install"
$zip = Join-Path $tmp "main.zip"

if (Test-Path $tmp) {
    Remove-Item $tmp -Recurse -Force
}
New-Item -ItemType Directory -Path $tmp | Out-Null

Invoke-WebRequest -Uri "https://github.com/aldrsze/vim-config/archive/refs/heads/main.zip" -OutFile $zip
Expand-Archive -Path $zip -DestinationPath $tmp -Force

if (Test-Path $target) {
    Copy-Item $target "$target.bak" -Recurse -Force
    Remove-Item $target -Recurse -Force
    Write-Host "backed up $target -> $target.bak"
}

Copy-Item (Join-Path $tmp "vim-config-main\.vim") $target -Recurse -Force
Remove-Item $tmp -Recurse -Force
Write-Host "installed $target"
