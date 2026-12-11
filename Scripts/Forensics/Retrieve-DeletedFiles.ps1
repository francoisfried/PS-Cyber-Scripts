<#
.SYNOPSIS
List available local volume shadow copies for authorized recovery planning.
.NOTES
Windows; elevation may be required. Lists snapshots only; does not recover deleted files.
#>
[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
Get-CimInstance -ClassName Win32_ShadowCopy | Select-Object ID, VolumeName, DeviceObject, InstallDate
