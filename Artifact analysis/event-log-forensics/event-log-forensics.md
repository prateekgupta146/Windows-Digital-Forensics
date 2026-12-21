
# Windows Event Log Forensics

## 1. Overview

Windows Event Log Forensics is the examination of operating system and application event records to identify activity relevant to a digital investigation.

Windows records events related to authentication, account management, process creation, services, system operation, and security auditing.

This analysis helps investigators reconstruct activity timelines, identify unusual behavior, and correlate events across different sources.

## 2. Objectives

- Examine collected Windows EVTX files.
- Identify relevant authentication and account-management events.
- Investigate suspicious logon patterns.
- Examine process creation records.
- Correlate event records using timestamps and account information.
- Document observations and investigation limitations.

## 3. Tools and Technologies

| Tool | Purpose |
|---|---|
| Event Viewer | Review Windows event records |
| PowerShell | Filter and examine event logs |
| wevtutil | Query event log metadata |
| Splunk | Search and correlate imported telemetry, if configured |
| SHA-256 | Verify collected EVTX file integrity |

## 4. Important Event Sources

| Event log | Investigation value |
|---|---|
| Security | Authentication, privileges, account activity |
| System | Service, driver, and operating system events |
| Application | Application errors and activity |
| Sysmon Operational | Process, network, file, and other endpoint telemetry when configured |
| PowerShell Operational | PowerShell operational records when logging is enabled |

The available records depend on Windows configuration, audit policies, retention settings, and installed components.

## 5. Important Security Event IDs

| Event ID | Description | Investigation use |
|---|---|---|
| 4624 | Successful logon | Review successful authentication |
| 4625 | Failed logon | Identify unsuccessful authentication attempts |
| 4634 | Logoff | Review session termination |
| 4648 | Logon using explicit credentials | Examine explicit credential use |
| 4672 | Special privileges assigned to a new logon | Review privileged sessions |
| 4688 | Process creation | Examine process execution |
| 4720 | User account created | Investigate account creation |
| 4722 | User account enabled | Review account changes |
| 4726 | User account deleted | Investigate account deletion |
| 1102 | Audit log cleared | Examine unexpected audit log clearing |

Event IDs must be interpreted with their event details and surrounding context. Their presence alone does not establish malicious activity.

## 6. Authentication Analysis

### 6.1 Failed Logon Analysis

Event ID 4625 records a failed logon.

Example PowerShell query:

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4625
} -MaxEvents 50 |
Select-Object TimeCreated, Id, Message
```

Fields worth reviewing include:

- Account name
- Account domain
- Logon type
- Source network address, when present
- Workstation name, when present
- Failure reason
- Status and substatus codes
- Event timestamp

Investigative questions:

1. Are multiple failed logons associated with the same account?
2. Are attempts occurring within an unusual time window?
3. Are the source addresses or workstation names unexpected?
4. Do failed attempts precede a successful logon?
5. Is the activity consistent with the system's normal usage?

### 6.2 Successful Logon Analysis

Event ID 4624 records a successful logon.

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4624
} -MaxEvents 50 |
Select-Object TimeCreated, Id, Message
```

Review:

- Target account
- Logon type
- Authentication package
- Workstation name
- Source network address, where available
- Logon ID
- Timestamp

Correlate successful logons with relevant failed logons, privilege assignments, and other endpoint activity.

## 7. Logon Type Reference

| Logon type | General meaning |
|---|---|
| 2 | Interactive logon |
| 3 | Network logon |
| 4 | Batch logon |
| 5 | Service logon |
| 7 | Workstation unlock |
| 8 | Network cleartext logon |
| 9 | New credentials |
| 10 | Remote interactive logon |
| 11 | Cached interactive logon |

A logon type describes the authentication context. It does not independently identify the person operating the system.

## 8. Process Creation Analysis

Event ID 4688 may record process creation when the relevant audit policy is enabled.

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4688
} -MaxEvents 50 |
Select-Object TimeCreated, Id, Message
```

Examine available fields such as:

- New process name
- Creator process name
- Process ID
- Subject account
- Command line, if command-line process auditing is enabled
- Event timestamp

Questions to investigate:

- Was an unfamiliar executable launched?
- Does the parent process make sense for the observed activity?
- Is the executable located in an unusual directory?
- Is the account context expected?
- Are related events present in Sysmon or other logs?

## 9. Account Management Analysis

Examples of account-related events:

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4720,4722,4726
} -MaxEvents 50 |
Select-Object TimeCreated, Id, Message
```

Review account creation, enabling, and deletion activity. Correlate the events with the account name, initiating subject, timestamp, and surrounding activity.

## 10. Time-Based Event Correlation

Define an investigation window:

```powershell
$start = Get-Date "2026-01-01 00:00:00"
$end   = Get-Date "2026-01-02 00:00:00"

Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    StartTime = $start
    EndTime = $end
} |
Sort-Object TimeCreated |
Select-Object TimeCreated, Id, Message
```

Replace the example dates with the actual investigation period.

When correlating records:

1. Normalize timestamps to a documented time zone.
2. Compare events from multiple logs.
3. Identify related account names and logon IDs.
4. Examine process and service activity near the relevant times.
5. Document gaps and conflicting records.

## 11. Example Investigation Scenario

**Scenario:** An investigator is reviewing a Windows endpoint after receiving a report of unusual account access.

Potential examination steps:

1. Identify failed logon events (4625).
2. Review successful logons (4624).
3. Compare account names and available source information.
4. Review privileged logon events (4672).
5. Examine process creation events (4688).
6. Build a timeline from the collected records.
7. Record observations and alternative explanations.

This is an illustrative investigation workflow, not a claim that these events were observed on the project system.

## 12. Findings Documentation Template

| Field | Details |
|---|---|
| Case ID | Not recorded |
| Evidence ID | Not recorded |
| Source log | Not recorded |
| Event ID | Not recorded |
| Event timestamp | Not recorded |
| Account | Not recorded |
| Source information | Not recorded |
| Observation | Pending analysis |
| Interpretation | Pending analysis |
| Corroborating evidence | Not recorded |
| Analyst notes | Not recorded |

## 13. Limitations

- Relevant auditing may not have been enabled.
- Logs may have been overwritten due to retention settings.
- Some event fields may be absent or incomplete.
- System clock differences can affect timeline interpretation.
- An event record does not necessarily prove a user's identity or intent.
- Multiple evidence sources are needed for reliable conclusions.

## 14. Conclusion

Windows event log analysis provides a structured method for examining authentication, account management, process creation, and operating system activity.

Correlating event records with Registry, filesystem, browser, and execution artifacts can provide a more complete view of endpoint activity.

All findings should be supported by collected records and documented with appropriate limitations.
