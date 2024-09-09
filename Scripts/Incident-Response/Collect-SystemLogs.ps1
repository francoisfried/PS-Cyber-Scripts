# Collect system logs from the Event Viewer for incident response
$logs = Get-EventLog -LogName System -Newest 1000
$logs | Out-File -FilePath "C:\IncidentResponse\system_logs.txt"
Write-Host "Logs collected and saved to C:\IncidentResponse\system_logs.txt"
