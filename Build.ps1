[CmdletBinding()]
param([string]$DependenciesRoot=(Join-Path (Split-Path $PSScriptRoot -Parent) 'work'))
$ErrorActionPreference='Stop'
$xmake=Join-Path $DependenciesRoot 'tools\xmake\xmake\xmake.exe'
if(!(Test-Path $xmake)){$xmake=(Get-Command xmake -ErrorAction Stop).Source}
Push-Location $PSScriptRoot
try{& $xmake f -m releasedbg -p windows -a x64 --vs=2026 --deploy_dir= -y;if($LASTEXITCODE){throw 'xmake configuration failed'};& $xmake -j 3 -y;if($LASTEXITCODE){throw 'xmake build failed'}}finally{Pop-Location}
