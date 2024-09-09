# This script lists all listening ports to detect open network entry points.
Get-NetTCPConnection -State Listen | Select-Object LocalAddress,LocalPort
