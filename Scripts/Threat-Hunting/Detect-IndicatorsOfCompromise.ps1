# Search for files with known Indicators of Compromise (IoCs) based on a hash list
$knownHashes = @("12345abc", "67890def", "abcdef123456")
$files = Get-ChildItem -Path "C:\Users" -Recurse

ForEach ($file in $files) {
    $hash = Get-FileHash -Path $file.FullName -Algorithm SHA256
    if ($knownHashes -contains $hash.Hash) {
        Write-Host "IoC found: $($file.FullName)"
    }
}
