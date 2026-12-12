$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
if (-not (Get-Command git -ErrorAction SilentlyContinue)) { throw 'Install Git for Windows first: https://git-scm.com/download/win' }
function Invoke-Git { & git @args; if ($LASTEXITCODE -ne 0) { throw "Git command failed: $args" } }
if (-not (Test-Path .git)) { Invoke-Git init -b main }
$url = Read-Host 'Enter your empty GitHub repository HTTPS URL'
if ($url -notmatch '^https://github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+/?$') { throw 'Invalid GitHub repository URL' }
if (git remote | Where-Object { $_ -eq 'origin' }) { throw 'Origin already exists. Use README manual steps.' }
Invoke-Git add .
Invoke-Git commit -m 'Prepare iOS build'
Invoke-Git remote add origin $url
Invoke-Git push -u origin main
Start-Process (($url.TrimEnd('/') -replace '\.git$','') + '/actions')
