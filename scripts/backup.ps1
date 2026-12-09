[CmdletBinding()] param([string]$Source = 'data', [string]$Destination = 'backups')
$ErrorActionPreference='Stop'; New-Item -ItemType Directory -Force -Path $Destination | Out-Null
$stamp=Get-Date -Format 'yyyyMMdd-HHmmss'; $archive=Join-Path $Destination "trading-data-$stamp.zip"
Compress-Archive -Path (Join-Path $Source '*') -DestinationPath $archive -Force; Write-Output $archive
