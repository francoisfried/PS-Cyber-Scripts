<#
.SYNOPSIS
Export supplied security findings to CSV without sending email.
.NOTES
Handle reports as sensitive. No SMTP credentials or deprecated mail cmdlets; use an approved mail integration separately.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)][psobject[]]$Finding,
    [Parameter(Mandatory)][string]$OutputPath
)
$ErrorActionPreference = 'Stop'
if ($PSCmdlet.ShouldProcess($OutputPath, 'Export findings to CSV')) {
    $Finding | Export-Csv -LiteralPath $OutputPath -NoTypeInformation -NoClobber
}
