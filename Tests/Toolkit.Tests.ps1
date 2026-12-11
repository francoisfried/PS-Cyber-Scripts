BeforeAll {
    $root = Split-Path -Parent $PSScriptRoot
    $scripts = Join-Path $root 'Scripts'
}
Describe 'PowerShell source' {
    It 'parses every script without syntax errors' {
        $failures = @(Get-ChildItem -Path $scripts -Filter '*.ps1' -Recurse | ForEach-Object {
            $tokens = $null
            $errors = $null
            $null = [System.Management.Automation.Language.Parser]::ParseFile($_.FullName,[ref]$tokens,[ref]$errors)
            foreach ($err in $errors) { "$($_.FullName): $($err.Message)" }
        })
        $failures | Should -BeNullOrEmpty
    }
    It 'does not execute the executable sample' {
        $source = Get-Content -Raw (Join-Path $scripts 'Malware-Analysis/Analyze-Executable.ps1')
        $source | Should -Not -Match 'Start-Process|Invoke-Expression'
    }
    It 'does not allow automatic patch reboots' {
        foreach ($path in 'Endpoint-Security/Patch-Management.ps1','Vulnerability-Management/Update-System.ps1') {
            $source = Get-Content -Raw (Join-Path $scripts $path)
            $source | Should -Not -Match 'AutoReboot'
            $source | Should -Match 'IgnoreReboot'
        }
    }
    It 'returns the hash of a synthetic file' {
        $sample = Join-Path $TestDrive 'sample.txt'
        Set-Content -LiteralPath $sample -Value 'synthetic fixture'
        $actual = & (Join-Path $scripts 'Malware-Analysis/Hash-Files.ps1') -Path $TestDrive
        $actual.Hash | Should -Be (Get-FileHash -LiteralPath $sample).Hash
    }
    It 'requires explicit valid indicator hashes' {
        { & (Join-Path $scripts 'Threat-Hunting/Detect-IndicatorsOfCompromise.ps1') -Path $TestDrive -SHA256 'invalid' } | Should -Throw
    }
}
