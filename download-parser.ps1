Write-Output url_to_look_for: ($Env:HTML_URL -replace '"','')

$releaseContent = Get-Content -Path "releases.json" | ConvertFrom-Json
$relevantRelease = $releaseContent | Where-Object { $_.html_url -eq ($Env:HTML_URL -replace '"','') }
$relevantReleaseURL = $relevantRelease.assets_url

$assetList = curl.exe -L -H "Accept: application/vnd.github+json" -H "X-GitHub-Api-Version: 2026-03-10"  $relevantReleaseURL | ConvertFrom-Json
$folder = $Env:REPO -replace '/','.'

if (-not (Test-Path $folder -PathType Container)) {
   New-Item -ItemType Directory $folder
}

Set-Location $folder

foreach ($asset in $assetList) {
     Write-Output downloading $asset.name...
     
   if (-not (Test-Path $asset.name -PathType Leaf)) {
      curl.exe -L $asset.browser_download_url -o $asset.name
   }
}