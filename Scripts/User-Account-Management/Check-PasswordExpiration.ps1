<#
.SYNOPSIS
Report computed Active Directory password expiry for enabled users.
.NOTES
Requires the ActiveDirectory module and directory read access. Null expiry means not computed or no finite expiry.
#>
[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
Import-Module ActiveDirectory
Get-ADUser -Filter { Enabled -eq $true } -Properties DisplayName, 'msDS-UserPasswordExpiryTimeComputed' | ForEach-Object {
    $raw = $_.'msDS-UserPasswordExpiryTimeComputed'
    $expiry = $null
    if ($null -ne $raw -and $raw -gt 0 -and $raw -lt [long]::MaxValue) { $expiry = [datetime]::FromFileTimeUtc($raw) }
    [pscustomobject]@{ SamAccountName=$_.SamAccountName; DisplayName=$_.DisplayName; PasswordExpiryUtc=$expiry; DaysLeft=if ($expiry) { [math]::Floor(($expiry-[datetime]::UtcNow).TotalDays) } }
}
