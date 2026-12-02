
# Windows IT Support Toolkit
# Script: System Information
# Purpose: Collect basic computer information for IT troubleshooting

Write-Host "===================================="
Write-Host "       SYSTEM INFORMATION"
Write-Host "===================================="

# Computer information
$ComputerName = hostname
$CurrentUser = whoami

# Operating system information
$OS = Get-CimInstance Win32_OperatingSystem

# Processor information
$CPU = Get-CimInstance Win32_Processor

# Memory information
$RAM = Get-CimInstance Win32_ComputerSystem
$RAM_GB = [math]::Round($RAM.TotalPhysicalMemory / 1GB, 2)

# Disk information
$Disks = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3"

# Display computer information
Write-Host "`nCOMPUTER INFORMATION"
Write-Host "Computer Name: $ComputerName"
Write-Host "Current User: $CurrentUser"

# Display operating system information
Write-Host "`nOPERATING SYSTEM"
Write-Host "Operating System: $($OS.Caption)"
Write-Host "OS Version: $($OS.Version)"

# Display processor information
Write-Host "`nHARDWARE INFORMATION"
Write-Host "Processor: $($CPU.Name)"
Write-Host "Installed RAM: $RAM_GB GB"

# Display disk information
Write-Host "`nSTORAGE INFORMATION"

foreach ($Disk in $Disks) {
    $TotalGB = [math]::Round($Disk.Size / 1GB, 2)
    $FreeGB = [math]::Round($Disk.FreeSpace / 1GB, 2)

    Write-Host "Drive: $($Disk.DeviceID)"
    Write-Host "Total Capacity: $TotalGB GB"
    Write-Host "Available Space: $FreeGB GB"
}

Write-Host "`n===================================="
Write-Host "       INFORMATION COMPLETE"
Write-Host "===================================="
