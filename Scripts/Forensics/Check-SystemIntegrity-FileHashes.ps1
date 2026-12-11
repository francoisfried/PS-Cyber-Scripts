<#
.SYNOPSIS
Hash explicitly selected files for external baseline comparison.
.NOTES
Hashes are not an integrity verdict without a trusted baseline.
#>
[CmdletBinding()]
param([Parameter(Mandatory)][string]$Path)
$ErrorActionPreference = 'Stop'
Get-ChildItem -LiteralPath $Path -File | Get-FileHash -Algorithm SHA256
