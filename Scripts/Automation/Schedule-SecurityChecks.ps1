# Schedule a task to run regular security checks
$action = New-ScheduledTaskAction -Execute "Powershell.exe" -Argument "C:\Scripts\SecurityCheck.ps1"
$trigger = New-ScheduledTaskTrigger -At 2am -Daily
Register-ScheduledTask -Action $action -Trigger $trigger -TaskName "DailySecurityCheck"
Write-Host "Daily security check scheduled at 2 AM."
