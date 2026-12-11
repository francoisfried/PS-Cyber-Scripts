<#
.SYNOPSIS
Query recent clean shutdown events.
.NOTES
Windows; run with only the permissions required.
#>
[CmdletBinding()]
param([ValidateRange(1,90)][int]$Days=7)
Get-WinEvent -FilterHashtable @{LogName='System'; Id=6006; StartTime=(Get-Date).AddDays(-$Days)} -ErrorAction Stop
