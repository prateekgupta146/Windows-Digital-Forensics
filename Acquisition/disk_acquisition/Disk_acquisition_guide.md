
# Disk Acquisition Guide

## 1. Overview

Disk acquisition is the process of creating a forensic image of a storage device or logical volume for examination. A forensic image allows investigators to analyze a preserved copy rather than repeatedly accessing the original evidence source.

This guide documents a controlled disk acquisition workflow for authorized Windows digital forensic investigations.

## 2. Objectives

- Preserve the original storage device and its contents.
- Create a forensic image using an appropriate acquisition tool.
- Record source-device information and acquisition details.
- Calculate and record cryptographic hashes.
- Verify the integrity of the acquired image.
- Maintain a traceable evidence-handling record.

## 3. Tools and Technologies

| Tool | Purpose |
|---|---|
| FTK Imager | Forensic disk imaging and evidence acquisition |
| Windows 11 | Investigation environment |
| PowerShell | System and hash verification |
| SHA-256 | Evidence integrity verification |
| External storage | Destination for forensic images |

## 4. Authorization and Preparation

Before acquisition:

1. Confirm that you have permission to examine the device.
2. Identify the source device and record its make, model, capacity, and serial number where available.
3. Record the system date, time, and time zone.
4. Prepare a separate destination drive with sufficient free space.
5. Ensure the destination is not the source device.
6. Use a hardware write blocker for physical media when available and appropriate.
7. Record the acquisition operator and the reason for collection.

Do not acquire data from devices or accounts without authorization.

## 5. Acquisition Workflow Using FTK Imager

The following is the documented workflow for a controlled acquisition:

1. Open FTK Imager with the permissions required for the authorized acquisition.
2. Select **File → Create Disk Image**.
3. Select the appropriate source type, such as a physical drive or logical drive.
4. Identify the intended source carefully by its device details and capacity.
5. Confirm the source selection before proceeding.
6. Select **Add** to configure the destination image.
7. Choose an appropriate image format, such as:
   - E01: EnCase evidence image format.
   - Raw/DD: Raw bit-stream image.
8. Enter the case identifier, evidence number, examiner information, and relevant notes.
9. Select a destination location on a separate storage device.
10. Enable image verification and hash calculation options where available.
11. Review the source and destination selections before starting.
12. Start acquisition and allow the process to complete.
13. Save the acquisition log and verification results.
14. Record the output filename, image format, file size, and calculated hashes in the evidence inventory.

**Caution:** Do not format, initialize, repair, or otherwise modify the source device during acquisition. If the source cannot be safely acquired, document the limitation instead of attempting potentially destructive workarounds.

## 6. Acquisition Record

Complete this record for each actual acquisition.

| Field | Recorded Value |
|---|---|
| Case ID | Not recorded |
| Evidence ID | Not recorded |
| Source device | Not recorded |
| Device capacity | Not recorded |
| Device serial number | Not recorded |
| Acquisition tool | Not recorded |
| Image format | Not recorded |
| Destination path | Not recorded |
| Acquisition date/time | Not recorded |
| Time zone | Not recorded |
| Operator | Not recorded |
| Verification result | Pending |
| Notes | No acquisition result documented yet |

Replace the placeholder values only with information from an actual acquisition.

## 7. Image Integrity Verification

After acquisition, calculate the SHA-256 hash of the image file.

Example PowerShell command:

```powershell
Get-FileHash -Path "D:\ForensicEvidence\disk-image.E01" -Algorithm SHA256
```

For a raw image:

```powershell
Get-FileHash -Path "D:\ForensicEvidence\disk-image.dd" -Algorithm SHA256
```

Record the resulting hash in:

`evidence/hash_records/HASH_VERIFICATION_RECORD.md`

Where the acquisition tool provides a source-versus-image verification result, preserve that result as well. A hash calculated only after acquisition does not independently prove that the acquisition captured the complete or authentic source.

## 8. Evidence Storage

- Store the acquired image in a dedicated evidence directory.
- Restrict access to authorized personnel.
- Maintain a separate working copy for analysis.
- Do not modify the original acquired image.
- Record any transfer, duplication, or access in the chain-of-custody log.
- Maintain backups according to the investigation's evidence-retention policy.

## 9. Limitations

- Physical disk acquisition may require compatible hardware and administrative permissions.
- Encrypted volumes may require additional authorized procedures.
- A live system can change while it is running.
- SSD features and device-specific behavior can affect acquisition.
- A logical acquisition is not equivalent to a complete physical disk image.
- Acquisition success and image verification must be evaluated using the actual tool logs and records.

## 10. Conclusion

A defensible disk acquisition process requires authorization, careful source identification, appropriate acquisition methods, integrity verification, and complete documentation.

This guide describes the intended workflow. It does not claim that a physical disk image has been acquired or verified.
