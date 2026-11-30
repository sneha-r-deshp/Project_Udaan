Clear-Host

$date = Get-Date -Format "yyyy-MM-dd"

$hours = Read-Host "Hours Studied"
$dsa = Read-Host "DSA Problems Solved"
$python = Read-Host "Python Topic"
$mood = Read-Host "Today's Mood"

$log = @"
========================
Project Udaan Report
Date: $date

Hours Studied : $hours
DSA Problems  : $dsa
Python Topic  : $python
Mood          : $mood
========================
"@

$log | Out-File ".\logs\$date.txt"

Write-Host ""
Write-Host "Daily report saved successfully!" -ForegroundColor Green