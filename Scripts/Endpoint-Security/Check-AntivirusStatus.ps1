# Check Windows Defender (or other AV) status on the system
Get-MpComputerStatus | Select-Object AMProductVersion, AntivirusEnabled, RealTimeProtectionEnabled
