# Static preview for Smart2076 (dashboard, room, assets).
# Usage: .\serve.ps1   or   .\serve.ps1 -Port 9000
# If execution is blocked: powershell -ExecutionPolicy Bypass -File .\serve.ps1
param(
  [int]$Port = 8765
)

$ErrorActionPreference = "Stop"
$root = $PSScriptRoot
if (-not $root) {
  $root = Split-Path -Parent $MyInvocation.MyCommand.Path
}
Set-Location -LiteralPath $root
$uri = "http://localhost:$Port/"

function Write-Info($msg) {
  Write-Host $msg -ForegroundColor Cyan
}

if (Get-Command python -ErrorAction SilentlyContinue) {
  Write-Info "Serving $root"
  Write-Info "Open: $uri"
  python -m http.server $Port
  exit $LASTEXITCODE
}

if (Get-Command py -ErrorAction SilentlyContinue) {
  Write-Info "Serving $root (Python launcher)"
  Write-Info "Open: $uri"
  py -3 -m http.server $Port
  exit $LASTEXITCODE
}

if (Get-Command npx -ErrorAction SilentlyContinue) {
  Write-Info "Serving $root (npx serve)"
  Write-Info "Open: $uri"
  npx --yes serve -l $Port
  exit $LASTEXITCODE
}

Write-Host "No python, py, or npx found in PATH. Install Python 3 or Node.js, then run this script again." -ForegroundColor Yellow
exit 1
