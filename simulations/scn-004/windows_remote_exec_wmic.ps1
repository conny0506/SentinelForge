# SCN-004 lab-safe simulation for remote execution style telemetry on Windows.

Write-Host "SCN-004 Windows simulation started..."

cmd /c 'wmic /node:127.0.0.1 process call create "cmd /c echo sentinelforge-lateral-test"'

Write-Host "SCN-004 Windows simulation completed."
