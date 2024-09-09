# Try to retrieve deleted files using the Shadow Copy
$vss = Get-WmiObject -list "Win32_ShadowCopy" | New-Object
$vss.ShadowCopyVolume | Get-ChildItem | Where-Object { $_.Attributes -like "*deleted*" }
