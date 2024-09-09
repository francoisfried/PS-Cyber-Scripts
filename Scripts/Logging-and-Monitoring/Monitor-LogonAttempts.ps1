# Monitor logon attempts by querying the event log
Get-EventLog -LogName Security -InstanceId 4624 | 
Select-Object TimeGenerated, Message | Format-Table -AutoSize
