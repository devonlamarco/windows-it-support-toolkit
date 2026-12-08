# Windows IT Support Toolkit
# Script: Network Diagnostics
# Purpose: Collect network configuration and test connectivity
# Store diagnostic results
$GatewayStatus = "Not tested"
$InternetStatus = "Not tested"
$DNSStatus = "Not tested"

Write-Host "===================================="
Write-Host "       NETWORK DIAGNOSTICS"
Write-Host "===================================="

# Display network configuration
Write-Host "`nIP CONFIGURATION"

ipconfig

# Identify default gateway
$Gateway = (Get-NetIPConfiguration |
    Where-Object {$_.IPv4DefaultGateway -ne $null} |
    Select-Object -First 1).IPv4DefaultGateway.NextHop

if ($Gateway) {
    $GatewayTest = Test-Connection -ComputerName $Gateway -Count 2 -Quiet

    if ($GatewayTest) {
        $GatewayStatus = "SUCCESS"
        Write-Host "Gateway connectivity: SUCCESS"
    } else {
        $GatewayStatus = "FAILED"
        Write-Host "Gateway connectivity: FAILED"
    }
}
else {
    $GatewayStatus = "FAILED"
    Write-Host "No default gateway found."
}


# Test external connectivity
Write-Host "`nINTERNET CONNECTIVITY"

$InternetTest = Test-Connection -ComputerName 8.8.8.8 -Count 2 -Quiet

if ($InternetTest) {
    $InternetStatus = "SUCCESS"
    Write-Host "Internet connectivity: SUCCESS"
} else {
    $InternetStatus = "FAILED"
    Write-Host "Internet connectivity: FAILED"
}

# Test DNS resolution
Write-Host "`nDNS RESOLUTION"

$DNSTest = Resolve-DnsName google.com -ErrorAction SilentlyContinue

if ($DNSTest) {
    $DNSStatus = "SUCCESS"
    Write-Host "DNS resolution: SUCCESS"
    Write-Host "Resolved IP: $($DNSTest[0].IPAddress)"
} else {
    $DNSStatus = "FAILED"
    Write-Host "DNS resolution: FAILED"
}

# Display diagnostic summary
Write-Host "`n===================================="
Write-Host "       DIAGNOSTIC SUMMARY"
Write-Host "===================================="

Write-Host "Gateway Connectivity: $GatewayStatus"
Write-Host "Internet Connectivity: $InternetStatus"
Write-Host "DNS Resolution: $DNSStatus"

Write-Host "`n===================================="
Write-Host "       DIAGNOSTICS COMPLETE"
Write-Host "===================================="