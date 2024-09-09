# This script lists all running processes and their executable paths for threat hunting.
Get-Process | Select-Object Name, Id, Path
