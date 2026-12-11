# PS-Cyber-Scripts

A personal collection of PowerShell scripts for cybersecurity operations, security auditing, and automation.

## Categories

| Category | Description |
| --- | --- |
| [Automation](Scripts/Automation) | Routine security and administrative tasks |
| [Endpoint Security](Scripts/Endpoint-Security) | Windows endpoint configuration and auditing |
| [Forensics](Scripts/Forensics) | File integrity and forensic investigation utilities |
| [Incident Response](Scripts/Incident-Response) | System and event log collection |
| [Logging and Monitoring](Scripts/Logging-and-Monitoring) | Windows event logs and service configuration |
| [Malware Analysis](Scripts/Malware-Analysis) | Static file analysis and hashing |
| [Network Security](Scripts/Network-Security) | Network connections, firewall rules, and reachability |
| [Threat Hunting](Scripts/Threat-Hunting) | Host-based indicators and investigation utilities |
| [User Account Management](Scripts/User-Account-Management) | Local and Active Directory account auditing |
| [Vulnerability Management](Scripts/Vulnerability-Management) | Software inventory, patch assessment, and exposure checks |

## Usage

Clone the repository and run the desired script from PowerShell. For example, to inventory installed software:

```powershell
./Scripts/Vulnerability-Management/Get-InstalledSoftwareInventory.ps1
```

Most scripts target Windows. Some require administrator privileges or additional modules, such as ActiveDirectory or PSWindowsUpdate. See the individual scripts for parameters and requirements.

Review scripts before running them, use only on authorized systems, and test state-changing operations in a lab first. Inventory and configuration checks are not substitutes for a vulnerability scanner.

## License

[MIT](LICENSE)
