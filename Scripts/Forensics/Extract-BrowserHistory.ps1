# Extract browser history from common browsers
$chromeHistory = "C:\Users\$env:USERNAME\AppData\Local\Google\Chrome\User Data\Default\History"
$firefoxHistory = "C:\Users\$env:USERNAME\AppData\Roaming\Mozilla\Firefox\Profiles\*\places.sqlite"

Write-Host "Extracting Chrome and Firefox browser history..."
Copy-Item $chromeHistory -Destination "C:\Forensics\ChromeHistory.db" -Force
Copy-Item $firefoxHistory -Destination "C:\Forensics\FirefoxHistory.db" -Force
Write-Host "Browser history saved in C:\Forensics"
