<#
.SYNOPSIS
Export recent system events as structured CSV.
.NOTES
Windows; run with only the permissions required.
#>
[CmdletBinding(SupportsShouldProcess)]
param([Parameter(Mandatory)][string]$OutputPath,[ValidateRange(1,10000)][int]$MaxEvents=1000)
$ErrorActionPreference = 'Stop'
if ($PSCmdlet.ShouldProcess($OutputPath, 'Export system event log records')) {
    Get-WinEvent -LogName System -MaxEvents $MaxEvents | Select-Object TimeCreated,Id,ProviderName,LevelDisplayName,Message |
        Export-Csv -LiteralPath $OutputPath -NoTypeInformation -NoClobber
}
