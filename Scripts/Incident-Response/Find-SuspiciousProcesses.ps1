# List processes with high CPU usage that may be suspicious
Get-Process | Where-Object { $_.CPU -gt 100 } | Select-Object -Property Name, ID, CPU | Format-Table -AutoSize
