<#
.SYNOPSIS
Compare file SHA-256 hashes against an explicitly supplied indicator list.
.NOTES
Only exact hash matches are returned. Access errors and incomplete scope prevent a clean bill of health.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$Path,
    [Parameter(Mandatory)][ValidatePattern('^[A-Fa-f0-9]{64}$')][string[]]$SHA256
)
$ErrorActionPreference = 'Stop'
Get-ChildItem -LiteralPath $Path -File -Recurse | ForEach-Object {
    try {
        $hash = Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256 -ErrorAction Stop
        if ($SHA256 -contains $hash.Hash) { $hash }
    } catch { Write-Warning ("Unable to hash {0}: {1}" -f $_.FullName, $_.Exception.Message) }
}
