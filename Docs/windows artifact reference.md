
# Windows Forensic Artifact Reference

## 1. Introduction

Windows operating systems generate and maintain multiple artifacts that can provide valuable information during digital forensic investigations.

These artifacts may contain information about user activity, application execution, system configuration, removable devices, file operations, and network-related activity.

This document provides a reference guide to important Windows forensic artifacts examined in this project.

## 2. Windows Event Logs

Windows Event Logs record operating system, application, and security-related activities.

Important log categories:

| Log | Purpose |
|---|---|
| Security | Authentication and security events |
| System | Operating system and service events |
| Application | Application-related events |

### Important Security Event IDs

| Event ID | Description | Investigative Relevance |
|---|---|---|
| 4624 | Successful logon | User authentication investigation |
| 4625 | Failed logon | Authentication failure analysis |
| 4634 | Account logoff | Session termination |
| 4648 | Explicit credential logon | Credential usage investigation |
| 4672 | Special privileges assigned | Privileged session investigation |
| 4688 | Process creation | Application execution analysis |
| 4720 | User account created | Account creation investigation |
| 4722 | User account enabled | Account modification investigation |
| 4726 | User account deleted | Account deletion investigation |
| 1102 | Audit log cleared | Security log clearing investigation |

Event availability depends on Windows auditing configuration and log retention.

## 3. Windows Registry Artifacts

The Windows Registry stores operating system and application configuration information.

Important Registry hives:

| Registry Hive | Description |
|---|---|
| SYSTEM | System configuration and device information |
| SOFTWARE | Installed software and application configuration |
| SAM | Local account database information |
| SECURITY | Local security configuration information |
| NTUSER.DAT | User-specific Registry information |

### Important Registry Locations

**USB Device History**

`SYSTEM\CurrentControlSet\Enum\USBSTOR`

Investigative relevance:
- USB device identification.
- Device model information.
- Device instance information.

**Mounted Devices**

`SYSTEM\MountedDevices`

Investigative relevance:
- Drive mapping information.
- Mounted volume references.

**UserAssist**

`NTUSER.DAT\Software\Microsoft\Windows\CurrentVersion\Explorer\UserAssist`

Investigative relevance:
- Certain user-associated application execution traces.

**Run Keys**

`Software\Microsoft\Windows\CurrentVersion\Run`

Investigative relevance:
- Startup configuration.
- Potential persistence mechanisms.

Registry paths and available values may differ across Windows versions.

## 4. NTFS File System Artifacts

NTFS is the primary file system used by many Windows installations.

Important forensic artifacts include:

| Artifact | Description |
|---|---|
| $MFT | Master File Table |
| $LogFile | NTFS transaction log |
| $UsnJrnl | Change journal |
| $Recycle.Bin | Recycle Bin data |
| $STANDARD_INFORMATION | File metadata attributes |
| $FILE_NAME | File name and metadata attributes |

Investigative relevance:

- File creation and modification.
- File metadata examination.
- Deleted-file investigation.
- File-system activity reconstruction.
- Timestamp correlation.

## 5. Windows Execution Artifacts

Windows maintains several artifacts that can assist in investigating application execution.

| Artifact | Investigative Purpose |
|---|---|
| Prefetch | Application execution-related information |
| Amcache | Application inventory and execution-related traces |
| UserAssist | Certain user-associated application activity |
| Shimcache | Application compatibility-related records |
| BAM/DAM | Background Activity Moderator-related activity |

Important:

An artifact's presence does not automatically prove that a program executed successfully or that a user intentionally launched it. Interpretation requires supporting evidence.

## 6. Browser Forensic Artifacts

Web browsers maintain databases and supporting files that may contain browsing-related information.

Potential artifacts include:

- Browsing history.
- Download history.
- Cookies.
- Cached content.
- Search-related records.
- Browser session information.

Common database formats include SQLite databases.

Investigative relevance:

- Website access investigation.
- Download activity examination.
- Browser activity correlation.
- Identification of potentially suspicious browsing activity.

Browser artifacts may be incomplete, deleted, synchronized, or affected by private browsing and retention settings.

## 7. USB and Removable Device Artifacts

Windows maintains several records related to removable-device connections.

Potential evidence sources include:

- USBSTOR Registry entries.
- MountedDevices Registry information.
- Device installation logs.
- SetupAPI device installation logs.
- Volume identification information.

Investigative relevance:

- Identification of previously connected devices.
- Examination of device installation activity.
- Correlation of device activity with other system events.

A historical device record does not necessarily prove that a specific file was copied to or from the device.

## 8. Memory Forensic Artifacts

Volatile memory may contain information that is not available from disk artifacts alone.

Potential examination areas include:

- Running processes.
- Process relationships.
- Network connection information.
- Loaded modules.
- Command-line information, where available.
- Memory-resident artifacts.

Memory analysis may use specialized tools such as Volatility 3.

Memory acquisition should be performed only when authorized and using a documented procedure.

## 9. Artifact Correlation

Individual artifacts may provide incomplete information.

Combining multiple evidence sources can strengthen investigative conclusions.

Example:

| Evidence Source | Observation |
|---|---|
| Security Event Log | A successful logon event |
| Prefetch | Application execution-related artifact |
| Registry | Relevant application configuration |
| File System | Related file metadata |
| Timeline | Chronological relationship between observations |

Correlated observations should be evaluated for consistency, alternative explanations, and timestamp reliability.

## 10. Conclusion

Windows forensic artifacts provide multiple sources of information for reconstructing system and user activity.

A reliable investigation considers artifact context, collection limitations, timestamp accuracy, and corroborating evidence before reaching conclusions.
