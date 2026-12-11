<#
.SYNOPSIS
Query recent successful and failed Windows logon events.
.NOTES
Windows; run with only the permissions required.
#>
[CmdletBinding()]
param([ValidateRange(1,90)][int]$Days=7)
Get-WinEvent -FilterHashtable @{LogName='Security'; Id=4624,4625; StartTime=(Get-Date).AddDays(-$Days)} -ErrorAction Stop |
    Select-Object TimeCreated, Id, Message
