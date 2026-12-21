

# Windows Digital Evidence Analysis Report

## 1. Report Information

| Field | Details |
|---|---|
| Report ID | DFIR-REPORT-002 |
| Project | Windows Digital Forensics |
| Report Type | Evidence Analysis |
| Platform | Windows 11 |
| Classification | Illustrative Portfolio Report |
| Version | 1.0 |
| Status | Demonstration Template |

## 2. Purpose

This report documents a structured approach to examining Windows digital evidence.

It explains the relevant forensic artifacts, the information they may provide, the methods used to examine them, and the limitations associated with their interpretation.

The objective is to demonstrate evidence-based analysis rather than relying on isolated indicators or unsupported assumptions.

## 3. Evidence Categories

The project examines five primary evidence categories.

| Category | Primary artifacts | Investigation purpose |
|---|---|---|
| Authentication | Security Event Logs | Account activity |
| Removable media | USBSTOR, Enum\USB | Device recognition |
| Execution | Prefetch, Amcache, Shimcache | Program activity |
| Browser | History, URLs, Visits, Downloads | Web activity |
| Integrity | SHA-256 records | Evidence verification |

## 4. Authentication Evidence Analysis

### 4.1 Relevant Event IDs

| Event ID | Description |
|---|---|
| 4624 | Successful logon |
| 4625 | Failed logon |
| 4634 | Logoff |
| 4648 | Explicit credential logon |
| 4672 | Special privileges assigned |
| 4688 | Process creation |

### 4.2 Examination Method

The investigator examines Security Event Logs through Event Viewer or PowerShell.

Example:

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4625,4624
} -MaxEvents 100 |
Select-Object TimeCreated, Id, Message
```

### 4.3 Analysis Considerations

- Account identity.
- Logon type.
- Source workstation.
- Source network address.
- Failure status.
- Surrounding authentication events.
- Account privileges.

### 4.4 Interpretation

Repeated failed authentication records may justify further investigation.

However, legitimate typing errors, automated services, and scheduled tasks can also generate failed logon events.

Corroboration is required before identifying an activity as malicious.

## 5. USB Device Evidence Analysis

### 5.1 Relevant Artifacts

| Artifact | Location |
|---|---|
| USBSTOR | SYSTEM registry hive |
| Enum\USB | SYSTEM registry hive |
| MountedDevices | SYSTEM registry hive |
| Device installation log | C:\Windows\INF\setupapi.dev.log |

### 5.2 Examination Method

Example read-only query:

```powershell
reg query "HKLM\SYSTEM\CurrentControlSet\Enum\USBSTOR" /s
```

Examine acquired registry data with Registry Explorer.

### 5.3 Analysis Considerations

- Device description.
- Vendor and product identifiers.
- Device instance identifier.
- Available serial information.
- Device installation records.
- Related volume mappings.
- Available timestamp context.

### 5.4 Interpretation

Registry and installation artifacts may indicate that Windows recognized a USB device.

They do not independently prove that files were accessed, copied, deleted, or transferred.

## 6. Program Execution Evidence Analysis

### 6.1 Relevant Artifacts

| Artifact | Investigative relevance |
|---|---|
| Prefetch | Execution-related information |
| Amcache | Application inventory and compatibility information |
| Shimcache | Application compatibility cache |
| UserAssist | Graphical user-interface activity artifacts |
| Event ID 4688 | Process creation |
| Sysmon Event ID 1 | Process creation telemetry |

### 6.2 Examination Method

Example:

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4688
} -MaxEvents 100 |
Select-Object TimeCreated, Message
```

If Sysmon is configured:

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'Microsoft-Windows-Sysmon/Operational'
    Id = 1
} -MaxEvents 100 |
Select-Object TimeCreated, Message
```

### 6.3 Analysis Considerations

- Executable filename.
- File path.
- Process creation timestamp.
- Parent process.
- User account.
- Available file hash.
- File signature.
- Correlation across execution artifacts.

### 6.4 Interpretation

Execution-related artifacts have different meanings and limitations.

A defensible conclusion should use multiple sources where possible and avoid treating an isolated Amcache or Shimcache record as definitive proof of execution.

## 7. Browser Evidence Analysis

### 7.1 Relevant Artifacts

- History database.
- URLs table.
- Visits table.
- Downloads table.
- Browser profile information.
- Related SQLite WAL and SHM files.

### 7.2 Examination Method

Use DB Browser for SQLite to inspect acquired browser databases.

Example SQL:

```sql
SELECT
    url,
    title,
    visit_count,
    last_visit_time
FROM urls
ORDER BY last_visit_time DESC;
```

### 7.3 Analysis Considerations

- Browser profile identification.
- Recorded URL.
- Visit metadata.
- Download paths.
- Download timestamps.
- Related file metadata.
- Browser database integrity.

### 7.4 Interpretation

Browser history can support the reconstruction of recorded browsing activity.

It does not automatically establish who performed the activity or whether a downloaded file was executed.

## 8. Evidence Integrity Analysis

Evidence integrity is an important component of the forensic process.

SHA-256 hashing can be used to verify whether two files have matching contents.

Example:

```powershell
Get-FileHash "C:\Evidence\original.evtx" -Algorithm SHA256

Get-FileHash "C:\Evidence\working-copy.evtx" -Algorithm SHA256
```

### Integrity Record Template

| Field | Value |
|---|---|
| Evidence ID | EV-001 |
| Evidence filename | |
| Hash algorithm | SHA-256 |
| Original hash | |
| Working-copy hash | |
| Comparison result | |
| Verification date | |
| Verified by | |

Only enter actual hash values obtained from your own evidence.

## 9. Evidence Correlation Matrix

| Investigation | Primary evidence | Supporting evidence |
|---|---|---|
| Suspicious logon | Event ID 4625 | 4624, 4672, account records |
| USB activity | USBSTOR | Enum\USB, SetupAPI.dev.log |
| Program execution | Process creation logs | Prefetch, Amcache, file metadata |
| Browser activity | History database | Downloads, filesystem metadata |

Correlation strengthens the investigative interpretation when the records are consistent and their limitations are understood.

## 10. Evidence Confidence Assessment

Use the following qualitative assessment framework:

| Level | Meaning |
|---|---|
| High | Multiple consistent sources support the interpretation |
| Moderate | Relevant evidence exists but some corroboration is missing |
| Low | Limited or ambiguous evidence |
| Inconclusive | Available evidence does not support a reliable determination |

Do not assign a confidence level without reviewing the actual evidence.

## 11. Evidence Analysis Limitations

- Evidence may be incomplete.
- Artifacts may have been altered or deleted before collection.
- Different Windows versions may produce different artifacts.
- Event logging depends on system configuration.
- Timestamps can have different meanings.
- Similar artifacts may have legitimate explanations.
- File hashes identify file contents, not intent or authorship.

## 12. Conclusion

The evidence analysis methodology demonstrates how multiple Windows artifacts can be examined and correlated to support digital forensic investigations.

A reliable analysis requires preservation, repeatable examination procedures, contextual interpretation, and clear documentation of uncertainty.

**Report status:** Illustrative evidence-analysis report. Populate with verified evidence before using it as a real forensic conclusion.

