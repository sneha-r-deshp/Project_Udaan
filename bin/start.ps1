Clear-Host

$today = Get-Date -Format "dd-MMM-yyyy"
$missions = Get-Content ".\data\mission.txt"
$missionCount = $missions.Count
$reportCount = (Get-ChildItem ".\logs" -Filter "*.txt").Count

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "         PROJECT UDAAN" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Date    : $today"
Write-Host "Version : v0.4"
Write-Host ""

Write-Host "Today's Mission"
Write-Host "---------------"

foreach ($mission in $missions) {
    Write-Host "[ ] $mission"
}

Write-Host ""
Write-Host "Progress"
Write-Host "--------"
Write-Host "Mission Count : $missionCount"
Write-Host "Reports Saved : $reportCount"
Write-Host ""

Write-Host "Opening Project_Udaan..."
Start-Process explorer.exe .

Write-Host ""
Write-Host "Workspace Ready!" -ForegroundColor Green