

# Case 02 — Unauthorized USB Activity Investigation

## 1. Case Overview

**Case ID:** DFIR-CASE-002  
**Case Name:** Unauthorized USB Activity Investigation  
**Investigation Category:** Removable Media and Windows Device Forensics  
**Platform:** Windows 11  
**Primary Tools:** Registry Editor, Registry Explorer, Event Viewer, PowerShell  
**Related Artifacts:** USBSTOR, Enum\USB, MountedDevices, SetupAPI.dev.log, Windows event logs

This investigation examines Windows artifacts that may indicate the connection and recognition of removable USB storage devices.

The objective is to establish whether a device was recognized by the Windows system, identify available device metadata, and correlate the findings with other evidence.

**Important:** USB recognition does not prove that files were copied, viewed, or removed.

## 2. Investigation Objectives

- Identify removable USB storage device artifacts.
- Examine available device identifiers and descriptive information.
- Review Windows records related to device installation.
- Correlate device artifacts with available timestamps.
- Determine whether the device connection was expected or requires further investigation.
- Document limitations and evidence gaps.

## 3. Evidence Sources

| Artifact | Investigative value |
|---|---|
| SYSTEM registry hive | Device and storage configuration artifacts |
| USBSTOR | USB storage device enumeration |
| Enum\USB | USB device enumeration |
| MountedDevices | Drive-letter and volume mapping artifacts |
| SetupAPI.dev.log | Device installation activity |
| Windows event logs | Supporting device-related activity |
| Device metadata | Vendor, product, and serial information where available |

## 4. Evidence Acquisition

Preserve the SYSTEM registry hive from an authorized source.

For an illustrative live-system collection, use an elevated PowerShell session:

```powershell
$EvidencePath = "$env:USERPROFILE\Desktop\DFIR-CASE-002"

New-Item -ItemType Directory -Path $EvidencePath -Force

reg save HKLM\SYSTEM "$EvidencePath\SYSTEM.hive"
```

Copy the device installation log:

```powershell
Copy-Item "$env:windir\INF\setupapi.dev.log" `
    "$EvidencePath\setupapi.dev.log"
```

Calculate SHA-256 hashes:

```powershell
Get-FileHash "$EvidencePath\SYSTEM.hive" -Algorithm SHA256

Get-FileHash "$EvidencePath\setupapi.dev.log" -Algorithm SHA256
```

Record the collection time, source system, collector, filenames, and hashes.

**Preservation note:** Analyze copies of the acquired artifacts. Do not modify the original evidence.

## 5. Registry Artifact Analysis

### 5.1 USBSTOR

The USBSTOR registry location can contain records of recognized USB mass-storage devices.

```text
HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Enum\USBSTOR
```

Review:

- Device description
- Vendor and product identifiers
- Device instance identifiers
- Serial-like identifiers, where available
- Associated device subkeys

Example read-only query:

```powershell
reg query "HKLM\SYSTEM\CurrentControlSet\Enum\USBSTOR" /s
```

### 5.2 Enum\USB

Review the broader USB device enumeration location:

```text
HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Enum\USB
```

This location can include information about USB devices that are not mass-storage devices.

Do not interpret every entry as a USB flash drive.

### 5.3 MountedDevices

Review volume and drive-letter mapping artifacts:

```text
HKEY_LOCAL_MACHINE\SYSTEM\MountedDevices
```

Example:

```powershell
reg query "HKLM\SYSTEM\MountedDevices"
```

Correlate relevant volume identifiers with other artifacts before associating them with a particular removable device.

## 6. Device Installation Log Analysis

Review the Windows device installation log:

```text
C:\Windows\INF\setupapi.dev.log
```

Search for relevant device identifiers or vendor/product information.

Example PowerShell search:

```powershell
Select-String `
    -Path "$env:windir\INF\setupapi.dev.log" `
    -Pattern "USBSTOR","USB\VID_"
```

Review surrounding entries to understand the device installation context.

The log can provide supporting information about device installation and configuration. Its contents should be correlated with registry and other evidence.

## 7. Illustrative Investigation Scenario

**Scenario:** An organization reports that an unknown removable storage device may have been connected to a Windows workstation.

The investigator examines an acquired SYSTEM hive and the device installation log.

The following is fictional sample data:

| Artifact | Illustrative observation |
|---|---|
| USBSTOR | A sample removable storage device entry |
| Enum\USB | A corresponding device enumeration entry |
| MountedDevices | A possible volume mapping artifact |
| SetupAPI.dev.log | A related device installation record |

These artifacts can support a device-recognition hypothesis. They do not independently demonstrate file access or data exfiltration.

## 8. Investigation Workflow

1. Verify the integrity of the acquired registry hive.
2. Open the working copy using Registry Explorer.
3. Navigate to the USBSTOR location.
4. Record relevant device identifiers.
5. Examine Enum\USB for corresponding device information.
6. Review MountedDevices for possible volume mappings.
7. Search SetupAPI.dev.log for matching identifiers.
8. Compare timestamps and available system activity.
9. Document the strength and limitations of each finding.

## 9. Sample Findings

**Illustrative findings only:**

- A removable storage device entry was identified in the sample USBSTOR data.
- Related USB enumeration information was available.
- A device installation record was present in the illustrative log.
- A possible volume mapping artifact required further correlation.
- The available sample artifacts did not establish that files were transferred.

## 10. Investigation Limitations

- Registry artifacts may remain after a device is disconnected.
- Registry data can be incomplete or affected by system configuration.
- Device identifiers may not uniquely establish the physical owner of a device.
- Device installation records do not prove that files were copied.
- Timestamps can be missing, ambiguous, or affected by system time settings.
- USB device recognition does not prove malicious intent.

## 11. Recommended Response Actions

When actual evidence supports an unauthorized-device concern:

- Validate the device with the workstation owner and system administrator.
- Compare the device identifiers with approved asset records.
- Examine relevant filesystem, event-log, and endpoint artifacts.
- Review organizational removable-media policies.
- Preserve all related evidence and document the investigation.
- Follow the organization's incident-response process.

## 12. Conclusion

This case demonstrates how Windows registry artifacts and device installation records can be correlated to investigate removable USB activity.

A defensible conclusion should distinguish between evidence of device recognition and evidence of actual data access or transfer.

**Case status:** Illustrative investigation template — actual evidence collection and validation required.

