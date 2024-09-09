# This script calculates the SHA256 hash of all files in the System32 directory for integrity checks.
Get-FileHash -Path "C:\Windows\System32\*" -Algorithm SHA256
