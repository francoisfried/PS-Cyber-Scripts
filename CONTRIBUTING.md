# Contributing

Use a branch and pull request. Prefer read-only tools, approved PowerShell verbs, structured output, explicit parameters, input validation, terminating error handling and comment-based help. State dependencies, platform, privileges and limitations. For state changes use SupportsShouldProcess and test -WhatIf; never embed secrets, automatically reboot, execute suspicious samples or claim detection from insufficient evidence.

Run checks in PowerShell:

```powershell
Install-Module Pester -RequiredVersion 5.7.1 -Scope CurrentUser
Install-Module PSScriptAnalyzer -RequiredVersion 1.24.0 -Scope CurrentUser
Invoke-Pester -Path ./Tests -Output Detailed -CI
Invoke-ScriptAnalyzer -Path ./Scripts -Recurse -Settings ./PSScriptAnalyzerSettings.psd1
```

Use approved module sources and validate changes in an isolated Windows VM. Do not submit workplace code or data without authorization.
