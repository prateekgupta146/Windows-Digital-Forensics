
# Digital Evidence Handling and Preservation

## 1. Introduction

Digital evidence handling is a fundamental part of Windows digital forensics.

Evidence must be identified, collected, preserved, documented, and examined using procedures that maintain its integrity.

Improper evidence handling can modify timestamps, alter metadata, overwrite data, or compromise the reliability of forensic findings.

This document defines the evidence handling procedures used throughout this project.

## 2. Evidence Identification

Potential Windows forensic evidence includes:

| Evidence ID | Evidence Type | Description |
|---|---|---|
| EV-001 | Windows Event Logs | Security, System, and Application logs |
| EV-002 | Registry Hives | SYSTEM, SOFTWARE, SAM, SECURITY, NTUSER.DAT |
| EV-003 | File System | NTFS metadata and file records |
| EV-004 | Browser Artifacts | History and download databases |
| EV-005 | USB Artifacts | Removable-device connection records |
| EV-006 | Execution Artifacts | Prefetch and Amcache |
| EV-007 | Disk Image | Forensic image of an authorized storage device |
| EV-008 | Memory Evidence | Authorized memory acquisition, where available |

These identifiers are inventory examples and do not indicate that the evidence has already been collected.

## 3. Evidence Acquisition Principles

Evidence acquisition should follow these principles:

- Confirm authorization before collection.
- Record the source system and evidence description.
- Document acquisition date and time.
- Record the acquisition method.
- Preserve the original evidence.
- Use appropriate forensic acquisition tools.
- Record any acquisition errors or limitations.
- Calculate cryptographic hashes.

## 4. SHA-256 Integrity Verification

SHA-256 is a cryptographic hashing algorithm used to generate a fixed-length digest for a file.

The resulting hash can be used to verify whether the contents of a file have changed between two verification points.

Example PowerShell command:

```powershell
Get-FileHash -Path "C:\Evidence\sample.evtx" -Algorithm SHA256
```

To verify a copied evidence file:

```powershell
Get-FileHash -Path "C:\Evidence\sample.evtx" -Algorithm SHA256

Get-FileHash -Path "D:\WorkingCopy\sample.evtx" -Algorithm SHA256
```

Compare the resulting SHA-256 values.

Matching hashes indicate that the files have identical contents at the time of verification.

A matching hash alone does not prove that the original acquisition was complete or that the evidence was authentic before hashing.

## 5. Evidence Inventory

Each collected item should be documented using an evidence inventory.

Recommended fields:

| Field | Description |
|---|---|
| Evidence ID | Unique evidence identifier |
| Evidence Name | Name of the evidence item |
| Source | Original system or storage location |
| Evidence Type | Log, image, Registry, database, etc. |
| Acquisition Date | Date of collection |
| Acquisition Time | Time of collection |
| SHA-256 | Calculated hash value |
| Collected By | Authorized investigator |
| Storage Location | Evidence storage location |
| Remarks | Additional information |

## 6. Chain of Custody

Chain of custody documents the history of evidence handling.

It records who collected, accessed, transferred, stored, or examined an evidence item.

Recommended chain-of-custody fields:

- Evidence ID.
- Evidence description.
- Date and time.
- Person transferring evidence.
- Person receiving evidence.
- Purpose of transfer.
- Storage location.
- Integrity verification status.
- Signatures or approved electronic authorization.

Every evidence transfer should be documented.

## 7. Evidence Storage

Evidence should be stored in a controlled location.

Recommended practices:

- Restrict access to authorized personnel.
- Maintain protected original evidence.
- Use separate working copies.
- Preserve hash records.
- Maintain appropriate backups.
- Record evidence access.
- Avoid unnecessary modification of evidence files.

## 8. Evidence Handling Checklist

- [ ] Investigation authorization confirmed.
- [ ] Evidence identified.
- [ ] Evidence ID assigned.
- [ ] Acquisition details documented.
- [ ] Original evidence preserved.
- [ ] SHA-256 hash generated.
- [ ] Working copy created where appropriate.
- [ ] Working-copy integrity verified.
- [ ] Chain-of-custody record updated.
- [ ] Evidence stored securely.

## 9. Conclusion

Proper evidence handling supports reliable forensic examination and ensures that the origin, integrity, and handling history of digital evidence can be documented and reviewed.
