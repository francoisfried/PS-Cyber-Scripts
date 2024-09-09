# This script lists all active TCP network connections, showing local and remote addresses/ports.
Get-NetTCPConnection | Select-Object LocalAddress,LocalPort,RemoteAddress,RemotePort,State
