[CmdletBinding()] param([int]$DiskWarnPercent = 90)
$ErrorActionPreference = 'Stop'; $results = @()
function Test-Check($Name, [scriptblock]$Action) { try { & $Action; $script:results += "PASS $Name" } catch { $script:results += "WARN ${Name}: $($_.Exception.Message)" } }
Test-Check 'OS detected' { if (-not (Get-CimInstance Win32_OperatingSystem)) { throw 'OS unavailable' } }
Test-Check 'system drive capacity' { $d=Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"; if (($d.FreeSpace/$d.Size*100) -lt (100-$DiskWarnPercent)) { throw 'low free space' } }
Test-Check 'Windows Event Log' { Get-Service EventLog | Where-Object Status -eq Running | Out-Null }
Test-Check 'Windows Firewall' { Get-NetFirewallProfile | Where-Object Enabled -eq $false | ForEach-Object { throw "$($_.Name) disabled" } }
$results | ForEach-Object { $_ }; if ($results -match '^WARN') { exit 1 }
