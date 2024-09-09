# This script audits local administrator accounts to detect any unauthorized additions.
Get-LocalGroupMember -Group "Administrators"
