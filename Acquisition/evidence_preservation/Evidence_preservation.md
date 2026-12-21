
# Digital Evidence Preservation

## 1. Overview

Digital evidence preservation is the process of protecting collected data from unauthorized modification, accidental deletion, corruption, or loss.

Preservation is a fundamental part of digital forensics because investigation findings depend on the reliability and traceability of the evidence examined.

This document defines evidence preservation practices for the Windows Digital Forensics project.

## 2. Objectives

- Protect original evidence from modification.
- Maintain evidence integrity through cryptographic hashing.
- Separate original evidence from working copies.
- Maintain controlled access to collected files.
- Document evidence transfers and handling activities.
- Preserve relevant timestamps and collection metadata.
- Support repeatable and defensible forensic analysis.

## 3. Evidence Preservation Principles

### 3.1 Integrity

Collected evidence should remain unchanged after acquisition. SHA-256 hashes can be used to detect changes in file contents between verification points.

### 3.2 Original Evidence Protection

Preserve the original acquired evidence separately from files used for examination.

### 3.3 Controlled Access

Only authorized personnel should be permitted to access or handle evidence.

### 3.4 Documentation

Record collection details, evidence identifiers, storage locations, hash values, transfers, and examination activities.

### 3.5 Traceability

Maintain a chain-of-custody record for evidence from collection through storage, examination, transfer, and closure.

## 4. Recommended Evidence Directory

A structured evidence directory helps maintain consistency.

```text
ForensicEvidence/
│
├── Original/
│   ├── DiskImages/
│   ├── EventLogs/
│   └── Registry/
│
├── WorkingCopies/
│   ├── DiskImages/
│   ├── EventLogs/
│   └── Registry/
│
├── HashRecords/
│
├── AcquisitionLogs/
│
└── InvestigationExports/
```

The `Original` directory should contain preserved acquisition outputs. The `WorkingCopies` directory should contain separate copies used for examination.

Do not assume that a file is protected merely because it is stored in a directory named `Original`. Apply appropriate access controls and verify its integrity.

## 5. SHA-256 Integrity Verification

SHA-256 is a cryptographic hash algorithm that produces a fixed-length digest for a given file.

Calculate the hash of an acquired file:

```powershell
Get-FileHash -Path "D:\ForensicEvidence\Original\EventLogs\Security.evtx" -Algorithm SHA256
```

Calculate the hash of its working copy:

```powershell
Get-FileHash -Path "D:\ForensicEvidence\WorkingCopies\EventLogs\Security.evtx" -Algorithm SHA256
```

Compare the values:

```powershell
$original = (Get-FileHash "D:\ForensicEvidence\Original\EventLogs\Security.evtx" -Algorithm SHA256).Hash

$copy = (Get-FileHash "D:\ForensicEvidence\WorkingCopies\EventLogs\Security.evtx" -Algorithm SHA256).Hash

if ($original -eq $copy) {
    Write-Output "HASH MATCH: File contents are identical."
}
else {
    Write-Output "HASH MISMATCH: File contents differ."
}
```

A matching hash indicates that the two files have identical contents at the time of comparison. It does not independently establish the authenticity, completeness, or correctness of the original acquisition.

## 6. Evidence Preservation Workflow

### Step 1: Identify

Assign a unique evidence identifier to every collected item.

Example:

- EV-001: System information
- EV-002: Security event log
- EV-003: System event log
- EV-004: Registry hive
- EV-005: Forensic disk image

### Step 2: Acquire

Collect evidence using an appropriate and documented acquisition method.

Record the source, collection method, date, time, operator, and relevant system details.

### Step 3: Calculate Hashes

Calculate SHA-256 hashes for acquired files and record the results.

### Step 4: Create Working Copies

Create separate working copies for forensic examination.

Calculate and compare hashes to verify that the copies match the preserved source files.

### Step 5: Store Securely

Store original evidence in a designated location with restricted access.

Use suitable storage controls and backups according to the investigation's retention requirements.

### Step 6: Maintain Chain of Custody

Record each evidence transfer, access, duplication, and examination activity.

Update:

`evidence/chain_of_custody/CHAIN_OF_CUSTODY.md`

### Step 7: Verify During Investigation

Recalculate hashes at appropriate checkpoints, particularly after transfers or when integrity concerns arise.

Document any mismatch or unexpected change and investigate it before relying on the affected evidence.

## 7. Evidence Handling Rules

- Never intentionally modify original acquired evidence.
- Do not use original evidence as a routine analysis workspace.
- Do not delete or overwrite collected evidence.
- Use separate working copies for analysis.
- Record the date, time, and time zone of important activities.
- Document the tools and methods used.
- Restrict evidence access to authorized personnel.
- Record all transfers and relevant access events.
- Preserve original acquisition logs and verification reports.
- Document any errors, missing data, or unexpected changes.

## 8. Evidence Preservation Record

| Field | Recorded Value |
|---|---|
| Evidence ID | Not recorded |
| Evidence description | Not recorded |
| Original storage location | Not recorded |
| Working copy location | Not recorded |
| Original SHA-256 | Pending |
| Working copy SHA-256 | Pending |
| Verification status | Pending |
| Preservation date/time | Not recorded |
| Responsible person | Not recorded |
| Access restrictions | Not recorded |
| Remarks | No preservation result documented yet |

## 9. Evidence Integrity Status

Use the following status definitions when documenting evidence:

| Status | Meaning |
|---|---|
| Pending | Integrity verification has not been performed |
| Verified | Hash comparison completed successfully |
| Mismatch | Compared hashes do not match |
| Under Review | Integrity concern requires investigation |
| Preserved | Evidence has been stored under the documented preservation procedure |

Do not assign `Verified` or `Preserved` until the corresponding activities have actually been completed and documented.

## 10. Common Evidence Preservation Risks

| Risk | Potential impact | Recommended control |
|---|---|---|
| Accidental file modification | Evidence integrity may be affected | Use protected originals and working copies |
| Unauthorized access | Evidence may be altered or exposed | Apply access restrictions |
| Missing hash records | Integrity checks cannot be readily reproduced | Maintain hash documentation |
| Incorrect timestamps | Timeline interpretation may be affected | Record time zone and clock context |
| Unrecorded transfer | Chain of custody becomes incomplete | Document each transfer |
| Insufficient storage | Evidence may be lost or incomplete | Check capacity before acquisition |
| Inconsistent copies | Analysis may use changed data | Compare hashes before examination |

## 11. Limitations

- Hash matching detects content differences but does not prove evidence authenticity.
- Access restrictions reduce risk but do not eliminate every possibility of alteration.
- Live systems may change during acquisition.
- Storage failures and human errors remain possible.
- Preservation quality depends on accurate documentation and consistent handling.
- Legal and organizational evidence-retention requirements may differ.

## 12. Conclusion

Evidence preservation protects the reliability of digital forensic investigations.

By maintaining original evidence, using separate working copies, calculating SHA-256 hashes, restricting access, and documenting chain of custody, investigators can improve the integrity and traceability of their examination process.

This document defines the project's preservation procedure. Actual preservation and verification results must be recorded separately.
