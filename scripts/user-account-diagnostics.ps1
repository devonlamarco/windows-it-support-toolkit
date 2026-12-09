# Windows IT Support Toolkit
# Script: User Account Diagnostics
# Purpose: Inspect local Windows user accounts

Write-Host "===================================="
Write-Host "    USER ACCOUNT DIAGNOSTICS"
Write-Host "===================================="

# Retrieve local user accounts
$Users = Get-LocalUser

# Display account information
Write-Host "`nLOCAL USER ACCOUNTS"

$Users | Select-Object Name, Enabled, PasswordRequired, PasswordLastSet | Format-Table | Out-Host

# Search for a specific account
Write-Host "`nACCOUNT LOOKUP"

$Username = Read-Host "Enter the username to investigate"

$User = Get-LocalUser -Name $Username -ErrorAction SilentlyContinue

if ($User) {
    Write-Host "`nAccount found: $Username"
    Write-Host "Account Enabled: $($User.Enabled)"
    Write-Host "Password Required: $($User.PasswordRequired)"
    Write-Host "Password Last Set: $($User.PasswordLastSet)"
} else {
    Write-Host "Account not found: $Username"
}

# Identify disabled accounts
Write-Host "`nDISABLED ACCOUNTS"

$DisabledUsers | Select-Object Name, Enabled | Format-Table | Out-Host

if ($DisabledUsers) {
    $DisabledUsers | Select-Object Name, Enabled
} else {
    Write-Host "No disabled accounts found."
}

# Display account summary
Write-Host "`n===================================="
Write-Host "       ACCOUNT SUMMARY"
Write-Host "===================================="

$EnabledCount = ($Users | Where-Object {$_.Enabled -eq $true}).Count
$DisabledCount = $DisabledUsers.Count

Write-Host "Total Accounts: $($Users.Count)"
Write-Host "Enabled Accounts: $EnabledCount"
Write-Host "Disabled Accounts: $DisabledCount"

Write-Host "`n===================================="
Write-Host "       DIAGNOSTICS COMPLETE"
Write-Host "===================================="