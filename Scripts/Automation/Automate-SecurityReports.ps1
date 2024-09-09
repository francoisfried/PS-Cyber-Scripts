# Script to generate and email security reports
$reportPath = "C:\SecurityReports\security_report.txt"
$reportContent = "Security report generated on $(Get-Date)"
$reportContent | Out-File -FilePath $reportPath

# Email the report
$smtpServer = "smtp.example.com"
$smtpFrom = "reporting@example.com"
$smtpTo = "admin@example.com"
$subject = "Daily Security Report"
$body = "Please find attached the security report."
$attachment = $reportPath

Send-MailMessage -From $smtpFrom -To $smtpTo -Subject $subject -Body $body -SmtpServer $smtpServer -Attachments $attachment
Write-Host "Security report sent via email."
