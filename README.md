# SOC-DFIR-Home-Lab-Wazuh
# 🛡️ SOC-DFIR Home Lab - Wazuh SIEM

## 👩‍💻 Author
**Nova Mynedi** | BTech Final Year | Aspiring SOC Analyst

## 🎯 Project Goal
Build a real SOC (Security Operations Center) at home with 2 computers - detect hacker attacks in real-time and investigate like a DFIR analyst.

## 🏗️ Architecture
- **Laptop 1 - Wazuh Server:** Ubuntu VM + Wazuh Dashboard (SIEM)
- **Laptop 2 - Victim PC:** Windows + Wazuh Agent
- Both connected on same WiFi

## 🔴 Attack Scenarios Detected
1. **Brute-Force Attack:** 15 failed logins with wrong password
   - Wazuh Alert: RED - Level 12+ - Multiple failed logon attempts
2. **Unauthorized User Creation:** `net user demo-hacker /add`
   - Wazuh Alert: YELLOW - Level 8 - New user created

## 🔍 DFIR Investigation Steps
1. Check Alert in Threat Hunting
2. Check Agent, User, Time, IP
3. Isolate Victim PC
4. Remove malicious user: `net user demo-hacker /delete`
5. Write Incident Report

## 🛠️ Tools Used
Wazuh SIEM | Ubuntu | VMware | Windows PowerShell | GitHub

## 📸 Results
- Wazuh Dashboard shows RED Alert within 1 minute of attack
- Agent status: Active / Connected
- Detection: 100% for tested attacks

## 🚀 How to Run This Lab
1. Install Wazuh Server on Laptop 1
2. Install Wazuh Agent on Laptop 2
3. Run attack script on Victim PC
4. Refresh Wazuh Dashboard - See RED Alert!

## 💡 Skills Learned
SIEM Monitoring | Threat Hunting | Incident Response | DFIR | Log Analysis | Brute-Force Detection
