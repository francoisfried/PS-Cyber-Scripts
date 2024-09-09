# Monitor network traffic using Get-NetTCPConnection
Get-NetTCPConnection | Select-Object -Property State, LocalAddress, LocalPort, RemoteAddress, RemotePort, OwningProcess | Format-Table -AutoSize
