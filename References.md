

# References and Technical Resources

## 1. Overview

This document contains official documentation, technical references, and resources relevant to the Windows Digital Forensics project.

The references support the investigation methodology, evidence acquisition procedures, Windows artifact analysis, event-log examination, registry forensics, browser analysis, and evidence integrity verification.

Resources are grouped by their primary investigative purpose.

## 2. Microsoft Windows Documentation

### 2.1 Windows Event Logging

**Resource:** Microsoft Learn — Windows Event Log

https://learn.microsoft.com/en-us/windows/win32/wes/windows-event-log

**Purpose:**
- Understand Windows Event Log architecture.
- Review event log management.
- Understand event providers and event records.
- Support Windows event-log acquisition and examination.

### 2.2 Windows Security Auditing

**Resource:** Microsoft Learn — Audit Policy

https://learn.microsoft.com/en-us/windows/security/threat-protection/auditing/basic-audit-policy-settings

**Purpose:**
- Understand Windows security auditing.
- Review authentication and process-related audit events.
- Understand the relationship between audit policy and available event records.

### 2.3 Windows PowerShell Documentation

**Resource:** Microsoft Learn — PowerShell Documentation

https://learn.microsoft.com/en-us/powershell/

**Purpose:**
- Reference PowerShell cmdlets.
- Understand system information collection.
- Support event-log querying and evidence-handling automation.
- Review command syntax and error handling.

### 2.4 Windows Registry Documentation

**Resource:** Microsoft Learn — Windows Registry

https://learn.microsoft.com/en-us/windows/win32/sysinfo/registry

**Purpose:**
- Understand Windows Registry architecture.
- Review registry hives and keys.
- Support registry artifact examination.

## 3. Digital Forensics Tools

### 3.1 Autopsy

**Official Website:**  
https://www.autopsy.com/

**Documentation:**  
https://sleuthkit.org/autopsy/docs/

**Purpose:**
- Filesystem forensic examination.
- Evidence analysis.
- Timeline examination.
- Artifact identification.
- Case management.

### 3.2 FTK Imager

**Official Website:**  
https://www.exterro.com/digital-forensics-software/ftk-imager

**Purpose:**
- Forensic evidence acquisition.
- Disk image creation.
- Evidence preview.
- Image integrity verification.

### 3.3 Registry Explorer

**Official Repository:**  
https://github.com/EricZimmerman/RegistryExplorer

**Purpose:**
- Windows Registry hive examination.
- Registry artifact analysis.
- USB device artifact examination.
- User activity investigation.

### 3.4 Eric Zimmerman's Tools

**Official Repository:**  
https://github.com/EricZimmerman

**Purpose:**
- Windows forensic artifact parsing.
- Prefetch examination.
- Timeline creation.
- Registry and application artifact analysis.

Relevant tools include:

| Tool | Primary purpose |
|---|---|
| PECmd | Prefetch examination |
| AmcacheParser | Amcache analysis |
| RECmd | Registry command-line examination |
| MFTECmd | NTFS MFT analysis |
| Timeline Explorer | Timeline examination |

Tool availability and supported formats may change between releases. Refer to the official repository documentation.

### 3.5 DB Browser for SQLite

**Official Website:**  
https://sqlitebrowser.org/

**Purpose:**
- SQLite database examination.
- Browser History database analysis.
- URL and download record examination.
- SQL-based forensic queries.

### 3.6 Volatility 3

**Official Repository:**  
https://github.com/volatilityfoundation/volatility3

**Documentation:**  
https://volatility3.readthedocs.io/

**Purpose:**
- Memory forensics.
- Memory image analysis.
- Process and system artifact examination.

Volatility 3 is an optional extension to this project. The core Windows artifact investigations do not require a memory image.

## 4. Windows Artifact Research

### 4.1 Windows Event IDs

**Resource:** Microsoft Learn — Windows Security Auditing

https://learn.microsoft.com/en-us/windows/security/threat-protection/auditing/

**Purpose:**
- Authentication event interpretation.
- Process creation auditing.
- Security monitoring.
- Audit configuration.

### 4.2 Sysmon

**Official Documentation:**  
https://learn.microsoft.com/en-us/sysinternals/downloads/sysmon

**Purpose:**
- Process creation telemetry.
- Network connection telemetry.
- Process relationship analysis.
- Endpoint monitoring.

Sysmon Event ID 1 is particularly relevant to process creation investigations.

### 4.3 Windows Sysinternals

**Official Website:**  
https://learn.microsoft.com/en-us/sysinternals/

**Purpose:**
- Windows troubleshooting.
- Process examination.
- System monitoring.
- Security-related diagnostics.

## 5. Browser Forensics Resources

### 5.1 Chromium Documentation

**Official Repository:**  
https://github.com/chromium/chromium

**Purpose:**
- Chromium browser architecture.
- Browser data structures.
- Technical background for Chromium-based browser examination.

### 5.2 SQLite Documentation

**Official Website:**  
https://www.sqlite.org/docs.html

**Purpose:**
- SQLite database structure.
- SQL query reference.
- Database examination.
- Data integrity and database behavior.

### 5.3 Google Chrome Help

**Official Website:**  
https://support.google.com/chrome/

**Purpose:**
- Chrome profile and browsing information.
- Browser history and download behavior.
- Browser configuration reference.

## 6. Evidence Integrity and Hashing

### 6.1 NIST Computer Security Resource Center

**Official Website:**  
https://csrc.nist.gov/

**Purpose:**
- Cryptographic standards.
- Digital evidence security concepts.
- Security guidance.

### 6.2 NIST Secure Hash Standard

**Publication:** FIPS PUB 180-4

https://csrc.nist.gov/pubs/fips/180-4/upd1/final

**Purpose:**
- Understand the SHA-256 algorithm.
- Reference cryptographic hash functions.
- Support evidence integrity verification.

### 6.3 NIST Digital Forensics Guidance

**Publication:** NIST SP 800-86 — Guide to Integrating Forensic Techniques into Incident Response

https://csrc.nist.gov/pubs/sp/800/86/final

**Purpose:**
- Understand forensic investigation methodology.
- Integrate digital forensics into incident response.
- Support evidence collection and analysis.
- Document investigative findings.

## 7. MITRE ATT&CK

**Official Website:**  
https://attack.mitre.org/

**Purpose:**
- Understand adversary tactics and techniques.
- Support security investigation terminology.
- Contextualize suspicious endpoint activity.
- Connect forensic observations with threat-detection workflows.

MITRE ATT&CK is a supplementary reference for interpreting potentially suspicious activity. Mapping an artifact to a technique does not independently prove that an adversary performed the activity.

## 8. Reference Usage in This Project

| Project component | Relevant resources |
|---|---|
| Evidence acquisition | FTK Imager, Microsoft documentation |
| Event log analysis | Microsoft Event Log, Sysmon |
| Registry forensics | Registry Explorer, Microsoft Registry documentation |
| Filesystem forensics | Autopsy, Eric Zimmerman's Tools |
| Browser forensics | SQLite, Chromium |
| Execution artifacts | PECmd, AmcacheParser, Sysmon |
| Evidence integrity | NIST FIPS 180-4 |
| Investigation methodology | NIST SP 800-86 |
| Threat context | MITRE ATT&CK |

## 9. Research and Documentation Disclaimer

The resources listed above are provided for educational and technical reference.

Tool documentation, Windows behavior, artifact formats, and software capabilities may change over time. Investigators should consult the relevant official documentation and validate tool compatibility before performing forensic examinations.

This project is an educational Windows Digital Forensics portfolio project. It does not claim certification, legal admissibility, or professional forensic accreditation.

All investigations must be performed on systems and data for which appropriate authorization has been obtained.

## 10. Conclusion

These references provide the technical foundation for the Windows Digital Forensics project.

They support repeatable investigation practices, accurate artifact interpretation, evidence integrity, and responsible digital forensic reporting.

