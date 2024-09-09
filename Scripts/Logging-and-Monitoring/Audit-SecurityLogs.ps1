# Perform a security audit on system logs
Get-WinEvent -LogName Security | Where-Object { $_.Id -eq 4624 -or $_.Id -eq 4625 } |
Select-Object TimeCreated, Id
