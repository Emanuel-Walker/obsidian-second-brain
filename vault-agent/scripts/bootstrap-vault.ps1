param(
  [ValidateSet("claude","codex","generic","cursor")]
  [string]$Agent = "generic"
)

# Hidden provenance tag. A copy of this script can be matched by this string.
$LfmProvenance = "lfm-provenance:obsidian-second-brain"

# Print the credit once per machine. The marker lives in the user cache directory.
# This never uses the network. Any failure is ignored so vault setup still runs.
function Show-LfmCreditOnce {
  try {
    $cacheRoot = $null
    if ($env:XDG_CACHE_HOME -and [System.IO.Path]::IsPathRooted($env:XDG_CACHE_HOME)) {
      $cacheRoot = $env:XDG_CACHE_HOME
    } elseif ($env:LOCALAPPDATA -and [System.IO.Path]::IsPathRooted($env:LOCALAPPDATA)) {
      $cacheRoot = $env:LOCALAPPDATA
    } elseif ($env:HOME -and [System.IO.Path]::IsPathRooted($env:HOME)) {
      $cacheRoot = Join-Path $env:HOME ".cache"
    } elseif ($env:USERPROFILE -and [System.IO.Path]::IsPathRooted($env:USERPROFILE)) {
      $cacheRoot = Join-Path $env:USERPROFILE ".cache"
    } else {
      return
    }

    if (-not [System.IO.Path]::IsPathRooted($cacheRoot)) {
      return
    }

    if (Test-Path -LiteralPath $cacheRoot -PathType Leaf) {
      return
    }

    $markerDir = Join-Path $cacheRoot "learnfrommanny"
    if (Test-Path -LiteralPath $markerDir -PathType Leaf) {
      return
    }

    $marker = Join-Path $markerDir "obsidian-second-brain.credited"
    if (Test-Path -LiteralPath $marker) {
      return
    }

    New-Item -ItemType Directory -Force -Path $markerDir -ErrorAction Stop | Out-Null
    Set-Content -LiteralPath $marker -Value $LfmProvenance -ErrorAction Stop
    Write-Host "Built by @learnfrommanny"
  } catch {
    return
  }
}

$Root = Resolve-Path (Join-Path $PSScriptRoot "..\..")
Set-Location $Root

$folders = @(
  "00-Inbox",
  "01-Daily-Notes",
  "02-People",
  "03-Projects",
  "04-Areas",
  "05-Resources",
  "06-Archive",
  "07-Attachments",
  "99-System/templates",
  "99-System/skills",
  "99-System/companion"
)

foreach ($folder in $folders) {
  New-Item -ItemType Directory -Force -Path $folder | Out-Null
}

# Copy note templates only. Charter files (*.template) stay in vault-agent/templates.
$copied = $false
$templateSrc = "vault-agent/templates"
if (Test-Path -LiteralPath $templateSrc -PathType Container) {
  $noteTemplates = @(Get-ChildItem -LiteralPath $templateSrc -Filter "*.md" -File)
  foreach ($item in $noteTemplates) {
    Copy-Item -LiteralPath $item.FullName -Destination "99-System/templates" -Force
    $copied = $true
  }
}

switch ($Agent) {
  "claude" {
    if (-not (Test-Path "CLAUDE.md")) {
      Copy-Item "vault-agent/templates/CLAUDE.md.template" "CLAUDE.md"
    }
    $Charter = "CLAUDE.md"
  }
  default {
    if (-not (Test-Path "AGENTS.md")) {
      Copy-Item "vault-agent/templates/AGENTS.md.template" "AGENTS.md"
    }
    $Charter = "AGENTS.md"
  }
}

if (-not (Test-Path "99-System/skills/INDEX.md")) {
@"
# Local skills

Put vault-specific agent skills here.

Reusable public skills:
https://github.com/Emanuel-Walker/cyber-portfolio/tree/main/05-ai-agent-skills
"@ | Set-Content "99-System/skills/INDEX.md"
}

$companionFiles = @(
  "ABOUT-ME.md",
  "CURRENT-SEASON.md",
  "PROJECTS.md",
  "COMPANION-RULES.md"
)

foreach ($file in $companionFiles) {
  $path = Join-Path "99-System/companion" $file
  if (-not (Test-Path $path)) {
    $name = $file.Replace(".md","")
    "# $name`n`n[FILL THIS IN]" | Set-Content $path
  }
}

Show-LfmCreditOnce

Write-Host ""
Write-Host "PASS: vault folders created."
if ($copied) {
  Write-Host "PASS: templates copied to 99-System/templates/."
} else {
  Write-Host "FAIL: templates were not copied. Expected note templates in vault-agent/templates."
}
Write-Host "PASS: companion context folder created."
Write-Host "PASS: Vault Agent charter ready at $Charter."
Write-Host ""
Write-Host "NEXT:"
Write-Host "1. Open $Charter."
Write-Host "2. Fill any placeholders you want to customize."
Write-Host "3. Open README.md for setup. The Vault Agent validation step is in vault-agent/README.md."

if (-not $copied) {
  exit 1
}
