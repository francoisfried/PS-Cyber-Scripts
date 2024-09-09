# This script lists all scheduled tasks on the system, useful for detecting malicious persistence mechanisms.
Get-ScheduledTask | Select-Object TaskName, State, Actions
