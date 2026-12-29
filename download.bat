
SET HTML_URL="https://github.com/%REPO%/releases/tag/%TAG%"

curl -L -H "Accept: application/vnd.github+json" -H "X-GitHub-Api-Version: 2026-03-10"  "https://api.github.com/repos/%REPO%/releases" > releases.json

powershell -ExecutionPolicy Bypass -File download-parser.ps1    