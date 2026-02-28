# Creates a Shopify theme zip with CORRECT structure for submission
# Run: powershell -ExecutionPolicy Bypass -File .\create-theme-zip.ps1

$themeDir = $PSScriptRoot
$zipPath = Join-Path $themeDir "premium-d2c-fashion-theme.zip"

if (Test-Path $zipPath) { Remove-Item $zipPath -Force }

# Must zip CONTENTS of theme folder so config/ is at zip ROOT (not inside parent folder)
Set-Location $themeDir

$toZip = @("config", "layout", "sections", "snippets", "templates", "assets", "locales")
Compress-Archive -Path $toZip -DestinationPath $zipPath -Force

Write-Host "Created: $zipPath"
Write-Host "Upload to Shopify. Do NOT zip the parent folder - only these folders."
