<#
.SYNOPSIS
Reset a single explicitly selected local account password.
.NOTES
Windows, elevated, 64-bit LocalAccounts module. Obtain passwords securely; use a unique password per account. Test with -WhatIf.
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
param(
    [Parameter(Mandatory)][ValidateNotNullOrEmpty()][string]$Name,
    [Parameter(Mandatory)][securestring]$Password
)
$ErrorActionPreference = 'Stop'
$user = Get-LocalUser -Name $Name
if ($PSCmdlet.ShouldProcess($user.Name, 'Reset local account password')) {
    Set-LocalUser -InputObject $user -Password $Password
}
