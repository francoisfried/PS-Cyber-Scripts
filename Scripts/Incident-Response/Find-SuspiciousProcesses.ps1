<#
.SYNOPSIS
List processes above a cumulative CPU-time threshold for triage.
.NOTES
High cumulative CPU time is not an indication of compromise by itself.
#>
[CmdletBinding()]
param([ValidateRange(0,2147483647)][int]$MinimumCPUSeconds=100)
Get-Process | Where-Object { $_.CPU -gt $MinimumCPUSeconds } | Select-Object Name, Id, CPU
