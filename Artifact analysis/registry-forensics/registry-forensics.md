
# Windows Registry Forensics

## 1. Overview

Windows Registry Forensics is the examination of Registry hives, keys, and values to identify information relevant to a digital investigation.

The Registry stores configuration information about the operating system, installed applications, user profiles, connected devices, and certain types of user activity.

Registry artifacts can help investigators understand system configuration and correlate activity with other forensic evidence.

## 2. Objectives

- Identify important Windows Registry hives.
- Examine selected Registry keys and values.
- Investigate USB device-related artifacts.
- Review application startup and persistence locations.
- Examine user activity-related Registry artifacts.
- Correlate Registry information with event logs and filesystem evidence.

## 3. Tools and Technologies

| Tool | Purpose |
|---|---|
| Registry Editor | Inspect live Registry keys |
| Registry Explorer | Examine acquired Registry hives |
| reg.exe | Query and export Registry information |
| PowerShell | Collect supporting system information |
| SHA-256 | Verify acquired hive integrity |

## 4. Important Registry Hives

| Hive | Forensic relevance |
|---|---|
| SYSTEM | Hardware, services, devices, and system configuration |
| SOFTWARE | Installed applications and machine-wide configuration |
| SAM | Local account database information |
| SECURITY | Local security policy and related information |
| NTUSER.DAT | User-specific settings and activity-related artifacts |
| UsrClass.dat | User shell and application-related configuration |

The availability and interpretation of artifacts depend on Windows version, user activity, and system configuration.

## 5. USB Device Artifacts

Important Registry location:

```text
HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Enum\USBSTOR
```

This key may contain information about USB storage devices recognized by the operating system.

Potential examination fields include:

- Device manufacturer
- Device product information
- Device identifiers
- Serial-number-related subkeys
- Device instance information

Additional location:

```text
HKEY_LOCAL_MACHINE\SYSTEM\MountedDevices
```

This key may contain volume mappings associated with mounted devices.

Example read-only query:

```powershell
reg query "HKLM\SYSTEM\CurrentControlSet\Enum\USBSTOR"
```

Query mounted devices:

```powershell
reg query "HKLM\SYSTEM\MountedDevices"
```

USB Registry artifacts may indicate that a device was recognized by Windows. They do not independently prove that files were copied or that a particular person connected the device.

## 6. UserAssist Examination

UserAssist artifacts are associated with certain types of user-interactive program activity.

Typical Registry location:

```text
HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\UserAssist
```

UserAssist values may require decoding and specialized parsing.

Investigation considerations:

- Identify the user profile associated with the hive.
- Examine available UserAssist entries using a suitable parser.
- Preserve the original hive before analysis.
- Correlate findings with Prefetch, event logs, and other execution evidence.
- Avoid treating an entry as definitive proof of execution by a specific person.

## 7. Application Startup and Run Keys

Machine-wide Run key:

```text
HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Run
```

Current-user Run key:

```text
HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run
```

These keys may contain programs configured to start during logon or startup.

Read-only query:

```powershell
reg query "HKLM\Software\Microsoft\Windows\CurrentVersion\Run"
```

```powershell
reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Run"
```

Examine:

- Value name
- Executable path
- Command-line arguments
- Associated user or machine context
- File metadata and signature
- Related execution artifacts

An entry in a Run key does not prove that the program successfully executed.

## 8. Examining Acquired Registry Hives

Forensic analysis should be performed on preserved copies of acquired Registry hives.

General workflow:

1. Identify the evidence ID and corresponding hive.
2. Verify the acquired hive's SHA-256 hash.
3. Create a separate working copy.
4. Open the working copy in Registry Explorer.
5. Navigate to the relevant Registry location.
6. Review key names, values, and available timestamps.
7. Export or record relevant findings.
8. Correlate observations with other evidence sources.
9. Preserve examination notes and tool information.

Do not edit the original acquired hive.

## 9. Registry Timeline Analysis

Registry examination may provide time-related information, but not every key or value has a meaningful timestamp.

When examining time-related information:

- Record the exact hive and key path.
- Identify the timestamp field being interpreted.
- Record the parser or tool used.
- Document the time zone and conversion method.
- Correlate the result with independent evidence.

Do not assume that a Registry key's last-write timestamp represents the exact time a user performed a specific action.

## 10. Example Investigation Scenario

**Scenario:** An investigator is examining a Windows endpoint following a report of unauthorized removable-device activity.

Potential examination steps:

1. Review the USBSTOR Registry location.
2. Record relevant device identifiers.
3. Review MountedDevices for related volume information.
4. Examine available USB-related event records.
5. Check filesystem timestamps and available file artifacts.
6. Compare the findings with the investigation timeline.
7. Document what the evidence establishes and what remains unknown.

This scenario describes a proposed examination workflow, not a confirmed finding.

## 11. Findings Documentation Template

| Field | Details |
|---|---|
| Case ID | Not recorded |
| Evidence ID | Not recorded |
| Registry hive | Not recorded |
| Registry key path | Not recorded |
| Value name | Not recorded |
| Observed data | Not recorded |
| Relevant timestamp | Not recorded |
| Tool used | Not recorded |
| Interpretation | Pending analysis |
| Corroborating evidence | Not recorded |

## 12. Limitations

- Registry structures differ across Windows versions.
- Some artifacts require specialized decoding.
- Live Registry data may change during system operation.
- A key's last-write time is not necessarily an action timestamp.
- Artifacts may be incomplete or unavailable.
- Registry evidence alone rarely establishes user identity or intent.

## 13. Conclusion

Registry forensics helps investigators examine Windows configuration, device recognition, user-related artifacts, and application startup settings.

The strongest conclusions come from correlating Registry findings with event logs, filesystem artifacts, execution records, and other independent evidence.
