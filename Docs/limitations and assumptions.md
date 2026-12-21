
# Investigation Limitations and Assumptions

## 1. Introduction

Digital forensic investigations may be affected by technical limitations, incomplete evidence, system configuration differences, and data retention policies.

This document defines the limitations and assumptions that must be considered throughout the Windows Digital Forensics project.

## 2. Operating System Differences

Windows forensic artifacts may vary depending on:

- Windows version.
- Operating system build.
- Security configuration.
- Installed applications.
- User account configuration.
- System policies.

Artifact locations and available information may differ between systems.

## 3. Event Log Limitations

Windows Event Logs may be affected by:

- Audit policy configuration.
- Log retention settings.
- Log rotation.
- Event log clearing.
- Missing or incomplete event records.
- Differences in Windows versions.

The absence of a particular event does not establish that the corresponding activity never occurred.

## 4. Registry Limitations

Registry artifacts may be affected by:

- Deleted or modified Registry entries.
- Missing transaction logs.
- User profile availability.
- Operating system differences.
- Incomplete Registry acquisition.

Registry evidence must be interpreted within its context.

## 5. File System Limitations

File-system examination may be affected by:

- Deleted or overwritten data.
- SSD TRIM operations.
- Encryption.
- File-system corruption.
- Incomplete disk acquisition.
- Timestamp manipulation.
- Missing metadata.

A file timestamp alone does not conclusively establish who performed an action or why it occurred.

## 6. Browser Forensics Limitations

Browser evidence may be affected by:

- Private browsing.
- Deleted history.
- Browser synchronization.
- Cache expiration.
- Database cleanup.
- Multiple browser profiles.
- Incomplete database acquisition.

Browser records should be correlated with other available evidence.

## 7. USB Forensics Limitations

USB-related artifacts may not always establish:

- The exact files transferred.
- The person who physically connected the device.
- The purpose of device usage.
- Whether a specific transfer completed successfully.

Device connection records must be interpreted alongside other forensic artifacts.

## 8. Execution Artifact Limitations

Prefetch, Amcache, UserAssist, and other execution-related artifacts have different collection and interpretation characteristics.

The presence of an artifact does not independently prove successful application execution or malicious intent.

Multiple evidence sources should be considered before reaching a conclusion.

## 9. Timestamp Considerations

Forensic timelines must account for:

- Timezone differences.
- UTC and local time conversion.
- Daylight saving time.
- System clock inaccuracies.
- Timestamp precision.
- Different timestamp semantics across artifacts.

All reported timestamps should identify their timezone or conversion basis where known.

## 10. Memory Forensics Limitations

Memory analysis may be limited by:

- Missing memory acquisition.
- Incomplete memory captures.
- Acquisition-related changes.
- Operating system compatibility.
- Unsupported memory structures.

Memory-related conclusions should reflect the quality and completeness of the available capture.

## 11. Project Assumptions

The project uses the following assumptions:

1. All investigated systems and evidence are authorized for examination.
2. Evidence is handled using documented procedures.
3. Original evidence is preserved wherever possible.
4. Analysis is conducted using appropriate working copies.
5. SHA-256 is used for integrity verification.
6. Tool versions and configurations are documented.
7. Findings are supported by identifiable evidence.
8. Simulated data is clearly distinguished from genuine evidence.
9. No unsupported investigative conclusions are presented.

## 12. Reporting Limitations

Investigation reports must clearly distinguish between:

- Directly observed evidence.
- Analytical interpretation.
- Correlated observations.
- Hypotheses requiring further examination.
- Confirmed findings.
- Unresolved questions.

## 13. Conclusion

Recognizing forensic limitations is essential for producing accurate, transparent, and defensible investigative reports.

This document provides the limitations framework for all investigation modules in the repository.
