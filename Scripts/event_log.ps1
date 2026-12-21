# ============================================================
# Windows Digital Forensics
# Script: event_log_collection.ps1
# Purpose: Windows Event Log Collection
# ============================================================

$ErrorActionPreference = "Stop"

Write-Host "============================================"
Write-Host " WINDOWS DIGITAL FORENSICS"
Write-Host " EVENT LOG COLLECTION"
Write-Host "============================================"

# Create collection directory
$BasePath = "$env:USERPROFILE\Desktop\DFIR-Event-Collection"

$Timestamp = Get-Date -Format "yyyyMMdd_HHmmss"

$CollectionPath = Join-Path $BasePath $Timestamp

New-Item -ItemType Directory `
    -Path $CollectionPath `
    -Force |
    Out-Null

Write-Host "`nCollection directory:"
Write-Host $CollectionPath

# Define requested event logs
$EventLogs = @(
    "Security",
    "System",
    "Application",
    "Microsoft-Windows-Sysmon/Operational"
)

$CollectionResults = @()

foreach ($LogName in $EventLogs) {

    Write-Host "`nProcessing: $LogName"

    $SafeName = $LogName -replace '[\\/:*?"<>|]', '_'

    $OutputFile = Join-Path `
        $CollectionPath `
        "$SafeName.evtx"

    try {

        # Check log availability
        $LogInfo = Get-WinEvent `
            -ListLog $LogName `
            -ErrorAction Stop

        if (-not $LogInfo.IsEnabled) {

            throw "Event log is disabled."

        }

        # Export event log
        & wevtutil.exe epl $LogName $OutputFile

        if ($LASTEXITCODE -ne 0) {

            throw "wevtutil export failed with exit code $LASTEXITCODE."

        }

        # Verify exported file
        if (-not (Test-Path -LiteralPath $OutputFile -PathType Leaf)) {

            throw "Exported file was not found."

        }

        # Calculate SHA-256
        $Hash = Get-FileHash `
            -LiteralPath $OutputFile `
            -Algorithm SHA256

        $CollectionResults += [PSCustomObject]@{

            EventLog = $LogName

            OutputFile = $OutputFile

            Status = "SUCCESS"

            SHA256 = $Hash.Hash

            TimestampUTC = (Get-Date).ToUniversalTime().ToString("o")

        }

        Write-Host "[SUCCESS] Export completed." -ForegroundColor Green

    }
    catch {

        $CollectionResults += [PSCustomObject]@{

            EventLog = $LogName

            OutputFile = $OutputFile

            Status = "FAILED OR UNAVAILABLE"

            SHA256 = ""

            TimestampUTC = (Get-Date).ToUniversalTime().ToString("o")

        }

        Write-Warning $_.Exception.Message

    }

}

# Export collection report
$ReportPath = Join-Path `
    $CollectionPath `
    "EVENT_LOG_COLLECTION_REPORT.csv"

$CollectionResults |
    Export-Csv -Path $ReportPath -NoTypeInformation

Write-Host "`n============================================"
Write-Host " COLLECTION SUMMARY"
Write-Host "============================================"

$CollectionResults |
    Format-Table EventLog, Status -AutoSize

Write-Host "`nCollection report:"
Write-Host $ReportPath

Write-Host "`nEvent log collection completed."
