# PowerShell Cybersecurity Toolkit

A collection of defensive PowerShell utilities for vulnerability management, endpoint exposure assessment, security auditing and incident response.

**Status: development / pre-release.** Scripts are examples and starting points, not a certified vulnerability scanner or production-ready security product. Test in an authorized lab before deployment. Windows is the primary target; module and privilege requirements vary.

## Quick start

Clone the repository, inspect the source and run a read-only tool from the repository root:

```powershell
./Scripts/Vulnerability-Management/Get-InstalledSoftwareInventory.ps1
./Scripts/Vulnerability-Management/Get-EndpointExposure.ps1
./Scripts/Vulnerability-Management/Get-CertificateExpiration.ps1
```

Do not bypass execution policy. Use a trusted, approved execution environment and least privilege.

## Exposure management tools

| Tool | Evidence collected |
| --- | --- |
| Get-InstalledSoftwareInventory | Machine-wide uninstall registry inventory |
| Get-EndpointExposure | Listening TCP sockets and process names |
| Test-CVERemediation | Presence of caller-mapped Windows KBs; not a remediation verdict |
| Get-MissingSecurityUpdates | Applicable security updates from configured Windows Update source |
| Get-TenableAgentHealth | Local agent service status only |
| Get-CertificateExpiration | Local certificate validity |
| Get-InsecureTLSConfiguration | Explicit Schannel protocol registry settings |
| Get-EndpointSecurityPosture | Defender and firewall observations |
| Get-LocalAdminExposure | Direct local administrator membership |
| Get-UnsupportedSoftware | Exact matches against a vendor-sourced lifecycle catalog |

## Categories

- Automation
- Endpoint-Security
- Forensics
- Incident-Response
- Logging-and-Monitoring
- Malware-Analysis (static triage only)
- Network-Security
- Threat-Hunting
- User-Account-Management
- Vulnerability-Management

See [usage and limitations](Docs/Usage.md), [contributing](CONTRIBUTING.md) and [security reporting](SECURITY.md).

## Safety and testing

Read-only tools are preferred. Modified state-changing tools require explicit targets and confirmation support; patch installation requires an explicit install switch and approved KBs. Use -WhatIf where supported. Some legacy scripts remain basic examples; review each individually. Memory-dump and browser-history collection have been intentionally disabled pending an approved evidence-handling design.

Run Pester and PSScriptAnalyzer using the instructions in CONTRIBUTING.md. CI performs static checks and non-destructive tests; it does not prove Windows integration behavior.

## License

See [LICENSE](LICENSE).
