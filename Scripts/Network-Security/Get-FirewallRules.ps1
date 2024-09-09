# Retrieve all firewall rules on the local system
Get-NetFirewallRule | Select-Object -Property Name, DisplayName, Enabled, Direction, Action | Format-Table -AutoSize
