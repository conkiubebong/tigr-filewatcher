# Build and run tigr-filewatcher tests (Windows x64).
#   powershell -NoProfile -ExecutionPolicy Bypass -File tests\run_tests.ps1 [-Out <dir>]
param(
    [string]$Compiler = 'e:\github\Tigr\work\release\v0.2.4\payload\daomai.exe',
    [string]$Out = ''
)
$ErrorActionPreference = 'Stop'
$Root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$Win32 = 'E:\github\tigr-win32'
if ($Out -eq '') { $Out = Join-Path $Root 'out' }
New-Item -ItemType Directory -Force $Out | Out-Null

Write-Host "Building test_filewatcher.exe ..."
& $Compiler build "$Root\tests\test_filewatcher.tg" --release `
    --path $Root --path $Win32 `
    -o (Join-Path $Out 'test_filewatcher.exe')
if ($LASTEXITCODE -ne 0) { Write-Host 'build failed'; exit 1 }

$Scratch = Join-Path $Out 'test_work'
New-Item -ItemType Directory -Force $Scratch | Out-Null

Write-Host "Running tests ..."
& (Join-Path $Out 'test_filewatcher.exe') $Scratch
$code = $LASTEXITCODE
Remove-Item -Recurse -Force $Scratch -ErrorAction SilentlyContinue
exit $code
