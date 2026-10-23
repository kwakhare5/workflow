<#
.SYNOPSIS
Copies starter template files into a target project directory without overwriting existing files.
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory = $true)]
  [string]$ProjectPath,
  [switch]$All,
  [string]$TemplatesDir = (Join-Path (Split-Path -Parent $PSScriptRoot) "templates")
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $ProjectPath)) { throw "Project directory not found: $ProjectPath" }
if (-not (Test-Path $TemplatesDir)) { throw "Templates directory not found: $TemplatesDir" }

$files = if ($All) {
  @("AGENTS.md", "PRD.md", "ARCHITECTURE.md", "DESIGN.md", "GLOSSARY.md", "TASKS.md", "JOURNAL.md")
} else {
  @("AGENTS.md", "TASKS.md", "JOURNAL.md")
}

foreach ($name in $files) {
  $src = Join-Path $TemplatesDir $name
  $dst = Join-Path $ProjectPath $name
  if (-not (Test-Path $src)) { throw "Missing template: $src" }
  if (Test-Path $dst) {
    Write-Output "Skipped (already exists): $dst"
    continue
  }
  Copy-Item -LiteralPath $src -Destination $dst
  Write-Output "Copied: $dst"
}
