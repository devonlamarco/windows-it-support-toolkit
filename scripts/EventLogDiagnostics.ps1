

# ==========================================
# EVENT LOG DIAGNOSTICS
# ==========================================

# Create a timestamped report filename

$Timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"

$ReportDirectory = Join-Path $PSScriptRoot "..\Reports"

New-Item -ItemType Directory -Path $ReportDirectory -Force | Out-Null

$ReportPath = Join-Path $ReportDirectory "EventLogReport_$Timestamp.txt"

# Start capturing diagnostic output

Start-Transcript -Path $ReportPath

Write-Host "=========================================="
Write-Host "       EVENT LOG DIAGNOSTICS"
Write-Host "=========================================="

# Retrieve recent System errors

Write-Host "`nSYSTEM ERRORS"
Write-Host "------------------------------------------"

$SystemErrors = Get-WinEvent -FilterHashtable @{
    LogName = 'System'
    Level = 2
} -MaxEvents 10 -ErrorAction SilentlyContinue

if ($SystemErrors) {
    $SystemErrors |
    Select-Object TimeCreated, Id, ProviderName |
    Format-Table -AutoSize
}
else {
    Write-Host "No System errors found."
}


# Retrieve recent Application errors

Write-Host "`nAPPLICATION ERRORS"
Write-Host "------------------------------------------"

$ApplicationErrors = Get-WinEvent -FilterHashtable @{
    LogName = 'Application'
    Level = 2
} -MaxEvents 10 -ErrorAction SilentlyContinue

if ($ApplicationErrors) {
    $ApplicationErrors |
    Select-Object TimeCreated, Id, ProviderName |
    Format-Table -AutoSize
}
else {
    Write-Host "No Application errors found."
}


# Retrieve recent Application crashes

Write-Host "`nAPPLICATION CRASHES"
Write-Host "------------------------------------------"

$ApplicationCrashes = Get-WinEvent -FilterHashtable @{
    LogName = 'Application'
    Id = 1000
} -MaxEvents 10 -ErrorAction SilentlyContinue

if ($ApplicationCrashes) {
    $ApplicationCrashes |
    Select-Object TimeCreated, Id, ProviderName, Message |
    Format-List
}
else {
    Write-Host "No Application crashes found."
}


# Retrieve recent Application hangs

Write-Host "`nAPPLICATION HANGS"
Write-Host "------------------------------------------"

$ApplicationHangs = Get-WinEvent -FilterHashtable @{
    LogName = 'Application'
    Id = 1002
} -MaxEvents 10 -ErrorAction SilentlyContinue

if ($ApplicationHangs) {
    $ApplicationHangs |
    Select-Object TimeCreated, Id, ProviderName, Message |
    Format-List
}
else {
    Write-Host "No Application hangs found."
}

# Stop capturing diagnostic output

Stop-Transcript


