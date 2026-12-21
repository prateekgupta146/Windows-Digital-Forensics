# Windows Digital Forensics & Incident Investigation Lab

A practical Windows Digital Forensics and Incident Response (DFIR) portfolio project focused on evidence acquisition, preservation, Windows artifact analysis, timeline reconstruction, and structured forensic investigations.

This repository documents a structured forensic workflow using Windows-native artifacts and commonly used digital forensics tools. It includes investigation guides, PowerShell collection scripts, evidence-handling templates, artifact-analysis documentation, and illustrative investigation scenarios.

> **Project note:** This repository is an educational portfolio project. Sample cases and AI-generated visuals are illustrative. They must not be interpreted as genuine forensic evidence or proof of a real-world investigation.

---

## 1. Project Overview

Windows systems generate valuable forensic artifacts that can support investigations into suspicious logons, unauthorized device activity, unexpected program execution, and browser activity.

This project explores how those artifacts can be collected, preserved, examined, correlated, and documented through a repeatable forensic investigation workflow.

The project covers:

- Windows Security, System, Application, and Sysmon event logs.
- Windows Registry artifacts and USB device history.
- NTFS filesystem metadata and file-system artifacts.
- Browser history and download records.
- Program execution artifacts, including Prefetch and Amcache.
- SHA-256 evidence integrity verification.
- Evidence inventory and chain-of-custody documentation.
- Investigation timelines and structured forensic reporting.

## 2. Project Objectives

1. Understand Windows digital forensic evidence sources.
2. Develop a structured evidence acquisition and preservation workflow.
3. Examine Windows event logs for authentication and system activity.
4. Investigate Registry artifacts related to user and device activity.
5. Analyze filesystem, browser, USB, and execution artifacts.
6. Verify evidence integrity using SHA-256 hashes.
7. Correlate multiple artifacts to develop investigation timelines.
8. Document findings, limitations, and recommendations in forensic reports.
9. Use PowerShell to automate selected collection and verification tasks.

## 3. Investigation Workflow

The project follows a structured forensic workflow:

```mermaid
flowchart TD
    A[Identify Investigation Scope] --> B[Prepare Forensic Environment]
    B --> C[Acquire Evidence]
    C --> D[Preserve Original Evidence]
    D --> E[Calculate SHA-256 Hashes]
    E --> F[Analyze Windows Artifacts]
    F --> G[Correlate Evidence]
    G --> H[Build Investigation Timeline]
    H --> I[Document Findings]
    I --> J[Prepare Forensic Report]
```

The original evidence should remain protected. Analysis should be performed on verified working copies whenever possible.

## 4. Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| Windows 11 | Primary forensic environment |
| PowerShell | Evidence collection and automation |
| Event Viewer | Windows event-log examination |
| FTK Imager | Forensic acquisition and evidence imaging |
| Autopsy | Disk and filesystem analysis |
| Registry Explorer | Windows Registry artifact analysis |
| Eric Zimmerman's Tools | Windows artifact parsing |
| DB Browser for SQLite | Browser database examination |
| Python | Supporting analysis and automation |
| SHA-256 | Evidence integrity verification |
| Volatility 3 | Optional memory forensics |

Tool availability and configuration may vary by environment. Volatility 3 is an optional extension rather than a required component of the core workflow.

## 5. Repository Structure

```text
Windows-Digital-Forensics/
│
├── README.md
│
├── docs/
│   ├── PROJECT_OVERVIEW.md
│   ├── FORENSIC_METHODOLOGY.md
│   ├── EVIDENCE_HANDLING.md
│   ├── WINDOWS_ARTIFACT_REFERENCE.md
│   ├── INVESTIGATION_WORKFLOW.md
│   ├── TOOLS_AND_TECHNOLOGIES.md
│   └── LIMITATIONS_AND_ASSUMPTIONS.md
│
├── evidence/
│   ├── evidence_inventory/
│   │   └── EVIDENCE_INVENTORY.md
│   ├── hash_records/
│   │   └── HASH_VERIFICATION_RECORD.md
│   └── chain_of_custody/
│       └── CHAIN_OF_CUSTODY.md
│
├── acquisition/
│   ├── disk_acquisition/
│   │   └── DISK_ACQUISITION_GUIDE.md
│   ├── event_log_collection/
│   │   └── EVENT_LOG_COLLECTION.md
│   ├── registry_collection/
│   │   └── REGISTRY_COLLECTION.md
│   └── evidence_preservation/
│       └── EVIDENCE_PRESERVATION.md
│
├── artifact-analysis/
│   ├── event-log-forensics/
│   │   └── EVENT_LOG_FORENSICS.md
│   ├── registry-forensics/
│   │   └── REGISTRY_FORENSICS.md
│   ├── filesystem-forensics/
│   │   └── FILESYSTEM_FORENSICS.md
│   ├── browser-forensics/
│   │   └── BROWSER_FORENSICS.md
│   ├── usb-forensics/
│   │   └── USB_FORENSICS.md
│   └── execution-artifacts/
│       └── EXECUTION_ARTIFACTS.md
│
├── investigations/
│   ├── case-01-suspicious-logon.md
│   ├── case-02-unauthorized-usb-activity.md
│   ├── case-03-suspicious-program-execution.md
│   └── case-04-browser-activity-investigation.md
│
├── reports/
│   ├── FORENSIC_INVESTIGATION_REPORT.md
│   ├── EVIDENCE_ANALYSIS_REPORT.md
│   └── TIMELINE_REPORT.md
│
├── scripts/
│   ├── hash_verification.ps1
│   ├── event_log_collection.ps1
│   └── system_information.ps1
│
├── screenshots/
│   ├── evidence-acquisition/
│   ├── event-log-analysis/
│   ├── registry-analysis/
│   ├── filesystem-analysis/
│   ├── browser-analysis/
│   ├── usb-analysis/
│   └── investigation-reports/
│
└── references/
    └── REFERENCES.md
```

## 6. Evidence Acquisition and Preservation

Evidence handling is a fundamental part of digital forensics.

This project documents procedures for:

- Identifying and recording evidence sources.
- Maintaining an evidence inventory.
- Acquiring disk images and Windows event logs.
- Exporting relevant Registry hives.
- Preserving original evidence.
- Creating verified working copies.
- Calculating SHA-256 hashes.
- Recording evidence transfers and handling activities.

A matching hash supports the conclusion that two files have identical contents at the time of comparison. It does not independently establish the authenticity or origin of evidence.

See the [`evidence/`](evidence/) and [`acquisition/`](acquisition/) directories for detailed documentation.

## 7. Windows Artifact Analysis

### Event Log Forensics

Examines Windows event logs to investigate:

- Successful logons — Event ID 4624.
- Failed logons — Event ID 4625.
- Logoff activity — Event ID 4634.
- Explicit credential usage — Event ID 4648.
- Special privilege assignments — Event ID 4672.
- Process creation — Event ID 4688, when the required auditing is enabled.
- Sysmon process creation — Event ID 1, when Sysmon is configured.

### Registry Forensics

Examines selected Registry locations and acquired hives for:

- USB device recognition.
- Mounted device information.
- User activity artifacts.
- Application execution-related records.
- System configuration information.

### Filesystem Forensics

Documents examination of:

- NTFS filesystem structures.
- Master File Table (MFT).
- `$LogFile`.
- `$UsnJrnl`.
- Recycle Bin artifacts.
- Alternate Data Streams.
- File metadata and hashes.

### Browser Forensics

Explores browser artifacts such as:

- Visited URLs.
- Visit timestamps.
- Download records.
- Browser database structures.
- SQLite database examination.

### USB Forensics

Examines USB-related artifacts, including:

- USBSTOR Registry entries.
- USB device enumeration.
- Mounted device information.
- SetupAPI device installation records.
- Relevant Windows event logs.

Device recognition does not independently prove that files were copied to or from a USB device.

### Execution Artifact Analysis

Documents the interpretation of:

- Prefetch.
- Amcache.
- Shimcache.
- UserAssist.
- Windows process creation events.
- Sysmon process creation telemetry.

Individual artifacts must be interpreted in context. Their presence alone does not necessarily prove that a particular executable ran successfully or was malicious.

## 8. Investigation Scenarios

The repository contains four structured investigation scenarios.

| Case | Investigation Focus | Primary Artifacts |
|---|---|---|
| Case 01 | Suspicious Logon Investigation | Security Event Logs |
| Case 02 | Unauthorized USB Activity Investigation | USBSTOR, Registry, SetupAPI |
| Case 03 | Suspicious Program Execution | Prefetch, Amcache, Event Logs |
| Case 04 | Browser Activity Investigation | Browser History, SQLite |

Each case documents the investigation objective, relevant artifacts, examination approach, interpretation, limitations, and recommended response actions.

**Important:** These are educational investigation scenarios. Replace illustrative observations with validated findings from authorized evidence before presenting them as completed real-world investigations.

## 9. PowerShell Automation

The `scripts/` directory contains supporting PowerShell scripts.

### 9.1 Hash Verification

File:

```text
scripts/hash_verification.ps1
```

Purpose:

- Calculate SHA-256 hashes.
- Generate hash records.
- Support original-versus-working-copy comparisons.
- Export verification information.

Example:

```powershell
.\scripts\hash_verification.ps1 -EvidencePath "D:\ForensicEvidence"
```

### 9.2 Event Log Collection

File:

```text
scripts/event_log_collection.ps1
```

Purpose:

- Export selected Windows event logs.
- Record collection status.
- Generate SHA-256 hash information for exported logs.

Example:

```powershell
.\scripts\event_log_collection.ps1
```

### 9.3 System Information Collection

File:

```text
scripts/system_information.ps1
```

Purpose:

- Collect selected operating-system information.
- Record hardware and system configuration.
- Export structured information for documentation.

Example:

```powershell
.\scripts\system_information.ps1
```

Run scripts only on systems you own or are authorized to examine. Review each script's parameters and output locations before execution. Administrator privileges may be required for some collection operations.

If script execution is blocked, review the organization's PowerShell policy rather than changing machine-wide security settings. Any execution-policy adjustment should be authorized and limited to the current process where appropriate.

## 10. Screenshots and Visual Documentation

The `screenshots/` directory organizes visual documentation by forensic activity.

It covers:

- Evidence acquisition and integrity verification.
- Windows event-log analysis.
- Registry examination.
- Filesystem analysis.
- Browser artifact analysis.
- USB investigation.
- Investigation reporting and timeline documentation.

> **Visual integrity notice:** AI-generated or simulated visuals are illustrative portfolio material, not genuine forensic captures. Actual screenshots from validated tool operations should be used when demonstrating practical results. Clearly label illustrative material and never present it as collected evidence.

## 11. How to Use This Repository

1. Start with [`docs/PROJECT_OVERVIEW.md`](docs/PROJECT_OVERVIEW.md).
2. Review the forensic methodology and evidence-handling documentation.
3. Explore the acquisition procedures.
4. Study the artifact-analysis guides.
5. Review the four investigation scenarios.
6. Examine the PowerShell scripts before running them.
7. Use the report templates to document validated findings.
8. Consult the references directory for supporting documentation.

## 12. Security, Legal and Ethical Considerations

This project is intended for authorized educational and defensive forensic activities.

- Obtain authorization before examining any computer, storage device, or user data.
- Preserve original evidence and maintain an appropriate chain of custody.
- Avoid modifying source evidence.
- Protect confidential and personally identifiable information.
- Do not publish credentials, cookies, session tokens, private browser data, or sensitive system identifiers.
- Clearly distinguish observed facts from assumptions and interpretations.
- Document limitations and alternative explanations.
- Do not treat a single artifact as conclusive proof without corroboration.

## 13. Limitations

Forensic artifacts can be incomplete, overwritten, deleted, disabled, or affected by system configuration.

Examples include:

- Event logs may have rolled over or been cleared.
- Process creation auditing may not be enabled.
- Sysmon telemetry depends on installation and configuration.
- Browser records may be absent or incomplete.
- Registry artifacts may not establish the exact time or nature of an action.
- Prefetch and other execution artifacts require contextual interpretation.
- Timestamps may use different formats and time zones.

The absence of an artifact does not necessarily prove that an activity never occurred.

See [`docs/LIMITATIONS_AND_ASSUMPTIONS.md`](docs/LIMITATIONS_AND_ASSUMPTIONS.md) for further details.

## 14. References

Technical documentation and supporting resources are listed in:

[`references/REFERENCES.md`](references/REFERENCES.md)

These include Microsoft documentation, NIST publications, forensic tool documentation, SQLite resources, and MITRE ATT&CK.

## 15. Future Improvements

Potential extensions include:

- Automated forensic timeline generation.
- Additional Windows artifact parsers.
- Memory acquisition and analysis with Volatility 3.
- More structured case documentation.
- Automated evidence-integrity reporting.
- Correlation of endpoint artifacts with SIEM telemetry.
- Additional validated practical investigation cases.

---

## Author and Project Information

**Project:** Windows Digital Forensics & Incident Investigation Lab  
**Domain:** Cybersecurity | Digital Forensics | DFIR | SOC Operations  
**Platform:** Windows 11  
**Focus:** Evidence Acquisition, Artifact Analysis, Investigation and Reporting

This repository is maintained as a cybersecurity learning and portfolio project demonstrating knowledge of Windows forensic artifacts, evidence integrity, investigation methodology, and defensive security practices.
