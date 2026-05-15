$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
$targetDir = Join-Path $repoRoot "bbcbasic-z80"
$tmpDir = Join-Path ([System.IO.Path]::GetTempPath()) "mz80-bbcbasic-z80-sync"
$upstream = "https://github.com/jblang/bbcbasic-z80.git"

if (Test-Path $tmpDir) {
  Remove-Item -Recurse -Force $tmpDir
}

git clone --depth 1 $upstream $tmpDir

Get-ChildItem -Force $targetDir | Where-Object { $_.Name -ne ".gitignore" } | Remove-Item -Recurse -Force

Get-ChildItem -Force $tmpDir | Where-Object { $_.Name -ne ".git" } | ForEach-Object {
  Copy-Item $_.FullName -Destination (Join-Path $targetDir $_.Name) -Recurse -Force
}

if (Test-Path $tmpDir) {
  Remove-Item -Recurse -Force $tmpDir
}

Write-Host "Synced bbcbasic-z80 from $upstream"
