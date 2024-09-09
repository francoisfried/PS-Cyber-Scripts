# This script retrieves system event logs and looks for shutdown events (ID 6006).
Get-EventLog -LogName System | Where-Object { $_.EventID -eq 6006 }
