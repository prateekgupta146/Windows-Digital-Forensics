
# Windows Registry Collection

## 1. Overview

The Windows Registry is a hierarchical database that stores operating system, hardware, software, and user configuration information.

Registry artifacts can support digital forensic investigations by providing information about system configuration, connected devices, user activity, and application execution.

This guide describes authorized collection and preservation of selected Windows Registry data.

## 2. Objectives

- Identify important Registry hives and keys.
- Collect relevant Registry data using supported Windows utilities.
- Preserve exported hive files and key exports.
- Calculate SHA-256 hashes for collected files.
- Document the source, collection method, and limitations.

## 3. Tools and Technologies

| Tool | Purpose |
|---|---|
| Registry Editor | Inspect Registry keys and values |
| reg.exe | Save Registry hives and export keys |
| PowerShell | Create collection directories and calculate hashes |
| Registry Explorer | Examine Registry artifacts |
| SHA-256 | Verify collected file integrity |

## 4. Important Registry Hives

| Hive | Description |
|---|---|
| SYSTEM | System configuration, services, devices, and control sets |
| SOFTWARE | Installed software and system-wide application settings |
| SAM | Local account database information |
| SECURITY | Local security policy and related information |
| NTUSER.DAT | Per-user Registry data |
| DEFAULT | Default user profile configuration |

Access to certain hives may require administrative privileges. User hives may require the relevant profile to be available or an authorized offline collection procedure.

## 5. Important Registry Locations

### 5.1 USB device artifacts

```text
HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Enum\USBSTOR
```

This location may contain information about USB storage devices recognized by Windows.

### 5.2 Mounted devices

```text
HKEY_LOCAL_MACHINE\SYSTEM\MountedDevices
```

This key can contain mappings associated with mounted volumes and device identifiers.

### 5.3 UserAssist

```text
HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\UserAssist
```

UserAssist data can contain information related to certain types of user-interactive program activity. Interpretation may require specialized parsing.

### 5.4 Run keys

```text
HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Run
```

```text
HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run
```

These locations can contain application entries configured to run at user logon or system startup, depending on the key and Windows configuration.

A Registry entry does not, by itself, prove that a program executed successfully or that it was malicious.

## 6. Registry Inspection Using Registry Editor

1. Open the Windows Start menu.
2. Search for **Registry Editor**.
3. Open Registry Editor.
4. Navigate to the relevant Registry path.
5. Review the available keys and values.
6. Record the key path and relevant value names.
7. Use screenshots to document the examination where appropriate.
8. Avoid editing or deleting Registry values during evidence inspection.

For example, navigate to:

`HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Enum\USBSTOR`

Record the available device-related subkeys and values without changing them.

## 7. Exporting Registry Keys

For selected keys, use the Registry Editor export function:

1. Navigate to the required Registry key.
2. Right-click the key.
3. Select **Export**.
4. Choose a destination in the evidence collection directory.
5. Save the export as a `.reg` file.
6. Record the source Registry path and exported filename.

A `.reg` export captures selected Registry key data. It is not equivalent to a complete binary hive acquisition.

## 8. Saving Registry Hives

For an authorized forensic collection, the Windows `reg save` utility can save selected hives.

Create a destination directory:

```powershell
New-Item -ItemType Directory -Path "D:\ForensicEvidence\Registry" -Force
```

Save the SYSTEM hive:

```powershell
reg save HKLM\SYSTEM "D:\ForensicEvidence\Registry\SYSTEM.hiv" /y
```

Save the SOFTWARE hive:

```powershell
reg save HKLM\SOFTWARE "D:\ForensicEvidence\Registry\SOFTWARE.hiv" /y
```

Saving SAM and SECURITY generally requires an elevated session and appropriate authorization:

```powershell
reg save HKLM\SAM "D:\ForensicEvidence\Registry\SAM.hiv" /y
```

```powershell
reg save HKLM\SECURITY "D:\ForensicEvidence\Registry\SECURITY.hiv" /y
```

**Important considerations:**

- Run hive collection only on systems you are authorized to examine.
- Administrative permissions may be required.
- The `/y` option permits overwriting an existing destination file. Use a new, empty destination directory and verify filenames before running these commands.
- Do not overwrite an existing evidence file.
- Record any collection error rather than treating an unsuccessful command as a successful acquisition.
- A live Registry hive may change during collection. Document the collection conditions and use an appropriate offline acquisition method when a consistent forensic snapshot is required.

## 9. Inspecting Registry Information with reg query

The following commands are read-only queries.

Query USB storage artifacts:

```powershell
reg query "HKLM\SYSTEM\CurrentControlSet\Enum\USBSTOR"
```

Query mounted device information:

```powershell
reg query "HKLM\SYSTEM\MountedDevices"
```

Query machine-wide Run entries:

```powershell
reg query "HKLM\Software\Microsoft\Windows\CurrentVersion\Run"
```

Query current-user Run entries:

```powershell
reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Run"
```

Record the command, collection time, and relevant output if it is retained as evidence.

## 10. Hash Verification

Calculate SHA-256 hashes for the collected Registry files:

```powershell
Get-ChildItem "D:\ForensicEvidence\Registry" -File |
Get-FileHash -Algorithm SHA256
```

Record each filename and resulting hash in:

`evidence/hash_records/HASH_VERIFICATION_RECORD.md`

## 11. Registry Collection Record

| Field | Recorded Value |
|---|---|
| Evidence ID | Not recorded |
| Source computer | Not recorded |
| Registry hive/key | Not recorded |
| Collection method | Not recorded |
| Output filename | Not recorded |
| Collection date/time | Not recorded |
| Time zone | Not recorded |
| Operator | Not recorded |
| SHA-256 | Pending |
| Notes | No collection result documented yet |

## 12. Limitations

- Registry contents vary between Windows versions and configurations.
- Some hives require administrative permissions.
- Live Registry data may change while the system is operating.
- Some artifacts require specialized parsing tools.
- Registry timestamps and values must be interpreted carefully.
- A Registry artifact alone may not prove a specific user's actions or intent.
- A `.reg` export is not a substitute for a complete hive acquisition.

## 13. Conclusion

Registry collection provides valuable configuration and activity-related evidence for Windows forensic investigations.

A reliable process identifies the correct hive or key, uses an appropriate collection method, preserves the output, calculates hashes, and records all relevant acquisition details.

This guide documents the collection workflow and does not claim that Registry hives or keys have already been collected.
