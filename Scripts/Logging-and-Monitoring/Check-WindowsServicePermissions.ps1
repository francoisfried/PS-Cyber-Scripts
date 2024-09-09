# This script lists all Windows services and their associated start modes and accounts, useful for auditing service permissions.
Get-WmiObject win32_service | Select-Object Name, StartMode, StartName
