# SCN-002 lab-safe simulation for Windows credential access discovery commands.

Write-Host "SCN-002 Windows simulation started..."

cmdkey /list

if (Get-Command vaultcmd.exe -ErrorAction SilentlyContinue) {
  vaultcmd /list
} else {
  Write-Host "vaultcmd.exe not available on this host."
}

Write-Host "SCN-002 Windows simulation completed."
