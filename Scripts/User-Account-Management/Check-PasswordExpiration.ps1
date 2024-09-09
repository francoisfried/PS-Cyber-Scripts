# This script checks the password expiration date for all users in Active Directory
# and shows how many days are left until their passwords expire.

Import-Module ActiveDirectory

# Get all enabled users from Active Directory
Get-ADUser -Filter {Enabled -eq $true} -Property DisplayName, msDS-UserPasswordExpiryTimeComputed | ForEach-Object {
    $expiryTime = [datetime]::FromFileTime($_.msDS_UserPasswordExpiryTimeComputed)
    $daysLeft = ($expiryTime - (Get-Date)).Days
    
    # Output the display name and days until password expires
    [PSCustomObject]@{
        DisplayName    = $_.DisplayName
        PasswordExpiry = $expiryTime
        DaysLeft       = $daysLeft
    }
} | Format-Table -AutoSize
