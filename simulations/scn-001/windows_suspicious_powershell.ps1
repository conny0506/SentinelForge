# SCN-001 lab-safe simulation for suspicious PowerShell arguments.

Write-Host "SCN-001 Windows simulation started..."

powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Start-Process notepad.exe"
powershell.exe -NoProfile -EncodedCommand UwB0AGEAcgB0AC0AUAByAG8AYwBlAHMAcwAgAGMAYQBsAGMALgBlAHgAZQA=

Write-Host "SCN-001 Windows simulation completed."
