# Automate the backup of important directories
$backupSource = "C:\ImportantData"
$backupDestination = "D:\Backups\ImportantData"

Copy-Item -Path $backupSource -Destination $backupDestination -Recurse -Force
Write-Host "Backup completed from $backupSource to $backupDestination."
