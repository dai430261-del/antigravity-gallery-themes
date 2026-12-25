[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$ErrorActionPreference = "Stop"

$RepoOwner = "dai430261-del"
$RepoName  = "antigravity-gallery-themes"
$ZipUrl    = "https://github.com/$RepoOwner/$RepoName/archive/refs/heads/main.zip"

$PluginsDir = Join-Path $HOME ".gemini\config\plugins"
$TargetDir  = Join-Path $PluginsDir "gallery-themes"
$TempRoot   = Join-Path $env:TEMP ("ag-gallery-" + [guid]::NewGuid().ToString("N"))
$ZipPath    = Join-Path $TempRoot "repo.zip"
$ExtractDir = Join-Path $TempRoot "extract"

try {
    New-Item -ItemType Directory -Force -Path $TempRoot, $ExtractDir, $PluginsDir | Out-Null
    Write-Host "Downloading Gallery Themes from $ZipUrl ..." -ForegroundColor Cyan
    Invoke-WebRequest -Uri $ZipUrl -OutFile $ZipPath -UseBasicParsing

    Write-Host "Extracting archive..." -ForegroundColor Cyan
    Expand-Archive -Path $ZipPath -DestinationPath $ExtractDir -Force

    $ExtractedRoot = Get-ChildItem -Path $ExtractDir -Directory | Select-Object -First 1
    if (-not $ExtractedRoot) {
        throw "Failed to locate extracted repository folder."
    }

    New-Item -ItemType Directory -Force -Path $TargetDir | Out-Null
    foreach ($item in @("plugin.json", "README.md", "LICENSE")) {
        $srcItem = Join-Path $ExtractedRoot.FullName $item
        if (Test-Path $srcItem) {
            Copy-Item -Path $srcItem -Destination (Join-Path $TargetDir $item) -Force
        }
    }
    foreach ($dir in @("themes", "assets")) {
        $srcSub = Join-Path $ExtractedRoot.FullName $dir
        $dstSub = Join-Path $TargetDir $dir
        if (Test-Path $srcSub) {
            New-Item -ItemType Directory -Force -Path $dstSub | Out-Null
            Copy-Item -Path (Join-Path $srcSub "*") -Destination $dstSub -Recurse -Force
        }
    }

    Write-Host ""
    Write-Host "Installed Gallery Themes to: $TargetDir" -ForegroundColor Green
    Write-Host "Next steps / 下一步:" -ForegroundColor Yellow
    Write-Host "  1. Open Antigravity -> Plugins -> Gallery Themes -> Apply (or Settings > Appearance > Preset)."
    Write-Host "  2. If the UI doesn't list it immediately, refresh or restart Antigravity once."
}
finally {
    if (Test-Path $TempRoot) {
        Remove-Item -Path $TempRoot -Recurse -Force -ErrorAction SilentlyContinue
    }
}
