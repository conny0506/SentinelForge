# SCN-001 Hunt Queries

Use these queries to triage and investigate suspicious scripted execution.

## Windows Hunting Ideas

1. PowerShell with encoded arguments:
   - filter process image = powershell.exe
   - command line contains `-EncodedCommand` or ` -enc `
2. Parent-child anomalies:
   - office app spawning PowerShell
   - script host spawning cmd/powershell unexpectedly

## Linux Hunting Ideas

1. Commands containing both `curl` and pipe to shell (`| bash`, `| sh`)
2. New or unusual outbound command fetch followed by immediate execution

## Triage Checklist

1. Identify user account and host.
2. Check parent process and full command line.
3. Verify if command belongs to known admin automation.
4. Search for repeated execution patterns across hosts.
5. Escalate if unknown source or suspicious external URL appears.
