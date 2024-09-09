# This script lists all programs configured to run at startup, useful for detecting persistence.
Get-CimInstance Win32_StartupCommand | Select-Object Name, Command, Location
