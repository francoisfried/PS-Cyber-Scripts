# This script checks the password expiration date for a specific user in Active Directory
# and displays the user's display name along with the exact expiration date.

Get-ADUser -Identity _user -Properties msDS-UserPasswordExpiryTimeComputed | 
Select-Object -Property "Displayname", @{Name="ExpiryDate";Expression={[datetime]::FromFileTime($_."msDS-UserPasswordExpiryTimeComputed")}}
