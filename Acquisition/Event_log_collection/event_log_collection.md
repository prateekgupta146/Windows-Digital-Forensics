
# Windows Event Log Collection

## 1. Overview

Windows Event Logs provide records of operating system activity, authentication events, application behavior, service activity, and security-related events.

Collecting these logs is an important step in a Windows digital forensics investigation because they can help establish activity timelines and identify events that require further examination.

This guide describes how to export and review Windows event logs using built-in Windows utilities.

## 2. Objectives

- Identify relevant Windows event log channels.
- Export event logs in their native EVTX format.
- Preserve collected logs for forensic examination.
- Record collection details and file hashes.
- Identify relevant events for further investigation.
- Maintain evidence traceability.

## 3. Tools and Technologies

| Tool | Purpose |
|---|---|
| Event Viewer | View and export Windows event logs |
| PowerShell | Export, query, and inspect event records |
| wevtutil | Export Windows event log channels |
| SHA-256 | Verify collected file integrity |

## 4. Important Windows Event Logs

| Log | Typical investigation purpose |
|---|---|
| Security | Logons, account activity, privileges, and security events |
| System | Service, driver, and operating system activity |
| Application | Application errors and application-generated events |
| Microsoft-Windows-Sysmon/Operational | Endpoint telemetry when Sysmon is installed and configured |
| Microsoft-Windows-PowerShell/Operational | PowerShell operational activity, when logging is enabled |

Availability and event content depend on the Windows version, audit policy, installed software, and logging configuration.

## 5. Collection Using Event Viewer

1. Open the Windows Start menu.
2. Search for **Event Viewer**.
3. Open Event Viewer.
4. Expand **Windows Logs**.
5. Select the required log, such as Security, System, or Application.
6. Review the displayed events and identify the relevant time range.
7. Right-click the selected log.
8. Select **Save All Events As**.
9. Choose the EVTX format and save the exported log to a dedicated evidence collection directory.
10. Record the exported filename, collection time, source log, and operator.

For Sysmon, if installed and configured, navigate to:

`Applications and Services Logs → Microsoft → Windows → Sysmon → Operational`

The exact channel name can be checked on the system before collection.

## 6. Collection Using wevtutil

The following commands export logs from a Windows system that you are authorized to examine.

Create a destination directory first:

```powershell
New-Item -ItemType Directory -Path "D:\ForensicEvidence\EventLogs" -Force
```

Export the Security log:

```powershell
wevtutil epl Security "D:\ForensicEvidence\EventLogs\Security.evtx"
```

Export the System log:

```powershell
wevtutil epl System "D:\ForensicEvidence\EventLogs\System.evtx"
```

Export the Application log:

```powershell
wevtutil epl Application "D:\ForensicEvidence\EventLogs\Application.evtx"
```

If the Sysmon channel exists, export it:

```powershell
wevtutil epl Microsoft-Windows-Sysmon/Operational "D:\ForensicEvidence\EventLogs\Sysmon-Operational.evtx"
```

Some logs, particularly the Security log, may require an elevated PowerShell or Command Prompt session.

Do not clear, overwrite, or modify the original event logs as part of collection.

## 7. Querying Relevant Events with PowerShell

The following examples query events from an exported or accessible Windows event log. They do not modify the source log.

### 7.1 Find failed logon events

Event ID 4625 represents a failed logon.

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4625
} -MaxEvents 20 |
Select-Object TimeCreated, Id, ProviderName, Message
```

### 7.2 Find successful logon events

Event ID 4624 represents a successful logon.

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4624
} -MaxEvents 20 |
Select-Object TimeCreated, Id, ProviderName, Message
```

### 7.3 Find process creation events

Event ID 4688 can record process creation when the relevant audit policy is enabled.

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4688
} -MaxEvents 20 |
Select-Object TimeCreated, Id, Message
```

### 7.4 Find events within a specified time range

```powershell
$start = Get-Date "2026-01-01 00:00:00"
$end   = Get-Date "2026-01-02 00:00:00"

Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    StartTime = $start
    EndTime = $end
} |
Select-Object TimeCreated, Id, ProviderName, Message
```

Change the dates to the actual investigation window. Preserve the original time zone and document any time conversion.

## 8. Event IDs for Investigation

| Event ID | Description | Potential relevance |
|---|---|---|
| 4624 | Successful logon | Review account and logon context |
| 4625 | Failed logon | Investigate unsuccessful authentication |
| 4634 | Logoff | Review session termination |
| 4648 | Logon using explicit credentials | Review explicit credential use |
| 4672 | Special privileges assigned to a new logon | Review privileged sessions |
| 4688 | Process creation | Review process execution |
| 4720 | User account created | Review account creation |
| 4722 | User account enabled | Review account changes |
| 4726 | User account deleted | Review account deletion |
| 1102 | Audit log cleared | Investigate unexpected clearing |

Event IDs must be interpreted in context. An event by itself does not establish malicious intent.

## 9. Hash Verification

After exporting each EVTX file, calculate its SHA-256 hash.

```powershell
Get-FileHash -Path "D:\ForensicEvidence\EventLogs\Security.evtx" -Algorithm SHA256
```

To calculate hashes for all files in the collection directory:

```powershell
Get-ChildItem "D:\ForensicEvidence\EventLogs" -File |
Get-FileHash -Algorithm SHA256
```

Record the results in:

`evidence/hash_records/HASH_VERIFICATION_RECORD.md`

## 10. Collection Record

| Field | Recorded Value |
|---|---|
| Evidence ID | Not recorded |
| Source computer | Not recorded |
| Log channel | Not recorded |
| Export filename | Not recorded |
| Collection date/time | Not recorded |
| Time zone | Not recorded |
| Collection method | Not recorded |
| Operator | Not recorded |
| SHA-256 | Pending |
| Notes | No collection result documented yet |

## 11. Evidence Handling

- Preserve exported EVTX files in their original exported form.
- Store analysis copies separately.
- Calculate and record hashes after collection.
- Restrict access to collected evidence.
- Record transfers and access in the chain-of-custody log.
- Document missing logs, disabled auditing, and collection errors.

## 12. Limitations

- Some events may not exist if auditing was disabled.
- Event retention settings may remove older records.
- Log access may require administrative permissions.
- Event timestamps depend on system time configuration.
- Exported logs may not contain every relevant activity.
- Event records require correlation with other evidence sources.

## 13. Conclusion

Windows event log collection provides a structured source of evidence for investigating authentication, account changes, process creation, and operating system activity.

The collection process should preserve original exported records, document the collection context, and verify file integrity. No actual collection result is claimed by this guide.
