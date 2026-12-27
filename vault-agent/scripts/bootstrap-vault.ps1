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

$ErrorActionPreference = "Stop"
$Root = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..\..")).ProviderPath
$Source = Join-Path $Root "vault-agent/templates"
$Charter = if ($Agent -eq "claude") { "CLAUDE.md" } else { "AGENTS.md" }
$Notes = @("book-notes.md", "brain-dump.md", "daily-note.md", "idea-incubator.md", "meeting-note.md", "person-note.md", "project-kickoff.md", "weekly-review.md")
foreach ($name in ($Notes + @("$Charter.template"))) {
  $file = Get-Item -LiteralPath (Join-Path $Source $name)
  if ($file.PSIsContainer -or $file.Length -eq 0 -or ($file.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
    throw "Invalid template $name. Extract a fresh copy of the project."
  }
}
foreach ($dir in @("99-System", "99-System/templates", "99-System/skills", "99-System/companion")) {
  $path = Join-Path $Root $dir
  if ((Test-Path -LiteralPath $path) -and ((Get-Item -LiteralPath $path -Force).Attributes -band [IO.FileAttributes]::ReparsePoint)) {
    throw "Refusing to write through a link at $path."
  }
}
Push-Location -LiteralPath $Root
try {

$folders = @(
  "00-Inbox",
  "01-Daily-Notes",
  "02-People",
  "03-Projects",
  "04-Areas",
  "05-Resources",
  "06-Archive",
  "07-Attachments",
  "08-AI-History",
  "09-Dreams",
  "10-Study",
  "99-MOC",
  "99-System/templates",
  "99-System/skills",
  "99-System/companion",
  "Legacy"
)

foreach ($folder in $folders) {
  New-Item -ItemType Directory -Force -Path $folder | Out-Null
}

function Install-MissingFile([string]$Name, [string]$Destination) {
  $target = Join-Path $Root $Destination
  if (Test-Path -LiteralPath $target) {
    $item = Get-Item -LiteralPath $target -Force
    if ($item.PSIsContainer -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
      throw "Expected a regular file at $target."
    }
    return
  }
  [IO.File]::Copy((Join-Path $Source $Name), $target, $false)
}
foreach ($note in $Notes) {
  Install-MissingFile $note "99-System/templates/$note"
}
Install-MissingFile "$Charter.template" $Charter

if (-not (Test-Path "99-System/skills/INDEX.md")) {
@"
# Local skills

Put vault-specific agent skills here.

Reusable public skills:
https://github.com/Emanuel-Walker/obsidian-second-brain/tree/main/vault-agent/templates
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

} finally {
  Pop-Location
}
Show-LfmCreditOnce

Write-Host ""
Write-Host "PASS: vault folders created."
Write-Host "PASS: 8 note templates ready in 99-System/templates/. Existing files preserved."
Write-Host "PASS: companion context folder created."
Write-Host "PASS: Vault Agent charter ready at $Charter."
Write-Host ""
Write-Host "NEXT:"
Write-Host "1. Open $Charter."
Write-Host "2. Fill any placeholders you want to customize."
Write-Host "3. Open this folder as a vault in Obsidian and continue with Step 3 in README.md."
