

# Case 01 — Suspicious Windows Logon Investigation

## 1. Case Overview

**Case ID:** DFIR-CASE-001  
**Case Name:** Suspicious Windows Logon Investigation  
**Investigation Category:** Windows Authentication and Security Event Analysis  
**Platform:** Windows 11  
**Primary Tools:** Event Viewer, PowerShell, Windows Security Logs  
**Related Artifacts:** Security Event Logs, account activity, logon metadata

This investigation demonstrates a structured approach to examining potentially suspicious Windows authentication activity. The objective is to identify unusual or repeated login attempts, correlate failed and successful authentication events, and determine whether the available evidence supports further investigation.

This is an illustrative case scenario. Replace sample observations with verified findings from an authorized investigation before reporting them as actual results.

## 2. Investigation Objectives

- Identify repeated failed Windows authentication attempts.
- Examine successful logons occurring near suspicious failed attempts.
- Identify the account involved and the logon type.
- Review source workstation or network information when available.
- Establish a timeline of relevant authentication events.
- Document findings, limitations, and recommended actions.

## 3. Evidence Sources

| Evidence source | Relevant information |
|---|---|
| Windows Security Event Log | Authentication events |
| Event ID 4625 | Failed logon |
| Event ID 4624 | Successful logon |
| Event ID 4634 | Logoff |
| Event ID 4648 | Logon using explicit credentials |
| Event ID 4672 | Special privileges assigned |
| Account metadata | Account name and account status |
| System time information | Event timestamp and time zone |

## 4. Evidence Acquisition

Collect the Security event log from an authorized Windows system.

Open PowerShell and create a separate collection directory:

```powershell
$EvidencePath = "$env:USERPROFILE\Desktop\DFIR-CASE-001"

New-Item -ItemType Directory -Path $EvidencePath -Force

wevtutil epl Security "$EvidencePath\Security.evtx"
```

Verify that the exported file exists:

```powershell
Get-Item "$EvidencePath\Security.evtx"
```

Calculate its SHA-256 hash:

```powershell
Get-FileHash "$EvidencePath\Security.evtx" -Algorithm SHA256
```

Record the hash, acquisition time, system identifier, collector, and evidence ID in the evidence inventory and chain-of-custody records.

**Preservation note:** Perform analysis on a working copy. Preserve the original exported evidence and do not modify it.

## 5. Event Log Analysis

### 5.1 Identify failed logon attempts

Event ID 4625 records failed logon attempts.

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4625
} -MaxEvents 100 |
Select-Object TimeCreated, Id, ProviderName, Message
```

Review the following fields where present:

- Target account name
- Logon type
- Failure reason
- Status and substatus
- Workstation name
- Source network address
- Authentication package

### 5.2 Identify successful logons

Event ID 4624 records successful logons.

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4624
} -MaxEvents 100 |
Select-Object TimeCreated, Id, ProviderName, Message
```

Compare successful logons with preceding failed attempts. A successful logon after repeated failures may deserve further investigation, but it does not independently prove account compromise.

### 5.3 Examine privileged logons

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4672
} -MaxEvents 50 |
Select-Object TimeCreated, Id, Message
```

Event ID 4672 indicates that special privileges were assigned to a new logon. Determine whether the account and activity are expected.

### 5.4 Review explicit credential usage

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4648
} -MaxEvents 50 |
Select-Object TimeCreated, Id, Message
```

Correlate these records with the account, process, and surrounding authentication activity.

## 6. Logon Type Reference

| Logon type | General meaning |
|---|---|
| 2 | Interactive |
| 3 | Network |
| 4 | Batch |
| 5 | Service |
| 7 | Unlock |
| 8 | Network cleartext |
| 9 | New credentials |
| 10 | Remote interactive |
| 11 | Cached interactive |

A logon type must be interpreted in context. For example, a network logon is not automatically malicious.

## 7. Illustrative Investigation Scenario

**Scenario:** A Windows workstation generates multiple failed authentication records for an account, followed by a successful authentication event.

The following is fictional sample data for demonstrating the investigation workflow.

| Time (illustrative) | Event ID | Sample observation |
|---|---:|---|
| 09:14 | 4625 | Failed authentication for a test account |
| 09:15 | 4625 | Another failed authentication |
| 09:16 | 4625 | Repeated failed authentication |
| 09:19 | 4624 | Successful authentication |
| 09:20 | 4672 | Special privileges assigned |

These events warrant correlation. They do not, by themselves, establish that an attacker gained access.

## 8. Investigation and Correlation

Examine:

1. Whether the failed and successful events involve the same account.
2. Whether the source workstation or network address is consistent.
3. Whether the logon type is expected for the account.
4. Whether the successful logon occurred during a normal working period.
5. Whether privileged activity followed the successful logon.
6. Whether related events appear in other logs.

Where possible, compare the authentication events with endpoint telemetry, network records, account-management events, and relevant incident reports.

## 9. Sample Findings

**Illustrative findings only:**

- Multiple failed authentication events were observed in the sample timeline.
- A successful authentication event followed the failed attempts.
- A privileged-logon event was present in the illustrative sequence.
- The event sequence requires account-owner and source-context validation.
- The sample data alone is insufficient to attribute the activity to a malicious actor.

## 10. Investigation Limitations

- Event logs may be incomplete, cleared, overwritten, or unavailable.
- Event ID 4625 does not always provide a usable source network address.
- Authentication events can be generated by legitimate users, applications, and services.
- Event timestamps must be interpreted with the system time zone and clock accuracy in mind.
- A successful login after failed attempts does not prove a brute-force attack.
- Event ID 4672 does not independently establish malicious privilege escalation.

## 11. Recommended Response Actions

If actual evidence supports suspicious authentication activity:

- Validate the activity with the account owner or system administrator.
- Review the account's recent authentication history.
- Check for unexpected account changes or privileged operations.
- Follow the organization's incident-response procedure.
- Consider credential resets or account restrictions only through authorized response procedures.
- Preserve relevant logs and document all investigative actions.

## 12. Conclusion

This case demonstrates how Windows Security Event Logs can be used to investigate suspicious authentication patterns. Correlating failed logons, successful logons, logon types, and privilege-related events provides a stronger investigative basis than interpreting individual event records in isolation.

**Case status:** Illustrative investigation template — actual evidence collection and validation required.

