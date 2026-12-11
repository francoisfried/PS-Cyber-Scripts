<#
.SYNOPSIS
Disable a specifically named local user with confirmation.
.NOTES
Windows, elevated, 64-bit LocalAccounts module. Verify service dependencies and recovery access; use -WhatIf first.
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
param([Parameter(Mandatory)][ValidateNotNullOrEmpty()][string]$Name)
$ErrorActionPreference = 'Stop'
$user = Get-LocalUser -Name $Name
if ($user.SID.Value -match '-(500|501|503|504)$') { throw 'Built-in accounts are excluded.' }
$admins = @(Get-LocalGroupMember -SID 'S-1-5-32-544' -ErrorAction Stop)
if ($admins.SID.Value -contains $user.SID.Value) { throw 'Direct local administrator accounts are excluded.' }
if ($user.Enabled -and $PSCmdlet.ShouldProcess($user.Name, 'Disable local user')) {
    Disable-LocalUser -InputObject $user
}
