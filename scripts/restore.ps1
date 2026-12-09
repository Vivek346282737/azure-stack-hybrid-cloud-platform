[CmdletBinding()] param([Parameter(Mandatory=$true)][string]$Archive, [string]$Destination = 'restore-test')
$ErrorActionPreference='Stop'; if (-not (Test-Path -LiteralPath $Archive)) { throw "Archive not found: $Archive" }
New-Item -ItemType Directory -Force -Path $Destination | Out-Null
Expand-Archive -LiteralPath $Archive -DestinationPath $Destination -Force
if (-not (Get-ChildItem -LiteralPath $Destination -Force)) { throw 'Restore produced no files' }
Write-Output (Resolve-Path -LiteralPath $Destination)
