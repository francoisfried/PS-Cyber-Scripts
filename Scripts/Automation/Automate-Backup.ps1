<#
.SYNOPSIS
Copy an explicitly selected source into an existing backup directory.
.NOTES
Not a complete backup strategy. Validate restoration, access controls and retention.
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
param([Parameter(Mandatory)][string]$Source,[Parameter(Mandatory)][string]$Destination)
$ErrorActionPreference = 'Stop'
$sourceItem = Get-Item -LiteralPath $Source
$destItem = Get-Item -LiteralPath $Destination
if (-not $destItem.PSIsContainer) { throw 'Destination must be an existing directory.' }
$target = Join-Path $destItem.FullName $sourceItem.Name
if (Test-Path -LiteralPath $target) { throw 'Destination item already exists.' }
if ($PSCmdlet.ShouldProcess($target, 'Copy source for backup')) {
    Copy-Item -LiteralPath $sourceItem.FullName -Destination $target -Recurse
}
