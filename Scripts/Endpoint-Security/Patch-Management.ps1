<#
.SYNOPSIS
List available updates or install explicitly approved KBs.
.NOTES
Windows; PSWindowsUpdate module required. Installation requires elevation and an approved maintenance window. No automatic restart.
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
param(
    [switch]$Install,
    [string[]]$KBArticleID
)
$ErrorActionPreference = 'Stop'
Import-Module PSWindowsUpdate -ErrorAction Stop
if (-not $Install) { Get-WindowsUpdate; return }
if (-not $KBArticleID) { throw 'Specify one or more approved KB article IDs when installing.' }
if ($KBArticleID | Where-Object { $_ -notmatch '^KB[0-9]+$' }) { throw 'Invalid KB article ID.' }
if ($PSCmdlet.ShouldProcess(($KBArticleID -join ', '), 'Install approved Windows updates without automatic reboot')) {
    Install-WindowsUpdate -KBArticleID $KBArticleID -AcceptAll -IgnoreReboot
}
