# Usage and operational limitations

## Requirements

Windows PowerShell 5.1 or PowerShell 7 on supported Windows versions, subject to cmdlet/module compatibility. The Windows-only utilities depend on the relevant OS components. Active Directory tools require RSAT ActiveDirectory and directory read access. Patch tools require the separately installed PSWindowsUpdate module; install it only through an approved source. LocalAccounts requires 64-bit PowerShell. Event logs and some configuration queries require elevated access.

## Examples

```powershell
./Scripts/Vulnerability-Management/Scan-SoftwareVersions.ps1 -ProductName 'Example Product' -MinimumVersion 2.5
./Scripts/Vulnerability-Management/Test-CVERemediation.ps1 -CVE CVE-2025-12345 -KBArticleID KB1234567
./Scripts/Vulnerability-Management/Get-UnsupportedSoftware.ps1 -CatalogPath ./Examples/software-lifecycle.csv
./Scripts/Endpoint-Security/Lock-Down-LocalAccounts.ps1 -Name 'ExampleAccount' -WhatIf
./Scripts/Endpoint-Security/Patch-Management.ps1
```

The CVE, KB and product examples are illustrative placeholders, not validated mappings. Provide vendor evidence and assess supersedence, applicability and reboot state. Inventory results do not establish absence of vulnerabilities. Unknown, inaccessible and unmatched evidence must remain unassessed. Do not rely on these utilities as the sole source of compliance or exposure decisions.

Treat collected logs, hostnames, identities and file metadata as sensitive. Do not commit real enterprise data or credentials. Review legacy scripts before execution; some may use hardcoded paths, change state or need additional work.

## Validation

Use an isolated Windows VM and test each intended target environment, required modules, permissions, error paths and expected output. The automated suite is not a substitute for these checks.
