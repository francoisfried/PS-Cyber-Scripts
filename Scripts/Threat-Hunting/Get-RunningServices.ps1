# Identify unusual running services
Get-Service | Where-Object { $_.Status -eq 'Running' } | Select-Object -Property Name, Status, DisplayName | Format-Table -AutoSize
