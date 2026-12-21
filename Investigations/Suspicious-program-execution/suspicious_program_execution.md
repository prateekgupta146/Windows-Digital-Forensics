

# Case 03 — Suspicious Program Execution Investigation

## 1. Case Overview

**Case ID:** DFIR-CASE-003  
**Case Name:** Suspicious Program Execution Investigation  
**Investigation Category:** Windows Program Execution Forensics  
**Platform:** Windows 11  
**Primary Tools:** Event Viewer, PowerShell, Registry Explorer, Eric Zimmerman's Tools  
**Related Artifacts:** Prefetch, Amcache, Shimcache, UserAssist, Event ID 4688, Sysmon Event ID 1

This investigation examines Windows artifacts that may provide information about program execution and application activity.

The objective is to identify relevant execution-related artifacts, correlate them with process creation telemetry, and assess whether the available evidence supports a suspicious-program investigation.

No single artifact should automatically be treated as definitive proof of execution.

## 2. Investigation Objectives

- Identify execution-related Windows artifacts.
- Review available process creation events.
- Examine Prefetch and Amcache information.
- Review Shimcache and UserAssist where available.
- Correlate application names, paths, timestamps, and hashes.
- Assess whether the observed activity requires further investigation.

## 3. Evidence Sources

| Artifact | Investigative relevance |
|---|---|
| Prefetch | Application execution-related information |
| Amcache | Application inventory and compatibility-related information |
| Shimcache | Application compatibility cache information |
| UserAssist | User-interface program activity artifacts |
| Security Event ID 4688 | Process creation, if auditing is enabled |
| Sysmon Event ID 1 | Process creation, if Sysmon is configured |
| File metadata | File path, timestamps, size |
| SHA-256 | File integrity and identification |

## 4. Evidence Acquisition

### 4.1 Collect relevant event logs

```powershell
$EvidencePath = "$env:USERPROFILE\Desktop\DFIR-CASE-003"

New-Item -ItemType Directory -Path $EvidencePath -Force

wevtutil epl Security "$EvidencePath\Security.evtx"
```

If Sysmon is installed and its operational log is enabled:

```powershell
wevtutil epl Microsoft-Windows-Sysmon/Operational `
    "$EvidencePath\Sysmon-Operational.evtx"
```

If the Sysmon channel is unavailable, record that fact rather than claiming the log was collected.

### 4.2 Review Prefetch directory

The default location is:

```text
C:\Windows\Prefetch
```

List available files without modifying them:

```powershell
Get-ChildItem "C:\Windows\Prefetch" -File |
Select-Object Name, Length, LastWriteTime
```

### 4.3 Calculate hashes for relevant files

For a collected working copy of a file:

```powershell
Get-FileHash "C:\Evidence\sample.exe" -Algorithm SHA256
```

The path above is an example. Use the actual authorized evidence path in your investigation.

## 5. Process Creation Analysis

### 5.1 Windows Security Event ID 4688

Event ID 4688 can record process creation when the required audit policy is enabled.

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4688
} -MaxEvents 100 |
Select-Object TimeCreated, Id, Message
```

Review:

- New process name
- Creator process name, if available
- Subject account
- Process command line, if command-line auditing is configured
- Related timestamps

Do not assume that command-line information is present in every event.

### 5.2 Sysmon Event ID 1

When Sysmon is installed and configured, Event ID 1 records process creation telemetry.

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'Microsoft-Windows-Sysmon/Operational'
    Id = 1
} -MaxEvents 100 |
Select-Object TimeCreated, Id, Message
```

Review process paths, command lines, hashes, parent process information, and user context where available.

### 5.3 Correlate process activity

Compare process creation events with:

- Prefetch entries
- File-system metadata
- Amcache records
- UserAssist information
- Available endpoint protection records

Look for consistency in process names, paths, timestamps, and hashes.

## 6. Execution Artifact Analysis

### 6.1 Prefetch

Default directory:

```text
C:\Windows\Prefetch
```

Prefetch files can provide application execution-related information, including executable names and execution metadata.

Use a suitable forensic parser, such as PECmd, on an acquired copy.

Do not interpret the presence of a Prefetch file as conclusive proof of a particular user's intent or malicious activity.

### 6.2 Amcache

Amcache information can assist with application inventory and program-related investigations.

Common hive location:

```text
C:\Windows\AppCompat\Programs\Amcache.hve
```

Examine the acquired hive using Registry Explorer or an appropriate parser.

Amcache records do not universally prove that an executable was successfully run.

### 6.3 Shimcache

Shimcache is associated with Windows application compatibility information.

Review it with a parser designed for the relevant Windows version.

Interpret timestamps and execution implications carefully. Shimcache alone should not be treated as definitive proof of execution.

### 6.4 UserAssist

UserAssist artifacts can contain information related to programs launched through the Windows graphical interface.

Review the relevant user hive using Registry Explorer.

Ensure that the hive belongs to the correct user profile and that its context is preserved.

## 7. Illustrative Investigation Scenario

**Scenario:** An analyst is asked to investigate an unfamiliar executable reportedly observed on a Windows workstation.

The investigator reviews available process creation logs and execution-related artifacts.

Fictional sample observations:

| Source | Illustrative observation |
|---|---|
| Security log | A process creation event is available |
| Sysmon | A process creation record is available |
| Prefetch | A matching executable-name entry exists |
| Amcache | Related application information is present |
| File metadata | A sample executable path is identified |

The analyst must establish whether the records refer to the same file and activity. A matching filename alone is insufficient.

## 8. Investigation Workflow

1. Preserve relevant event logs and execution-related artifacts.
2. Verify acquired evidence hashes.
3. Identify the executable name and full path where available.
4. Examine Security Event ID 4688.
5. Review Sysmon Event ID 1 if available.
6. Parse the acquired Prefetch data.
7. Review Amcache and Shimcache information.
8. Examine UserAssist artifacts where relevant.
9. Compare timestamps, paths, process relationships, and hashes.
10. Document confidence, gaps, and alternative explanations.

## 9. Sample Findings

**Illustrative findings only:**

- A process creation event was present in the sample event data.
- An execution-related artifact with a corresponding executable name was identified.
- Application inventory information was available in the sample Amcache data.
- The artifacts required correlation to determine whether they referred to the same executable.
- The illustrative data did not establish malicious intent.

## 10. Investigation Limitations

- Event ID 4688 depends on the relevant audit policy.
- Sysmon records depend on installation and configuration.
- Prefetch may be disabled, unavailable, or affected by system configuration.
- Amcache and Shimcache have interpretation limitations.
- UserAssist does not represent every possible execution method.
- Filenames can be reused or impersonated.
- Timestamps may represent different types of activity and must not be treated as interchangeable.
- Artifact presence alone does not prove malicious execution.

## 11. Recommended Response Actions

If actual evidence identifies a potentially malicious executable:

- Preserve the executable and relevant metadata.
- Calculate and record cryptographic hashes.
- Validate file signatures and reputation using approved tools.
- Review parent-child process relationships.
- Check endpoint protection and other telemetry.
- Escalate according to organizational incident-response procedures.
- Avoid executing suspicious files on the investigated workstation.

## 12. Conclusion

This case demonstrates a multi-artifact approach to Windows program execution investigations. Combining process creation logs with Prefetch, Amcache, Shimcache, and UserAssist can provide stronger context than relying on one artifact.

**Case status:** Illustrative investigation template — actual evidence collection and validation required.

