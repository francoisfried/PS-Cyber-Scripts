<#
.SYNOPSIS
Collect a point-in-time TCP connection snapshot.
.NOTES
Not historical telemetry. Use an approved EDR or network logging source for historical events.
#>
[CmdletBinding()]
param()
Get-NetTCPConnection -ErrorAction Stop | Select-Object LocalAddress, LocalPort, RemoteAddress, RemotePort, State, OwningProcess
