# Enable advanced system logging for security purposes
Set-WinEvent -LogName "Security" -MaximumSizeBytes 100000000 -Retention
Set-WinEvent -LogName "System" -MaximumSizeBytes 100000000 -Retention
Write-Host "Advanced logging enabled for Security and System logs."
