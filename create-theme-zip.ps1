# Creates a Shopify theme package zip using Shopify CLI (recommended for validator compatibility)
# Run: powershell -ExecutionPolicy Bypass -File .\create-theme-zip.ps1

$themeDir = $PSScriptRoot
Set-Location $themeDir

if (-not (Get-Command shopify -ErrorAction SilentlyContinue)) {
  Write-Error "Shopify CLI is not installed or not in PATH."
  exit 1
}

$existing = Get-ChildItem -Path $themeDir -Filter "*.zip" -File
$existing | Where-Object { $_.Name -match "premium-d2c-fashion-theme\.zip|^Premium D2C Fashion-.*\.zip$" } | Remove-Item -Force

shopify theme package --path .

$zip = Get-ChildItem -Path $themeDir -Filter "Premium D2C Fashion-*.zip" -File | Sort-Object LastWriteTime -Descending | Select-Object -First 1
if (-not $zip) {
  Write-Error "Packaging completed, but zip file was not found."
  exit 1
}

Write-Host "Created: $($zip.FullName)"
Write-Host "Upload this zip file to Shopify."
