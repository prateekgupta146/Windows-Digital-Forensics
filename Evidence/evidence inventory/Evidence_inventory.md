
# Digital Forensic Evidence Inventory

## 1. Introduction

An evidence inventory is a structured record of digital evidence identified or collected during a forensic investigation.

It helps investigators maintain evidence identification, traceability, organization, and documentation throughout the investigation lifecycle.

This document defines the evidence inventory structure used in the Windows Digital Forensics project.

## 2. Evidence Identification

Each evidence item is assigned a unique Evidence ID.

The following evidence categories are considered during Windows forensic investigations:

| Evidence ID | Evidence Category | Evidence Description | Source |
|---|---|---|---|
| EV-001 | System Information | Windows operating system and hardware information | Windows 11 |
| EV-002 | Security Logs | Windows authentication and security events | Security.evtx |
| EV-003 | System Logs | Operating system and service-related events | System.evtx |
| EV-004 | Application Logs | Application-related event records | Application.evtx |
| EV-005 | Registry | Windows Registry hive information | SYSTEM / SOFTWARE |
| EV-006 | User Registry | User-specific Registry artifacts | NTUSER.DAT |
| EV-007 | File System | NTFS metadata and file records | NTFS volume |
| EV-008 | Browser Artifacts | Browsing history and download records | Browser database |
| EV-009 | USB Artifacts | Removable-device-related information | Registry / device logs |
| EV-010 | Execution Artifacts | Prefetch and application-related records | Windows artifacts |

**Note:** These entries define the planned evidence inventory. They are not confirmation that all evidence has been collected.

## 3. Evidence Inventory Record

Every evidence item should be documented using the following fields:

| Field | Description |
|---|---|
| Evidence ID | Unique identification number |
| Evidence Name | Name of the evidence item |
| Evidence Type | Log, Registry, database, image, etc. |
| Source System | System from which evidence originates |
| Original Location | Original evidence location |
| Acquisition Date | Date of collection |
| Acquisition Time | Time of collection |
| Collected By | Authorized investigator |
| SHA-256 Hash | Cryptographic hash value |
| Storage Location | Evidence storage directory |
| Status | Planned, Collected, Verified, or Under Examination |
| Remarks | Additional investigation notes |

## 4. Evidence Status Definitions

### Planned
The evidence source has been identified but collection has not yet been completed.

### Collected
The evidence has been acquired and its acquisition has been documented.

### Verified
The collected evidence has undergone the documented integrity verification process.

### Under Examination
The evidence is currently being analyzed.

### Completed
The examination and associated documentation have been completed.

## 5. Evidence Collection Guidelines

The following guidelines should be followed:

1. Confirm authorization before accessing the source system.
2. Identify relevant evidence sources.
3. Assign a unique Evidence ID.
4. Document the original source and location.
5. Record acquisition date and time.
6. Preserve original evidence.
7. Calculate SHA-256 hashes where appropriate.
8. Document evidence storage locations.
9. Maintain chain-of-custody records.
10. Update the evidence status after each relevant activity.

## 6. Evidence Inventory Template

Use the following template when documenting actual evidence:

| Field | Record |
|---|---|
| Evidence ID | EV-XXX |
| Evidence Name | [Evidence name] |
| Evidence Type | [Evidence category] |
| Source System | [Source system] |
| Original Location | [Original location] |
| Acquisition Date | [YYYY-MM-DD] |
| Acquisition Time | [HH:MM:SS and timezone] |
| Collected By | [Investigator] |
| SHA-256 Hash | [Calculated hash] |
| Storage Location | [Evidence storage location] |
| Status | [Current status] |
| Remarks | [Additional observations] |

## 7. Evidence Management Considerations

Evidence management should maintain:

- Unique evidence identification.
- Accurate acquisition records.
- Evidence integrity information.
- Secure storage.
- Controlled access.
- Complete handling documentation.
- Traceability between evidence and investigation findings.

## 8. Conclusion

A structured evidence inventory provides an organized foundation for Windows digital forensic investigations.

It helps investigators track evidence throughout acquisition, preservation, examination, and reporting while maintaining consistent documentation.
