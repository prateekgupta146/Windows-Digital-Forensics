# ============================================================
# Windows Digital Forensics
# Script: system_information.ps1
# Purpose: Forensic System Information Collection
# ============================================================

$ErrorActionPreference = "Stop"

Write-Host "============================================"
Write-Host " WINDOWS DIGITAL FORENSICS"
Write-Host " SYSTEM INFORMATION COLLECTION"
Write-Host "============================================"

# Create output directory
$BasePath = "$env:USERPROFILE\Desktop\DFIR-System-Information"

$Timestamp = Get-Date -Format "yyyyMMdd_HHmmss"

$OutputPath = Join-Path $BasePath $Timestamp

New-Item -ItemType Directory `
    -Path $OutputPath `
    -Force |
    Out-Null

# Operating system
$OS = Get-CimInstance Win32_OperatingSystem

# Processor
$CPU = Get-CimInstance Win32_Processor

# Computer system
$Computer = Get-CimInstance Win32_ComputerSystem

# Network configuration
$Network = Get-NetIPConfiguration

# Logical drives
$Drives = Get-CimInstance Win32_LogicalDisk |
    Select-Object DeviceID, VolumeName, FileSystem,
        Size, FreeSpace

# Time information
$LocalTime = Get-Date

$UTC = (Get-Date).ToUniversalTime()

# Build information object
$SystemInformation = [PSCustomObject]@{

    ComputerName = $env:COMPUTERNAME

    CurrentUser = "$env:USERDOMAIN\$env:USERNAME"

    OperatingSystem = $OS.Caption

    WindowsVersion = $OS.Version

    BuildNumber = $OS.BuildNumber

    Architecture = $OS.OSArchitecture

    LastBootTime = $OS.LastBootUpTime

    Processor = $CPU.Name

    ProcessorCores = $CPU.NumberOfCores

    LogicalProcessors = $CPU.NumberOfLogicalProcessors

    TotalPhysicalMemoryGB = [math]::Round(
        $Computer.TotalPhysicalMemory / 1GB, 2
    )

    PowerShellVersion = $PSVersionTable.PSVersion.ToString()

    LocalCollectionTime = $LocalTime.ToString("o")

    UTCCollectionTime = $UTC.ToString("o")

}

# Save system information
$JSONPath = Join-Path $OutputPath "SYSTEM_INFORMATION.json"

$SystemInformation |
    ConvertTo-Json -Depth 5 |
    Out-File -FilePath $JSONPath -Encoding utf8

# Save network configuration
$NetworkPath = Join-Path $OutputPath "NETWORK_CONFIGURATION.txt"

$Network |
    Format-List * |
    Out-File -FilePath $NetworkPath -Encoding utf8

# Save drive information
$DrivePath = Join-Path $OutputPath "DRIVE_INFORMATION.csv"

$Drives |
    Export-Csv -Path $DrivePath -NoTypeInformation

# Save readable system summary
$SummaryPath = Join-Path $OutputPath "SYSTEM_SUMMARY.txt"

@"
WINDOWS DIGITAL FORENSICS
SYSTEM INFORMATION REPORT

Computer Name: $($SystemInformation.ComputerName)

Current User: $($SystemInformation.CurrentUser)

Operating System: $($SystemInformation.OperatingSystem)

Windows Version: $($SystemInformation.WindowsVersion)

Build Number: $($SystemInformation.BuildNumber)

Architecture: $($SystemInformation.Architecture)

Processor: $($SystemInformation.Processor)

Processor Cores: $($SystemInformation.ProcessorCores)

Logical Processors: $($SystemInformation.LogicalProcessors)

Physical Memory (GB): $($SystemInformation.TotalPhysicalMemoryGB)

PowerShell Version: $($SystemInformation.PowerShellVersion)

Local Collection Time: $($SystemInformation.LocalCollectionTime)

UTC Collection Time: $($SystemInformation.UTCCollectionTime)

NOTE:
This report documents system configuration.
It does not independently establish system compromise
or the authenticity of any forensic evidence.
"@ | Out-File -FilePath $SummaryPath -Encoding utf8

Write-Host "`nSystem information collected successfully."

Write-Host "`nOutput directory:"
Write-Host $OutputPath

Write-Host "`nGenerated files:"
Get-ChildItem -LiteralPath $OutputPath -File |
    Select-Object Name, Length

Write-Host "`nCollection completed."
