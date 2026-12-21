

# Case 04 — Browser Activity Investigation

## 1. Case Overview

**Case ID:** DFIR-CASE-004  
**Case Name:** Browser Activity Investigation  
**Investigation Category:** Browser and User Activity Forensics  
**Platform:** Windows 11  
**Primary Tools:** DB Browser for SQLite, PowerShell, Autopsy, SQLite  
**Related Artifacts:** Browser History, Downloads, URL records, visit records, browser profile metadata

This investigation examines browser-related artifacts to understand potentially relevant browsing and download activity on a Windows workstation.

The investigation focuses on identifying available browser history records, examining download metadata, correlating activity timestamps, and documenting findings.

The presence of a URL or download record does not automatically establish that a user intentionally accessed a website or opened a downloaded file.

## 2. Investigation Objectives

- Identify the relevant browser profile.
- Locate and preserve browser history databases.
- Examine recorded URLs and visit information.
- Review available download records.
- Identify potentially suspicious browsing patterns.
- Correlate browser activity with other system artifacts.
- Document findings and limitations.

## 3. Evidence Sources

| Evidence source | Investigative relevance |
|---|---|
| Chrome History database | URL and visit records |
| Edge History database | URL and visit records |
| Downloads table | Download-related metadata |
| URLs table | Recorded web addresses |
| Visits table | Browser visit information |
| Browser profile metadata | Profile identification |
| File-system metadata | Related downloaded-file information |
| SHA-256 | Integrity verification |

## 4. Browser Artifact Locations

### 4.1 Google Chrome

Default Windows user profile location:

```text
%LOCALAPPDATA%\Google\Chrome\User Data\Default\
```

Relevant database:

```text
History
```

### 4.2 Microsoft Edge

Default Windows user profile location:

```text
%LOCALAPPDATA%\Microsoft\Edge\User Data\Default\
```

Relevant database:

```text
History
```

Other browser profiles may use directories such as `Profile 1` or `Profile 2`.

Confirm the correct profile before drawing conclusions.

## 5. Evidence Acquisition

Browser databases should be collected from an authorized system using a method that preserves the original evidence.

Create a separate collection directory:

```powershell
$EvidencePath = "$env:USERPROFILE\Desktop\DFIR-CASE-004"

New-Item -ItemType Directory -Path $EvidencePath -Force
```

Example for a Chrome profile:

```powershell
$ChromeHistory = "$env:LOCALAPPDATA\Google\Chrome\User Data\Default\History"

Test-Path $ChromeHistory
```

If the file is available, copy it using an approved acquisition method:

```powershell
Copy-Item $ChromeHistory "$EvidencePath\Chrome-History"
```

Also check for related SQLite files:

```text
History-wal
History-shm
```

These files may contain information relevant to the database state. Preserve them where present.

Calculate the hash of the collected database:

```powershell
Get-FileHash "$EvidencePath\Chrome-History" -Algorithm SHA256
```

Record the original source path, acquisition time, hash, and collection method.

## 6. Browser Database Analysis

### 6.1 Open the History database

Use DB Browser for SQLite:

1. Launch DB Browser for SQLite.
2. Select **Open Database**.
3. Open the acquired History database.
4. Select the **Browse Data** tab.
5. Review available tables.
6. Identify the `urls`, `visits`, and `downloads` tables where present.

Perform analysis on a working copy.

### 6.2 Examine recorded URLs

Example SQL query:

```sql
SELECT
    id,
    url,
    title,
    visit_count,
    last_visit_time
FROM urls
ORDER BY last_visit_time DESC
LIMIT 100;
```

This query displays available URL records and associated metadata.

### 6.3 Examine visit records

```sql
SELECT
    id,
    url,
    visit_time,
    from_visit,
    transition
FROM visits
ORDER BY visit_time DESC
LIMIT 100;
```

Where the database schema supports the query, correlate visit records with URL identifiers.

### 6.4 Examine download records

```sql
SELECT
    id,
    current_path,
    target_path,
    start_time,
    end_time,
    received_bytes,
    total_bytes
FROM downloads
ORDER BY start_time DESC;
```

The exact schema can differ between browser versions. Check the table structure before using a query and adjust field names where necessary.

## 7. Chromium Timestamp Interpretation

Chromium browser timestamps commonly use microseconds since 1601-01-01 UTC.

Example SQLite conversion:

```sql
SELECT
    url,
    datetime(
        last_visit_time / 1000000 - 11644473600,
        'unixepoch'
    ) AS visit_time_utc
FROM urls
ORDER BY last_visit_time DESC;
```

Use UTC as the initial reference and document any conversion to local time.

Do not confuse browser timestamps with ordinary Unix timestamps.

## 8. Illustrative Investigation Scenario

**Scenario:** An organization reports that a Windows workstation may have been used to visit an unfamiliar website and download an unknown file.

The investigator reviews an acquired browser History database and examines the related URL and download records.

Fictional sample observations:

| Artifact | Illustrative observation |
|---|---|
| URLs table | A sample unfamiliar domain is recorded |
| Visits table | A related visit record is available |
| Downloads table | A sample download entry is present |
| File system | A possible downloaded file is identified |
| Hash record | A SHA-256 hash is calculated for the working copy |

These observations require correlation. They do not independently establish the identity of the person using the browser or whether the downloaded file was opened.

## 9. Investigation and Correlation

Examine the following:

1. Whether the URL record exists in the correct browser profile.
2. Whether a corresponding visit record is available.
3. Whether the recorded download path exists in the acquired filesystem evidence.
4. Whether the download timestamps align with other system artifacts.
5. Whether file metadata and hashes are available.
6. Whether related process creation or security events exist.
7. Whether other users or applications could have generated the activity.

Where appropriate, correlate the findings with Windows Prefetch, process creation logs, file-system timestamps, and endpoint protection records.

## 10. Sample Findings

**Illustrative findings only:**

- A fictional domain was present in the sample browser URL records.
- A corresponding visit record was identified.
- A download entry was present in the sample database.
- A related file path required verification against filesystem evidence.
- The available illustrative records did not prove that the downloaded file was executed.
- The browser records alone did not establish the identity or intent of the person responsible.

## 11. Investigation Limitations

- Browser history may be deleted or unavailable.
- Private browsing activity may not be retained in ordinary history records.
- Multiple browser profiles may exist.
- SQLite WAL and SHM files may contain relevant database information.
- Browser database schemas vary by version.
- A URL record does not always prove intentional access by a particular user.
- A download record does not prove that the downloaded file was opened or executed.
- Browser timestamps must be converted correctly and interpreted in context.

## 12. Privacy and Evidence Protection

Browser artifacts can contain sensitive personal information.

During an investigation:

- Collect only data relevant to the authorized investigation.
- Protect personal browsing information.
- Do not publish cookies, passwords, tokens, or session data.
- Restrict access to acquired browser databases.
- Redact sensitive information from portfolio screenshots.
- Preserve the original database and its related files.

## 13. Recommended Response Actions

When actual evidence indicates potentially suspicious browser activity:

- Preserve the relevant browser database and related files.
- Verify the integrity of collected artifacts.
- Validate suspicious domains using approved threat-intelligence sources.
- Examine downloaded files in an appropriate isolated analysis environment.
- Correlate browser activity with endpoint telemetry.
- Document findings and uncertainty.
- Follow organizational incident-response and privacy procedures.

## 14. Conclusion

This case demonstrates how browser history databases and download records can support Windows digital forensic investigations.

By correlating browser records with filesystem and process execution artifacts, investigators can develop a more reliable timeline while avoiding unsupported conclusions about user identity or intent.

**Case status:** Illustrative investigation template — actual evidence collection and validation required.

