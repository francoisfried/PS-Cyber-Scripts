# Bulk reset passwords for a list of users
$users = @("user1", "user2", "user3")
$password = "NewSecurePassword123!"

foreach ($user in $users) {
    Set-LocalUser -Name $user -Password (ConvertTo-SecureString -AsPlainText $password -Force)
    Write-Host "$user password reset to $password"
}
