# Monitor for privilege escalation attempts by watching the event log
Get-EventLog -LogName Security -InstanceId 4673 | Select-Object TimeGenerated, Message | Format-Table -AutoSize
