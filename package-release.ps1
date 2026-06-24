# Build a WordPress-ready release zip from the plugin folder.
# Output: dist/hifibots-ai-agents-{version}.zip

$ErrorActionPreference = "Stop"

$pluginDir = Join-Path $PSScriptRoot "hifibots-ai-agents"
$mainFile = Join-Path $pluginDir "hifibots-ai-agents.php"

if (-not (Test-Path $mainFile)) {
    throw "Plugin not found at $pluginDir - run SYNC.md steps first."
}

$versionLine = Select-String -Path $mainFile -Pattern "^\s*\*\s*Version:\s*([\d.]+)" | Select-Object -First 1
if (-not $versionLine) {
    throw "Could not read Version from $mainFile"
}
$version = $versionLine.Matches.Groups[1].Value

$distDir = Join-Path $PSScriptRoot "dist"
$zipName = "hifibots-ai-agents-$version.zip"
$zipPath = Join-Path $distDir $zipName
$stagingDir = Join-Path $env:TEMP "hifibots-ai-agents-pack-$version"

if (Test-Path $stagingDir) { Remove-Item -Recurse -Force $stagingDir }
New-Item -ItemType Directory -Force -Path $stagingDir | Out-Null
Copy-Item -Path $pluginDir -Destination (Join-Path $stagingDir "hifibots-ai-agents") -Recurse

if (-not (Test-Path $distDir)) { New-Item -ItemType Directory -Force -Path $distDir | Out-Null }
if (Test-Path $zipPath) { Remove-Item -Force $zipPath }

Compress-Archive -Path (Join-Path $stagingDir "hifibots-ai-agents") -DestinationPath $zipPath -Force
Remove-Item -Recurse -Force $stagingDir

Write-Host "Built $zipPath (v$version)"
Write-Host "Upload via wp-admin or distribution API (slug: hifi-wp-publisher)"
