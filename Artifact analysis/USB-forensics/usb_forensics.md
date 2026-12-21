
# Windows USB Device Forensics

## 1. Overview

USB Device Forensics is the examination of Windows artifacts associated with removable storage devices and other USB-connected hardware.

Windows may retain information about recognized USB devices, device installation, volume mappings, and related system activity.

These artifacts can support investigations involving removable-media usage, suspected unauthorized device connections, and possible data movement.

## 2. Objectives

- Identify USB-related Registry artifacts.
- Examine available device installation records.
- Review relevant Windows event logs.
- Correlate device identifiers and timestamps.
- Examine related filesystem activity.
- Document findings without overstating what the evidence proves.

## 3. Tools and Technologies

| Tool | Purpose |
|---|---|
| Registry Explorer | Examine acquired Registry hives |
| Registry Editor | Inspect Registry locations |
| Event Viewer | Review device-related Windows events |
| PowerShell | Collect system and event information |
| Autopsy | Examine relevant filesystem evidence |
| SHA-256 | Verify collected evidence integrity |

## 4. Important USB-Related Artifacts

### 4.1 USBSTOR Registry Key

Typical location:

```text
HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Enum\USBSTOR
```

This location may contain information about USB storage devices recognized by Windows.

Read-only query:

```powershell
reg query "HKLM\SYSTEM\CurrentControlSet\Enum\USBSTOR"
```

### 4.2 USB Device Enumeration

Typical location:

```text
HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Enum\USB
```

This key may contain information about enumerated USB devices, including devices that are not necessarily storage devices.

Read-only query:

```powershell
reg query "HKLM\SYSTEM\CurrentControlSet\Enum\USB"
```

### 4.3 MountedDevices

Typical location:

```text
HKEY_LOCAL_MACHINE\SYSTEM\MountedDevices
```

This key may contain volume mappings and device-related identifiers.

Read-only query:

```powershell
reg query "HKLM\SYSTEM\MountedDevices"
```

### 4.4 Device Installation Records

Windows may retain device installation information under locations such as:

```text
C:\Windows\INF\setupapi.dev.log
```

This log can contain information about device installation and configuration activity.

Review a preserved copy using a text editor or suitable forensic tool.

## 5. Identifying USB Device Information

During Registry examination, record available fields such as:

- Device vendor information
- Product information
- Device instance identifier
- Serial-number-related information
- Registry key path
- Available timestamps
- Associated volume information

Device identifiers can help correlate artifacts from different sources.

However, identifiers may be incomplete, shared, or represented differently across artifacts.

## 6. Reviewing Windows Event Logs

Windows can record device-related activity in multiple event channels.

The available records depend on the Windows version, device, drivers, and logging configuration.

Use Event Viewer to inspect relevant channels under:

`Applications and Services Logs → Microsoft → Windows`

Look for device installation or driver-related channels that are available on the examined system.

Example PowerShell search across the System log:

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'System'
} -MaxEvents 200 |
Where-Object {
    $_.Message -match 'USB|device|storage'
} |
Select-Object TimeCreated, Id, ProviderName, Message
```

This is a broad text search, not a definitive USB event detector. Review provider names, event details, and system context before classifying an event.

## 7. Correlating USB Artifacts

A reliable USB investigation should compare multiple independent evidence sources.

| Evidence source | Information it may provide |
|---|---|
| USBSTOR | Recognized USB storage device information |
| Enum\USB | USB device enumeration details |
| MountedDevices | Volume and device mapping information |
| SetupAPI.dev.log | Device installation records |
| Windows event logs | Relevant device or driver events |
| Filesystem artifacts | File and directory activity |
| User activity artifacts | Additional user-context information, where available |

Correlation questions:

1. Do device identifiers appear in multiple sources?
2. Are the timestamps consistent?
3. Is there evidence of device installation or recognition?
4. Is there evidence that a volume was mounted?
5. Are there independent records of file activity?
6. Are there alternative explanations for the observed activity?

## 8. Investigating Possible File Transfer

A USB device being recognized does not prove that data was copied to or from it.

To investigate possible file transfer, examine multiple sources where available:

- Filesystem metadata
- File creation and modification records
- USN Journal records
- Relevant application records
- Event logs
- Available USB device information
- Source and destination file hashes

A matching file hash can indicate identical contents in two files, but does not independently prove when, how, or by whom the files were transferred.

## 9. Example Investigation Scenario

**Scenario:** An organization reports that an unknown removable storage device may have been connected to a Windows workstation.

Potential examination steps:

1. Identify the authorized endpoint and relevant time window.
2. Acquire the appropriate Registry hives and event logs.
3. Examine USBSTOR and USB enumeration information.
4. Review MountedDevices.
5. Examine the available SetupAPI device installation log.
6. Search relevant Windows event channels.
7. Correlate device information and timestamps.
8. Examine related filesystem artifacts for possible file activity.
9. Record the evidence and distinguish confirmed observations from hypotheses.

This is an illustrative workflow, not a claim that an unknown device was found or that files were transferred.

## 10. Findings Documentation Template

| Field | Details |
|---|---|
| Case ID | Not recorded |
| Evidence ID | Not recorded |
| Device description | Not recorded |
| Device identifier | Not recorded |
| Registry location | Not recorded |
| Installation evidence | Not recorded |
| Volume mapping | Not recorded |
| Relevant event records | Not recorded |
| Relevant timestamps | Not recorded |
| Filesystem correlation | Not recorded |
| Observation | Pending analysis |
| Interpretation | Pending analysis |
| Limitations | Not recorded |

## 11. Limitations

- Registry artifacts may be incomplete.
- Some devices may not appear under USBSTOR.
- Device identifiers do not necessarily identify an individual user.
- Device installation records do not prove file transfer.
- Event logging may be disabled or incomplete.
- Timestamps may require careful interpretation.
- Some devices may share generic identifiers.
- Multiple evidence sources are necessary to support conclusions about data movement.

## 12. Conclusion

USB device forensics helps investigators examine removable-device recognition, installation records, volume mappings, and potentially related filesystem activity.

A defensible investigation correlates multiple artifacts and distinguishes device recognition from actual data access or transfer.
