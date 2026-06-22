# =========================================================================
# PROJECT: Automated Windows 11 Enterprise Hardening Engine
# POSTURE: Zero-Trust / Least Privilege (Block-by-Default)
# AUTHOR: Tom Kemp (TK0993)
# =========================================================================

# MODULE 1: GLOBAL BASICS & RESET
Write-Host "Wiping old rules and locking down all network profiles..." -ForegroundColor Yellow
netsh advfirewall reset
Set-NetFirewallProfile -Profile Domain, Public, Private -InboundSecurityAllowedBlock OutboundSecurityAllowedBlock Block

# MODULE 2: ENCRYPTED CORE SERVICES (Web & DNS)
Write-Host "Allowing Secure Web Traffic (HTTPS - Port 443)..." -ForegroundColor Green
New-NetFirewallRule -DisplayName "ZeroTrust - Secure HTTPS" -Direction Outbound -Protocol TCP -RemotePort 443 -Action Allow

Write-Host "Allowing Secure DNS Queries via Quad9 (Port 53)..." -ForegroundColor Green
New-NetFirewallRule -DisplayName "ZeroTrust - Secure Quad9 DNS" -Direction Outbound -Protocol UDP -RemoteAddress "9.9.9.9" -RemotePort 53 -Action Allow

Write-Host "Allowing Secure Remote Shell (SSH - Port 22)..." -ForegroundColor Green
New-NetFirewallRule -DisplayName "ZeroTrust - Secure SSH" -Direction Outbound -Protocol TCP -RemotePort 22 -Action Allow

# MODULE 3: GAMING & VPN PROTECTION
Write-Host "Allowing Secure Mainstream Gaming Connections (Steam, Ubisoft, EA)..." -ForegroundColor Green
New-NetFirewallRule -DisplayName "ZeroTrust - Steam Client Data" -Direction Outbound -Protocol UDP -RemotePort 27015-27050, 4380 -Action Allow
New-NetFirewallRule -DisplayName "ZeroTrust - Steam Client Downloads" -Direction Outbound -Protocol TCP -RemotePort 27015-27050 -Action Allow
New-NetFirewallRule -DisplayName "ZeroTrust - Ubisoft & EA Gaming Network" -Direction Outbound -Protocol UDP -RemotePort 3074, 10000-10099 -Action Allow

Write-Host "Allowing Encrypted VPN Handshakes..." -ForegroundColor Green
New-NetFirewallRule -DisplayName "ZeroTrust - Secure VPN Tunneling" -Direction Outbound -Protocol UDP -RemotePort 500, 4500 -Action Allow

# MODULE 4: THE DESKTOP DYNAMIC OVERRIDE (Exceptions File)
$ExceptionFile = "$HOME\Desktop\exceptions.txt"
if (Test-Path $ExceptionFile) {
    Write-Host "`n[⚙️] Reading dynamic user exceptions from Desktop..." -ForegroundColor Cyan
    $AllowedPorts = Get-Content $ExceptionFile
    foreach ($Port in $AllowedPorts) {
        if ($Port -match '^\d+$') { # Validates line contains a port number digits only
            Write-Host "[+] Dynamically opening exception port: $Port" -ForegroundColor Magenta
            New-NetFirewallRule -DisplayName "ZeroTrust - Exception Port $Port" -Direction Outbound -Protocol TCP,UDP -RemotePort $Port -Action Allow
        }
    }
}

# MODULE 5: WINDOWS DEFENDER ANTIVIRUS COUPLING
Write-Host "`n[🛡️] INITIALIZING AUTOMATED MALWARE SWEEP..." -ForegroundColor Cyan
Write-Host "Updating virus signature definition databases..." -ForegroundColor Yellow
Update-MpSignature

Write-Host "Launching Quick Virus Scan on system binaries..." -ForegroundColor Yellow
Start-MpScan -ScanType QuickScan

Write-Host "`n[🚀] DEPLOYMENT COMPLETE: System is fully hardened and protected." -ForegroundColor Green
