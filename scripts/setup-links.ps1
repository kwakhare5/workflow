<#
.SYNOPSIS
Creates or verifies Windows NTFS junctions (skills, library, docs, templates) and hardlinks (AGENTS.md / CLAUDE.md) pointing to %USERPROFILE%\.agents.
#>
[CmdletBinding()]
param(
  [string]$Master = (Join-Path $env:USERPROFILE ".agents")
)

$ErrorActionPreference = "Stop"

$masterAgents    = Join-Path $Master "AGENTS.md"
$masterSkills    = Join-Path $Master "skills"
$masterLibrary   = Join-Path $Master "library"
$masterDocs      = Join-Path $Master "docs"
$masterTemplates = Join-Path $Master "templates"

foreach ($req in @($masterAgents, $masterSkills, $masterLibrary, $masterDocs, $masterTemplates)) {
  if (-not (Test-Path $req)) { throw "Master path missing (run sync-master.ps1 first): $req" }
}

function Ensure-Junction([string]$LinkPath, [string]$TargetPath) {
  $parent = Split-Path -Parent $LinkPath
  if (-not (Test-Path $parent)) { New-Item -ItemType Directory -Force -Path $parent | Out-Null }

  if (Test-Path $LinkPath) {
    $item = Get-Item -LiteralPath $LinkPath -Force
    if ($item.LinkType -eq "Junction" -and ($item.Target -contains $TargetPath -or $item.Target -eq $TargetPath)) {
      Write-Output "OK junction: $LinkPath -> $TargetPath"
      return
    }
    throw "Path exists and is not the expected junction: $LinkPath (remove or back it up manually first)"
  }

  cmd /c "mklink /J `"$LinkPath`" `"$TargetPath`"" | Out-Null
  if ($LASTEXITCODE -ne 0) { throw "Failed creating junction: $LinkPath -> $TargetPath" }
  Write-Output "Created junction: $LinkPath -> $TargetPath"
}

function Ensure-Hardlink([string]$LinkPath, [string]$TargetFile) {
  $parent = Split-Path -Parent $LinkPath
  if (-not (Test-Path $parent)) { New-Item -ItemType Directory -Force -Path $parent | Out-Null }

  $existing = & fsutil hardlink list $TargetFile
  $relNoDrive = $LinkPath -replace '^[A-Za-z]:', ''
  if ($existing -contains $relNoDrive) {
    Write-Output "OK hardlink: $LinkPath -> $TargetFile"
    return
  }

  if (Test-Path $LinkPath) {
    throw "File exists and is not hardlinked to master: $LinkPath (remove or back it up manually first)"
  }

  cmd /c "mklink /H `"$LinkPath`" `"$TargetFile`"" | Out-Null
  if ($LASTEXITCODE -ne 0) { throw "Failed creating hardlink: $LinkPath -> $TargetFile" }
  Write-Output "Created hardlink: $LinkPath -> $TargetFile"
}

# Codex reads ~/.agents directly, plus ~/.codex links
Ensure-Junction (Join-Path $env:USERPROFILE ".claude\skills")        $masterSkills
Ensure-Junction (Join-Path $env:USERPROFILE ".qoder\skills")         $masterSkills
Ensure-Junction (Join-Path $env:USERPROFILE ".gemini\config\skills") $masterSkills
Ensure-Junction (Join-Path $env:USERPROFILE ".gemini\skills")        $masterSkills
Ensure-Junction (Join-Path $env:USERPROFILE ".codex\skills")         $masterSkills

Ensure-Junction (Join-Path $env:USERPROFILE ".claude\library")        $masterLibrary
Ensure-Junction (Join-Path $env:USERPROFILE ".codex\library")         $masterLibrary
Ensure-Junction (Join-Path $env:USERPROFILE ".qoder\library")         $masterLibrary
Ensure-Junction (Join-Path $env:USERPROFILE ".gemini\config\library") $masterLibrary

Ensure-Junction (Join-Path $env:USERPROFILE ".claude\docs")           $masterDocs
Ensure-Junction (Join-Path $env:USERPROFILE ".codex\docs")            $masterDocs
Ensure-Junction (Join-Path $env:USERPROFILE ".qoder\docs")            $masterDocs
Ensure-Junction (Join-Path $env:USERPROFILE ".gemini\config\docs")    $masterDocs

Ensure-Junction (Join-Path $env:USERPROFILE ".claude\templates")        $masterTemplates
Ensure-Junction (Join-Path $env:USERPROFILE ".codex\templates")         $masterTemplates
Ensure-Junction (Join-Path $env:USERPROFILE ".qoder\templates")         $masterTemplates
Ensure-Junction (Join-Path $env:USERPROFILE ".gemini\config\templates") $masterTemplates

Ensure-Hardlink (Join-Path $env:USERPROFILE ".claude\CLAUDE.md")        $masterAgents
Ensure-Hardlink (Join-Path $env:USERPROFILE ".codex\AGENTS.md")         $masterAgents
Ensure-Hardlink (Join-Path $env:USERPROFILE ".qoder\AGENTS.md")         $masterAgents
Ensure-Hardlink (Join-Path $env:USERPROFILE ".gemini\config\AGENTS.md") $masterAgents
