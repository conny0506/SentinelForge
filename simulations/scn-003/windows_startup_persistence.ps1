# SCN-003 lab-safe simulation for startup folder persistence.

Write-Host "SCN-003 Windows simulation started..."

$startup = "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Startup"
$file = Join-Path $startup "lab-startup-test.cmd"

New-Item -Path $file -ItemType File -Force | Out-Null
Set-Content -Path $file -Value "@echo off`necho sentinelforge-test"

Write-Host "Created startup test file: $file"
Write-Host "SCN-003 Windows simulation completed."
