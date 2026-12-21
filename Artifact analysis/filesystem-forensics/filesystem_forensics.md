
# Windows Filesystem Forensics

## 1. Overview

Filesystem forensics is the examination of files, directories, metadata, and filesystem structures to identify information relevant to a digital investigation.

Windows systems commonly use NTFS, which supports metadata structures and features that can help investigators understand file creation, modification, access, and storage behavior.

Filesystem examination can support investigations involving suspicious files, unauthorized data access, deleted files, and unusual file activity.

## 2. Objectives

- Examine files and directories relevant to an investigation.
- Review file metadata and timestamps.
- Understand important NTFS structures.
- Identify suspicious or unexpected files.
- Calculate file hashes.
- Correlate filesystem observations with event logs and execution artifacts.

## 3. Tools and Technologies

| Tool | Purpose |
|---|---|
| Autopsy | Filesystem and disk image examination |
| FTK Imager | Evidence browsing and acquisition |
| PowerShell | File metadata and hash collection |
| Eric Zimmerman's tools | Examination of selected Windows artifacts |
| SHA-256 | File integrity verification |

## 4. NTFS Overview

NTFS (New Technology File System) is a filesystem used by Windows.

Important NTFS structures include:

| Structure | General purpose |
|---|---|
| Master File Table (MFT) | Stores metadata records for files and directories |
| $LogFile | Records filesystem transaction information |
| $UsnJrnl | Records selected filesystem change events |
| $Recycle.Bin | Stores information related to items moved to the Recycle Bin |
| Alternate Data Streams | Allows additional named data streams associated with files |
| Volume metadata | Stores filesystem and volume-related information |

Artifact availability depends on the state of the volume, retention, filesystem configuration, and acquisition method.

## 5. File Metadata Examination

File metadata can include:

- Filename
- File extension
- File size
- File path
- Creation timestamp
- Last modification timestamp
- Last access timestamp, where maintained
- File attributes
- Cryptographic hash

Example PowerShell command:

```powershell
Get-Item "C:\Users\Public\sample.txt" |
Select-Object FullName, Length, CreationTime, LastWriteTime, LastAccessTime, Attributes
```

For a directory listing:

```powershell
Get-ChildItem "C:\Users\Public" -Force |
Select-Object Name, FullName, Length, CreationTime, LastWriteTime, Attributes
```

These commands examine the live filesystem. For forensic conclusions, prefer examination of preserved evidence or documented working copies.

## 6. File Hash Analysis

Calculate the SHA-256 hash of a file:

```powershell
Get-FileHash -Path "C:\Users\Public\sample.txt" -Algorithm SHA256
```

Calculate hashes for files in a directory:

```powershell
Get-ChildItem "C:\Users\Public" -File -Recurse |
Get-FileHash -Algorithm SHA256
```

Hash values can support:

- File integrity verification
- Comparison between evidence copies
- Identification of identical file contents
- Correlation with known reference hashes

A matching hash indicates identical file contents, not necessarily identical origin or authenticity.

## 7. MFT Examination

The Master File Table is a central NTFS structure containing records associated with files and directories.

An MFT examination may help identify:

- File and directory names
- File record metadata
- File reference information
- Available timestamp information
- Deleted-record indicators
- Alternate data stream information, depending on the parser

A suitable forensic parser should be used to examine an acquired disk image or authorized forensic copy.

Do not manually alter MFT structures or attempt repairs on the evidence source.

## 8. USN Journal Examination

The NTFS USN Change Journal can record information about filesystem changes.

Depending on the records available, it may provide information about:

- File creation
- File deletion
- File modification
- File renaming
- Directory changes
- Other recorded filesystem operations

The journal is subject to retention and may not contain a complete history of all activity.

Use a suitable forensic parser to examine acquired journal data and correlate records with MFT information and other evidence.

## 9. Recycle Bin Examination

The Windows Recycle Bin may contain deleted-item metadata and file contents, depending on the deletion method and subsequent system activity.

A typical user-profile location is:

```text
C:\$Recycle.Bin
```

Examination may identify:

- Original filename information
- Deleted-item metadata
- Associated file content, if retained
- Relevant timestamps, where available

A missing Recycle Bin entry does not prove that a file was never deleted.

## 10. Alternate Data Streams

NTFS supports Alternate Data Streams (ADS), which can associate additional named streams with a file.

List streams associated with a file:

```powershell
Get-Item -Path "C:\Users\Public\sample.txt" -Stream *
```

Examine stream metadata using appropriate read-only methods and forensic tools.

The existence of an alternate stream is not inherently malicious. Interpret it in the context of the file, operating system behavior, and investigation.

## 11. Filesystem Examination with Autopsy

General workflow:

1. Open Autopsy.
2. Create a new case with an appropriate case identifier.
3. Add the authorized forensic disk image as a data source.
4. Confirm the selected image and source details.
5. Allow the configured ingest modules to process the source.
6. Examine the file and directory structure.
7. Review relevant file metadata.
8. Search for files associated with the investigation.
9. Review deleted-file information where supported.
10. Record relevant findings and export appropriate reports.
11. Preserve analysis notes and the tool configuration.

Perform analysis against a preserved image or working copy, not by modifying the original evidence source.

## 12. Example Investigation Scenario

**Scenario:** An investigator is reviewing a Windows endpoint after a report of suspicious file activity.

Potential examination steps:

1. Identify the relevant user directories.
2. Review file creation and modification metadata.
3. Search for files with unexpected names or locations.
4. Examine available NTFS metadata and journal records.
5. Calculate hashes for relevant files.
6. Correlate file activity with process creation and event logs.
7. Document observations and alternative explanations.

This is an illustrative workflow, not a claim that suspicious files were found.

## 13. Findings Documentation Template

| Field | Details |
|---|---|
| Case ID | Not recorded |
| Evidence ID | Not recorded |
| File or artifact | Not recorded |
| Original path | Not recorded |
| File size | Not recorded |
| Creation time | Not recorded |
| Modification time | Not recorded |
| SHA-256 | Pending |
| Tool used | Not recorded |
| Observation | Pending analysis |
| Interpretation | Pending analysis |
| Corroborating evidence | Not recorded |

## 14. Limitations

- Filesystem timestamps can be affected by copying, extraction, and system behavior.
- Last-access timestamps may not be consistently updated.
- Deleted-file recovery depends on available data and storage reuse.
- Journal records may be incomplete or overwritten.
- A filename or extension does not establish file content or purpose.
- Filesystem metadata alone does not prove who performed an action.

## 15. Conclusion

Filesystem forensics provides insight into file metadata, directory structures, storage activity, and available NTFS artifacts.

Combining filesystem examination with Registry, event log, browser, and execution analysis can improve the reliability of investigative conclusions.
