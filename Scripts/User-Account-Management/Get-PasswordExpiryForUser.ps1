<#
.SYNOPSIS
Report computed expiry for one Active Directory user.
.NOTES
Requires ActiveDirectory module and directory read access.
#>
[CmdletBinding()]
param([Parameter(Mandatory)][string]$Identity)
$ErrorActionPreference = 'Stop'
Import-Module ActiveDirectory
$user = Get-ADUser -Identity $Identity -Properties 'msDS-UserPasswordExpiryTimeComputed'
$raw = $user.'msDS-UserPasswordExpiryTimeComputed'
$expiry = $null
if ($null -ne $raw -and $raw -gt 0 -and $raw -lt [long]::MaxValue) { $expiry = [datetime]::FromFileTimeUtc($raw) }
[pscustomobject]@{ SamAccountName=$user.SamAccountName; PasswordExpiryUtc=$expiry }
