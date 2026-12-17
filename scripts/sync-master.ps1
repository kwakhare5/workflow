<#
.SYNOPSIS
Syncs D:\workflow to the live master C:\Users\kwakh\.agents without touching .system skills or breaking NTFS hardlinks.
#>
[CmdletBinding()]
param(
  [string]$Source = "",
  [string]$Master = (Join-Path $env:USERPROFILE ".agents")
)

$ErrorActionPreference = "Stop"
if ([string]::IsNullOrWhiteSpace($Source)) {
  $Source = Split-Path -Parent $PSScriptRoot
}

if (-not (Test-Path $Source)) { throw "Source repo not found: $Source" }
if (-not (Test-Path $Master)) { New-Item -ItemType Directory -Force -Path $Master | Out-Null }

function Invoke-Mirror([string]$From, [string]$To, [string[]]$ExcludeDirs = @()) {
  if (-not (Test-Path $From)) { throw "Missing folder: $From" }
  $args = @($From, $To, "/MIR", "/NFL", "/NDL", "/NJH", "/NJS")
  if ($ExcludeDirs.Count -gt 0) {
    $args += "/XD"
    $args += $ExcludeDirs
  }
  & robocopy @args | Out-Null
  if ($LASTEXITCODE -ge 8) { throw "robocopy failed ($LASTEXITCODE): $From -> $To" }
}

Invoke-Mirror (Join-Path $Source "skills")    (Join-Path $Master "skills")    @(".system")
Invoke-Mirror (Join-Path $Source "library")   (Join-Path $Master "library")
Invoke-Mirror (Join-Path $Source "docs")      (Join-Path $Master "docs")
Invoke-Mirror (Join-Path $Source "templates") (Join-Path $Master "templates")

Copy-Item -LiteralPath (Join-Path $Source "README.md")   -Destination (Join-Path $Master "README.md")   -Force
Copy-Item -LiteralPath (Join-Path $Source "PLAYBOOK.md") -Destination (Join-Path $Master "PLAYBOOK.md") -Force

# Write AGENTS.md in-place so existing NTFS hardlinks across IDEs stay intact.
$masterAgents = Join-Path $Master "AGENTS.md"
$bytes = [System.IO.File]::ReadAllBytes((Join-Path $Source "AGENTS.md"))
[System.IO.File]::WriteAllBytes($masterAgents, $bytes)

$dActive = (Get-ChildItem (Join-Path $Source "skills") -Directory).Count
$cActive = (Get-ChildItem (Join-Path $Master "skills") -Directory | Where-Object { $_.Name -ne ".system" }).Count
$dLib    = (Get-ChildItem (Join-Path $Source "library") -Recurse -Filter "SKILL.md").Count
$cLib    = (Get-ChildItem (Join-Path $Master "library") -Recurse -Filter "SKILL.md").Count
$dTpl    = (Get-ChildItem (Join-Path $Source "templates") -File).Count
$cTpl    = (Get-ChildItem (Join-Path $Master "templates") -File).Count

if ($dActive -ne $cActive -or $dLib -ne $cLib -or $dTpl -ne $cTpl) {
  throw "Parity check failed: Source=($dActive/$dLib/$dTpl) vs Master=($cActive/$cLib/$cTpl)"
}

# Mirror the same tree into the Capy drive so threads see identical rules and skills.
$drive = Join-Path $env:USERPROFILE ".capy\drive\user-karan-wakhare"
if (Test-Path $drive) {
  $driveArgs = @($Source, $drive, "/MIR", "/NFL", "/NDL", "/NJH", "/NJS",
    "/XD", (Join-Path $Source ".git"), (Join-Path $Source ".scratch"),
    "/XF", ".capy-volume-index", ".capy-volume-index.pending")
  & robocopy @driveArgs | Out-Null
  if ($LASTEXITCODE -ge 8) { throw "robocopy failed ($LASTEXITCODE): $Source -> $drive" }
  $dActive = (Get-ChildItem (Join-Path $drive "skills") -Directory | Where-Object { $_.Name -ne ".system" }).Count
  $dLib    = (Get-ChildItem (Join-Path $drive "library") -Recurse -Filter "SKILL.md").Count
  if ($dActive -ne $cActive -or $dLib -ne $cLib) {
    throw "Drive parity check failed: Drive=($dActive/$dLib) vs Master=($cActive/$cLib)"
  }
  Write-Output "Drive mirrored: Active=$dActive, Library=$dLib"
}

$expectedMaster = @("AGENTS.md", "PLAYBOOK.md", "README.md", "docs", "library", "skills", "templates")
$extras = Get-ChildItem -LiteralPath $Master -Force | Where-Object { $expectedMaster -notcontains $_.Name }
if ($extras) {
  $names = ($extras | ForEach-Object { $_.Name }) -join ", "
  Write-Warning "Unexpected items in $Master (likely written by a CLI installer): $names"
}

Write-Output "Synced cleanly: Active=$cActive, Library=$cLib, Templates=$cTpl"
Write-Output "Hardlinks on $masterAgents`:"
& fsutil hardlink list $masterAgents
