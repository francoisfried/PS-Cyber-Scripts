<#
.SYNOPSIS
Register a daily task for an explicitly selected trusted local script.
.NOTES
Windows. Review script provenance, task identity and permissions before registration; no execution-policy bypass.
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
param(
    [Parameter(Mandatory)][string]$ScriptPath,
    [Parameter(Mandatory)][string]$TaskName,
    [Parameter(Mandatory)][datetime]$At
)
$ErrorActionPreference = 'Stop'
$item = Get-Item -LiteralPath $ScriptPath
if ($item.PSIsContainer -or $item.Extension -ne '.ps1' -or $item.FullName.Contains('"')) { throw 'Specify a trusted PowerShell script file.' }
$exe = (Get-Process -Id $PID).Path
$action = New-ScheduledTaskAction -Execute $exe -Argument ('-NoProfile -NonInteractive -File "{0}"' -f $item.FullName)
$trigger = New-ScheduledTaskTrigger -Daily -At $At
if ($PSCmdlet.ShouldProcess($TaskName, 'Register daily security task')) {
    Register-ScheduledTask -TaskName $TaskName -Action $action -Trigger $trigger
}
