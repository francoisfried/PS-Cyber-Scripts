# List user account permissions
$users = Get-LocalUser
foreach ($user in $users) {
    $acl = Get-Acl "C:\Users\$($user.Name)"
    Write-Host "User: $($user.Name)"
    Write-Host $acl.Access | Format-Table -AutoSize
}
