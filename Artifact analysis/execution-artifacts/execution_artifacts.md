
# Windows Program Execution Artifacts

## 1. Overview

Windows Program Execution Forensics is the examination of operating system artifacts that may provide information about application execution, program compatibility, user-interactive activity, and process creation.

Windows maintains several artifacts that can help investigators determine whether an executable may have been present, referenced, or executed.

These artifacts must be interpreted carefully because not every execution-related artifact independently proves that a program executed successfully.

## 2. Objectives

- Identify important Windows execution-related artifacts.
- Examine Prefetch files.
- Understand Amcache and Shimcache.
- Examine UserAssist information.
- Correlate process creation events with other artifacts.
- Investigate suspicious executable files.
- Document evidence-based conclusions and limitations.

## 3. Tools and Technologies

| Tool | Purpose |
|---|---|
| Eric Zimmerman's tools | Parse selected Windows forensic artifacts |
| Registry Explorer | Examine acquired Registry hives |
| Autopsy | Examine executable files and filesystem artifacts |
| Event Viewer | Review process creation events |
| PowerShell | Collect file metadata and hashes |
| SHA-256 | Verify file integrity |

## 4. Important Execution Artifacts

| Artifact | Typical location or source | Potential forensic value |
|---|---|---|
| Prefetch | `C:\Windows\Prefetch` | Execution-related information for applications |
| Amcache | `C:\Windows\AppCompat\Programs\Amcache.hve` | Application inventory and compatibility-related information |
| Shimcache | SYSTEM Registry hive | Application compatibility information |
| UserAssist | NTUSER.DAT | Certain user-interactive program activity |
| Security Event 4688 | Security.evtx | Process creation records when auditing is enabled |
| Sysmon Event 1 | Sysmon Operational log | Process creation telemetry when Sysmon is configured |

Artifact availability varies with Windows version, configuration, retention, and user activity.

## 5. Prefetch Examination

Prefetch is a Windows mechanism designed to improve application startup performance.

Typical location:

```text
C:\Windows\Prefetch
```

Prefetch files may contain information such as:

- Executable-related filename
- Execution-related metadata
- Run-count information, depending on the version
- Referenced file information
- Available execution-related timestamps

### Examination workflow

1. Identify the relevant Prefetch files.
2. Preserve the files as evidence.
3. Calculate their SHA-256 hashes.
4. Create working copies.
5. Use a suitable parser, such as PECmd from Eric Zimmerman's tools.
6. Review parsed records.
7. Correlate available information with event logs and filesystem artifacts.

### Important considerations

- Prefetch may be disabled or unavailable.
- Retention and file availability vary.
- Prefetch timestamps should be interpreted using the parser's documentation.
- A Prefetch record should be correlated with other evidence before reaching an execution conclusion.

## 6. Amcache Examination

Amcache is a Windows artifact associated with application inventory and compatibility-related information.

A commonly examined hive is:

```text
C:\Windows\AppCompat\Programs\Amcache.hve
```

Potentially useful information may include:

- Application identifiers
- Executable paths
- File metadata
- Publisher information
- Hash-related information, depending on the record and Windows version

### Examination workflow

1. Acquire the relevant hive through an authorized procedure.
2. Preserve the original acquired hive.
3. Verify its SHA-256 hash.
4. Create a working copy.
5. Open the hive using a suitable forensic parser.
6. Review available application records.
7. Correlate findings with Prefetch, event logs, and filesystem evidence.

**Important:** An Amcache entry does not independently prove that an application executed. Its meaning depends on the artifact type, Windows version, and parser interpretation.

## 7. Shimcache Examination

Shimcache, also known as AppCompatCache, is associated with Windows application compatibility functionality.

It is stored within the SYSTEM Registry hive.

Potential examination information includes:

- Application path
- Available metadata
- Entry-related information
- Timestamp-related fields, where applicable

### Examination workflow

1. Acquire the SYSTEM hive.
2. Preserve and hash the acquired file.
3. Open a working copy in Registry Explorer or another suitable parser.
4. Locate the AppCompatCache information.
5. Examine parsed entries.
6. Correlate entries with other execution-related artifacts.

Shimcache is not a universal execution log. The presence of an entry does not independently establish that an application executed.

## 8. UserAssist Examination

UserAssist is a Registry artifact associated with certain types of user-interactive program activity.

Typical location:

```text
HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\UserAssist
```

UserAssist information may require decoding before meaningful interpretation.

### Examination workflow

1. Identify the relevant user's NTUSER.DAT hive.
2. Preserve the acquired hive.
3. Calculate its SHA-256 hash.
4. Open a working copy in Registry Explorer.
5. Locate the UserAssist entries.
6. Use an appropriate parser to decode the data.
7. Review available application-related information.
8. Correlate findings with other evidence.

UserAssist should not be treated as a complete record of every application launched by a user.

## 9. Process Creation Event Analysis

Windows Security Event ID 4688 may record process creation when the relevant audit policy is enabled.

Example PowerShell query:

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4688
} -MaxEvents 50 |
Select-Object TimeCreated, Id, Message
```

Review available fields:

- New process name
- Creator process name
- Process identifier
- Subject account
- Command line, if command-line auditing is enabled
- Event timestamp

Process creation events can provide useful context, but logging settings determine which fields are available.

## 10. Sysmon Process Creation Analysis

If Sysmon is installed and configured, Event ID 1 can provide process creation telemetry.

The event may include:

- Image path
- Command line
- Parent image
- Process ID
- Parent process ID
- User information
- Hash information, when configured

Example PowerShell query:

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'Microsoft-Windows-Sysmon/Operational'
    Id = 1
} -MaxEvents 50 |
Select-Object TimeCreated, Id, Message
```

The channel and event availability must be confirmed on the examined system.

## 11. Suspicious Executable Examination

When an unfamiliar executable is identified, consider examining:

- File path
- File size
- File extension
- Creation and modification timestamps
- Digital signature information
- SHA-256 hash
- Available execution artifacts
- Parent process information
- Related network or file activity

Example PowerShell metadata query:

```powershell
Get-Item "C:\Path\To\sample.exe" |
Select-Object FullName, Length, CreationTime, LastWriteTime
```

Calculate its hash:

```powershell
Get-FileHash "C:\Path\To\sample.exe" -Algorithm SHA256
```

Review signature information:

```powershell
Get-AuthenticodeSignature "C:\Path\To\sample.exe" |
Select-Object Status, StatusMessage, SignerCertificate
```

An unsigned executable is not automatically malicious, and a valid signature does not guarantee that a file is safe.

Do not execute a suspicious sample on the evidence system.

## 12. Execution Artifact Correlation

A stronger examination correlates multiple independent artifacts.

| Evidence source | Potential contribution |
|---|---|
| Prefetch | Execution-related information |
| Amcache | Application inventory and compatibility information |
| Shimcache | Application compatibility-related entries |
| UserAssist | Certain user-interactive activity |
| Security Event 4688 | Process creation records |
| Sysmon Event 1 | Detailed process creation telemetry |
| Filesystem metadata | File presence and available timestamps |

Correlation questions:

1. Is the executable present in the filesystem?
2. Are there execution-related records?
3. Do event logs show process creation?
4. Does the parent process provide useful context?
5. Are the timestamps consistent?
6. Do the artifacts refer to the same executable?
7. Are there alternative explanations for the records?

## 13. Example Investigation Scenario

**Scenario:** An investigator is examining a Windows workstation after receiving a report of an unfamiliar application.

Potential examination steps:

1. Identify the executable and preserve its metadata.
2. Calculate its SHA-256 hash.
3. Examine available Prefetch records.
4. Review Amcache and Shimcache artifacts.
5. Examine UserAssist information for the relevant profile.
6. Review Security Event 4688 and Sysmon Event 1, if available.
7. Correlate timestamps, paths, and process information.
8. Document observations, confidence, and limitations.

This is an illustrative investigation workflow, not a claim that a suspicious executable was discovered or executed.

## 14. Findings Documentation Template

| Field | Details |
|---|---|
| Case ID | Not recorded |
| Evidence ID | Not recorded |
| Executable name | Not recorded |
| Executable path | Not recorded |
| SHA-256 | Pending |
| Artifact examined | Not recorded |
| Relevant event ID | Not recorded |
| Process information | Not recorded |
| Relevant timestamp | Not recorded |
| Parser or tool | Not recorded |
| Observation | Pending analysis |
| Interpretation | Pending analysis |
| Corroborating evidence | Not recorded |

## 15. Limitations

- Execution artifacts vary across Windows versions.
- Some artifacts may be disabled, missing, or overwritten.
- Prefetch is not available in every configuration.
- Amcache entries do not independently prove execution.
- Shimcache is not a definitive execution log.
- UserAssist covers only certain user-interactive activity.
- Process creation auditing may be disabled or incomplete.
- An executable's presence does not establish malicious intent.

## 16. Conclusion

Windows execution artifact analysis helps investigators examine application-related records, process creation telemetry, and other evidence that may indicate program activity.

The most reliable conclusions come from correlating multiple independent artifacts and clearly distinguishing observed facts from interpretations.
