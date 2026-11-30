Clear-Host

$today = Get-Date -Format "dd-MMM-yyyy"

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "         PROJECT UDAAN" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Date    : $today"
Write-Host "Version : v0.2"
Write-Host ""

Write-Host "Today's Mission"
Write-Host "---------------"

$missions = Get-Content "$HOME\Documents\Project_Udaan\data\mission.txt"

foreach ($mission in $missions) {
    Write-Host "[ ] $mission"
}

Write-Host ""

Write-Host "Opening Project_Udaan..."
Start-Process explorer.exe "$HOME\Documents\Project_Udaan"

Write-Host ""
Write-Host "Workspace Ready!" -ForegroundColor Green