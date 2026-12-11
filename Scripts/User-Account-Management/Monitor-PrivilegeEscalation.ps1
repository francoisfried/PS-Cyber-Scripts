<#
.SYNOPSIS
Query recent sensitive privilege use events for review.
.NOTES
Events are not proof of malicious escalation. Requires appropriate audit policy and log access.
#>
[CmdletBinding()]
param([ValidateRange(1,90)][int]$Days=7)
Get-WinEvent -FilterHashtable @{LogName='Security'; Id=4673; StartTime=(Get-Date).AddDays(-$Days)} -ErrorAction Stop |
    Select-Object TimeCreated, Id, Message
