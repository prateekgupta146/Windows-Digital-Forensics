
# Digital Evidence Hash Verification Record

## 1. Introduction

Cryptographic hashing is used in digital forensics to generate a fixed-length digest representing the contents of a digital evidence file.

This project uses the SHA-256 hashing algorithm to support evidence integrity verification.

A hash comparison can help determine whether two files contain identical data at the time of verification.

## 2. Hashing Algorithm

**Algorithm:** SHA-256

SHA-256 generates a 256-bit digest, typically represented as a 64-character hexadecimal value.

The algorithm is used to:

- Generate evidence hash values.
- Verify copied evidence files.
- Identify changes between verification points.
- Maintain integrity documentation.

## 3. PowerShell Hash Generation

The following command calculates the SHA-256 hash of an evidence file:

```powershell
Get-FileHash -Path "C:\Evidence\sample.evtx" -Algorithm SHA256
```

Example output structure:

```text
Algorithm : SHA256
Hash      : [64-character hexadecimal digest]
Path      : C:\Evidence\sample.evtx
```

The hash value must be copied directly from the actual command output.

## 4. Working Copy Verification

After creating an authorized working copy, calculate its hash:

```powershell
Get-FileHash -Path "D:\WorkingCopy\sample.evtx" -Algorithm SHA256
```

Compare the original and working-copy hash values.

Example comparison:

```powershell
$original = (Get-FileHash "C:\Evidence\sample.evtx" -Algorithm SHA256).Hash

$copy = (Get-FileHash "D:\WorkingCopy\sample.evtx" -Algorithm SHA256).Hash

if ($original -eq $copy) {
    Write-Output "HASH MATCH: File contents are identical."
}
else {
    Write-Output "HASH MISMATCH: File contents differ."
}
```

## 5. Hash Verification Record

Each verification activity should be documented.

| Field | Description |
|---|---|
| Verification ID | Unique verification identifier |
| Evidence ID | Related evidence identifier |
| File Name | Evidence filename |
| Original File Path | Original file location |
| Working Copy Path | Working-copy location |
| Hash Algorithm | SHA-256 |
| Original Hash | Actual calculated hash |
| Working Copy Hash | Actual calculated hash |
| Verification Result | Match / Mismatch / Pending |
| Verification Date | Date of verification |
| Verified By | Authorized investigator |

## 6. Verification Record Template

| Field | Record |
|---|---|
| Verification ID | HV-001 |
| Evidence ID | EV-XXX |
| File Name | [Filename] |
| Original File Path | [Original path] |
| Working Copy Path | [Copy path] |
| Algorithm | SHA-256 |
| Original Hash | [Actual hash] |
| Working Copy Hash | [Actual hash] |
| Result | [Actual result] |
| Verification Date | [Date and timezone] |
| Verified By | [Investigator] |

## 7. Interpretation

### Matching Hash Values

Matching SHA-256 values indicate that the two files have identical contents at the time of comparison.

### Different Hash Values

Different SHA-256 values indicate that the file contents differ.

Further examination may be necessary to determine the reason.

## 8. Important Considerations

- Hash the evidence as early as practicable during acquisition.
- Preserve original evidence.
- Document the exact file being hashed.
- Record the algorithm used.
- Verify working copies.
- Preserve hash records.
- Never invent or manually substitute hash values.
- Document any verification failure.

A matching hash does not independently establish the authenticity or completeness of the original acquisition.

## 9. Conclusion

SHA-256 verification provides an important integrity-checking mechanism in Windows digital forensic investigations.

Maintaining accurate hash records improves evidence traceability and supports reliable forensic examination.
