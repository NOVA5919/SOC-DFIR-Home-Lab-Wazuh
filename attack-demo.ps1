# SOC-DFIR Portable Attack Demo - By Nova Mynedi
# Run as Administrator on Victim PC

Write-Host "Starting Brute-Force Simulation..." -ForegroundColor Red

# 1. Brute-Force - 15 Failed Logins
for ($i=1; $i -le 15; $i++) {
    net user fakeuser wrongpassword$i /domain 2>$null
    Write-Host "Attempt $i - Failed Login" -ForegroundColor Yellow
    Start-Sleep -Seconds 1
}

# 2. Create Unauthorized User
Write-Host "Creating unauthorized user demo-hacker..." -ForegroundColor Red
net user demo-hacker Password123! /add
net localgroup administrators demo-hacker /add

Write-Host "ATTACK DONE! Check Wazuh Dashboard for RED Alert!" -ForegroundColor Green
Write-Host "To cleanup, run: net user demo-hacker /delete" -ForegroundColor Cyan