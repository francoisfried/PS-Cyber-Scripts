# Script to collect a memory dump for forensic analysis
$dumpFile = "C:\Dumps\memory.dmp"
$proc = Get-Process -Name "notepad"
$procId = $proc.Id

Write-Host "Collecting memory dump for process ID: $procId"
$memoryDump = Invoke-Expression "procdump -ma $procId $dumpFile"
Write-Host "Memory dump saved to $dumpFile"
