# Windows version of install.sh. Run in PowerShell:  .\install.ps1
# Installs every skill in .\skills for Claude Code, Codex and Gemini CLI.
$ErrorActionPreference = "Stop"
$RepoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$Targets = @(
  (Join-Path $HOME ".claude\skills"),   # Claude Code
  (Join-Path $HOME ".agents\skills"),   # Codex + Antigravity
  (Join-Path $HOME ".gemini\skills")    # Gemini CLI
)
Get-ChildItem -Directory (Join-Path $RepoDir "skills") | ForEach-Object {
  $name = $_.Name
  foreach ($target in $Targets) {
    New-Item -ItemType Directory -Force -Path $target | Out-Null
    $dest = Join-Path $target $name
    if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
    Copy-Item -Recurse $_.FullName $dest
    Write-Host "Installed $name -> $dest"
  }
}
Write-Host ""
Write-Host "Done! Restart Claude Code / Codex / Antigravity / Gemini so they pick up the new skill."
