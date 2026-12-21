
# Windows Browser Forensics

## 1. Overview

Browser forensics is the examination of web-browser artifacts to identify browsing-related information relevant to a digital investigation.

Modern browsers may retain records such as browsing history, download information, cookies, cached resources, and session-related data.

These artifacts can help establish a timeline of browser-related activity when interpreted carefully and correlated with other evidence.

## 2. Objectives

- Identify relevant browser profile locations.
- Examine browsing history records.
- Review download history.
- Understand cookies and cached data.
- Examine browser databases using SQLite tools.
- Correlate browser artifacts with filesystem and event log evidence.

## 3. Tools and Technologies

| Tool | Purpose |
|---|---|
| DB Browser for SQLite | Examine browser SQLite databases |
| Autopsy | Examine browser artifacts from forensic images |
| PowerShell | Identify profile directories and file metadata |
| Browser forensic parsers | Parse browser-specific artifacts |
| SHA-256 | Verify collected database integrity |

## 4. Common Browser Artifacts

| Artifact | Potential investigation value |
|---|---|
| History | Records of visited URLs |
| Downloads | Information about downloaded files |
| Cookies | Website-related session and preference data |
| Cache | Cached web resources |
| Bookmarks | Saved website references |
| Session data | Information about browser sessions, depending on browser |

The availability and retention of these artifacts depend on browser configuration, privacy settings, profile usage, and cleanup activity.

## 5. Browser Profile Locations

### Google Chrome

Typical Windows profile location:

```text
%LOCALAPPDATA%\Google\Chrome\User Data\Default\
```

Important files may include:

```text
History
Cookies
Web Data
Login Data
Bookmarks
```

### Microsoft Edge

Typical Windows profile location:

```text
%LOCALAPPDATA%\Microsoft\Edge\User Data\Default\
```

Important files may include:

```text
History
Cookies
Web Data
Login Data
Bookmarks
```

The `Default` profile is only an example. Additional browser profiles may exist.

## 6. Browser History Examination

Chrome and Edge commonly store history information in SQLite databases named `History`.

Recommended examination workflow:

1. Identify the browser and profile.
2. Locate the relevant History database in the acquired evidence.
3. Preserve the database and any associated files.
4. Create a working copy for examination.
5. Calculate and record its SHA-256 hash.
6. Open the working copy in DB Browser for SQLite.
7. Review the available tables and records.
8. Identify relevant URLs, titles, and timestamps.
9. Document the database and examination method.

Browser databases may use SQLite write-ahead logging. Where present, associated `-wal` and `-shm` files may be important to preserve alongside the database.

Do not assume that copying only the main database captures every relevant record.

## 7. Examining a History Database with DB Browser for SQLite

1. Open DB Browser for SQLite.
2. Select **Open Database**.
3. Choose the working copy of the browser History database.
4. Open the **Browse Data** tab.
5. Select the relevant table, such as `urls` or `visits`, if present.
6. Review the available records and fields.
7. Search for entries relevant to the investigation.
8. Export selected records only when required.
9. Document the database filename, table name, and query used.

The exact database schema can vary by browser version.

## 8. Example SQLite Queries

The following queries are examples for common Chromium-based History databases. Run them against a working copy.

### 8.1 Review URL records

```sql
SELECT
    id,
    url,
    title,
    visit_count,
    last_visit_time
FROM urls
ORDER BY last_visit_time DESC;
```

### 8.2 Review visit records

```sql
SELECT
    id,
    url,
    visit_time,
    transition
FROM visits
ORDER BY visit_time DESC;
```

### 8.3 Review download records

```sql
SELECT
    id,
    target_path,
    tab_url,
    start_time,
    end_time,
    total_bytes
FROM downloads
ORDER BY start_time DESC;
```

Column names and table structures may differ between versions. Inspect the schema before using a query.

## 9. Chromium Timestamp Considerations

Chromium-based browsers commonly store timestamps using a format based on microseconds since 1601-01-01 UTC.

A conversion example for SQLite:

```sql
SELECT
    datetime(last_visit_time / 1000000 - 11644473600, 'unixepoch')
        AS last_visit_utc,
    url,
    title
FROM urls
ORDER BY last_visit_time DESC;
```

The conversion should be validated against the browser version and database schema. Preserve the original timestamp value and document any conversion to local time.

## 10. Download History Examination

Download records may provide information about:

- Downloaded file paths
- Source URLs
- Referrer URLs, where retained
- Download start and completion times
- File sizes
- Download state information

Correlate download records with the corresponding files and filesystem metadata.

A download record does not independently prove that a file was opened, executed, or used.

## 11. Cookie and Cache Examination

Cookies may contain website-specific information, including session identifiers and preference data.

Cached resources may contain previously retrieved web content.

Investigative considerations:

- Preserve sensitive data securely.
- Avoid exposing authentication tokens or session information in public reports.
- Do not attempt to reuse captured session credentials.
- Interpret cache records in context.
- Document whether the artifact was present, parsed, or unavailable.

Cookies and cached files may contain sensitive personal information. Collect and disclose only what is necessary and authorized.

## 12. Example Investigation Scenario

**Scenario:** An investigator is examining a Windows endpoint after receiving a report of suspicious browsing activity.

Potential examination steps:

1. Identify browser profiles associated with the relevant user.
2. Preserve the History database and associated files.
3. Examine URL and visit records.
4. Review available download records.
5. Correlate browser timestamps with filesystem timestamps.
6. Examine related file execution artifacts where available.
7. Document the findings and limitations.

This scenario describes an examination process, not a confirmed browsing history or actual finding.

## 13. Findings Documentation Template

| Field | Details |
|---|---|
| Case ID | Not recorded |
| Evidence ID | Not recorded |
| Browser | Not recorded |
| Profile | Not recorded |
| Database filename | Not recorded |
| Table examined | Not recorded |
| Relevant URL | Not recorded |
| Browser timestamp | Not recorded |
| Converted time zone | Not recorded |
| Download information | Not recorded |
| SHA-256 | Pending |
| Observation | Pending analysis |
| Interpretation | Pending analysis |

## 14. Limitations

- Browsing history may be deleted or unavailable.
- Private browsing activity may not be retained in the normal history database.
- Browser versions may use different database schemas.
- Database records may be incomplete.
- Timestamp conversion requires care.
- A URL visit does not prove that a user read or interacted with the page.
- Browser activity cannot automatically be attributed to a particular person.

## 15. Conclusion

Browser forensics can provide useful information about web activity, downloads, and browser profile behavior.

Reliable conclusions require preservation of relevant browser databases, appropriate parsing, careful timestamp interpretation, and correlation with independent evidence sources.
