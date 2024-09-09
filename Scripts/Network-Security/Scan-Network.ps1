# Simple script to scan a network for active devices
$ipRange = "192.168.1.1..192.168.1.254"
ForEach ($ip in $ipRange) {
    if (Test-Connection -ComputerName $ip -Count 1 -Quiet) {
        Write-Host "$ip is active"
    }
}
