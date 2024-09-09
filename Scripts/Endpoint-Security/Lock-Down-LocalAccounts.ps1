# Disable local accounts that shouldn't be active
Get-LocalUser | Where-Object { $_.Enabled -eq $true -and $_.Name -ne "Administrator" } | ForEach-Object { 
    Disable-LocalUser -Name $_.Name 
    Write-Host "$($_.Name) has been disabled"
}
