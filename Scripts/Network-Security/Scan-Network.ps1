<#
.SYNOPSIS
Check ICMP reachability of explicitly provided authorized hosts.
.NOTES
Only use on systems you are authorized to test. A failed ping does not establish that a host is offline.
#>
[CmdletBinding()]
param([Parameter(Mandatory)][ValidateNotNullOrEmpty()][string[]]$ComputerName)
foreach ($target in $ComputerName) {
    [pscustomobject]@{ ComputerName=$target; RespondedToPing=(Test-Connection -ComputerName $target -Count 1 -Quiet -ErrorAction SilentlyContinue) }
}
