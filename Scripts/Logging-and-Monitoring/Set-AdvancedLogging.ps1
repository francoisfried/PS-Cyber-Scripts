<#
.SYNOPSIS
Configure Windows event log capacity using the supported event-log API.
.NOTES
Windows, elevated to modify. Does not change audit policy or retention mode; review policy and storage first.
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
param(
    [ValidateSet('Security','System','Application')][string[]]$LogName = @('Security','System'),
    [ValidateRange(1,10240)][int]$MaximumSizeMB = 128,
    [switch]$Apply
)
$ErrorActionPreference = 'Stop'
foreach ($name in $LogName) {
    $config = [System.Diagnostics.Eventing.Reader.EventLogConfiguration]::new($name)
    try {
        $bytes = [long]$MaximumSizeMB * 1MB
        if ($Apply -and $PSCmdlet.ShouldProcess($name, "Set maximum size to $MaximumSizeMB MB")) {
            $config.MaximumSizeInBytes = $bytes
            $config.SaveChanges()
        }
        [pscustomobject]@{ LogName=$name; CurrentSizeBytes=$config.MaximumSizeInBytes; RequestedSizeBytes=$bytes; Mode=$config.LogMode }
    } finally { $config.Dispose() }
}
