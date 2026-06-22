# 🛡️ Enterprise Endpoint Hardening & Zero-Trust Firewall Engine
An automated PowerShell deployment configuration that eliminates legacy system vulnerabilities, institutes a strict Default-Block network perimeter, and couples host security rules with an automated malware signature scanner core.

---

## 🌐 Baseline Documentation & Repository Setup
To ensure strict change management and lifecycle tracking for this deployment, a dedicated, structured repository baseline was established to log all configuration modifications.

![GitHub Repository Setup](Assets/01-github-repo-setup.png)

---

## ⚙️ Automated Security Script Core
The deployment script resets the local firewall database to clean state, flips all active profiles to drop unsolicited packets, explicitly whitelists trusted ports (HTTPS, Secure DNS, SSH), and configures an external desktop override pipeline.

![PowerShell Script Code Framework](Assets/02-powershell-script-code.png)

---

## 🚀 Live Perimeter Deployment & Verification
The security script was successfully executed with elevated Administrator privileges. The engine safely lowered system execution blockades, modified core port rulesets, updated the active Microsoft Defender signature databases, and completed a clean system scan baseline.

![Successful Zero-Trust Deployment Verification](Assets/03-successful-deployment.png)

---

## 🎓 Verified CompTIA A+ Security Competencies
By architecting and deploying this endpoint hardening framework, the following real-world enterprise infrastructure skills were verified:
* **Network Ports & Protocols:** Managed explicit policies targeting Port 443 (HTTPS), Port 53 (DNS over UDP), Port 22 (SSH), and Port 3389 (RDP).
* **Least Privilege Posture:** Enforced an absolute Default-Block boundary rule, dropping unencrypted packets by default.
* **Administrative Automation:** Utilized native PowerShell script modules to configure kernel-level OS parameters safely.
* **Malware Lifecycle Defense:** Integrated real-time antivirus signature database updates with immediate file scanner execution blocks.
