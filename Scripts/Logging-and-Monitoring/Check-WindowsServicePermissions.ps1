<#
.SYNOPSIS
Inventory Windows service startup identities and configuration.
.NOTES
Does not inspect service ACLs; identities and configuration are inputs to a separate permissions review.
#>
[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
Get-CimInstance -ClassName Win32_Service | Select-Object Name, StartMode, StartName, State, PathName
