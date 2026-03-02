# SCN-004 Hunt Queries

## Windows Hunting Ideas

1. Search process creation events where image is `wmic.exe` and command line contains `/node:` + `process call create`.
2. Pivot to parent process and same user session for preceding discovery activity.
3. Correlate with nearby remote logon events for same endpoint/user.

## Linux Hunting Ideas

1. Search command lines containing `ssh` with inline remote command (quoted command part).
2. Filter repeated SSH command execution to multiple hosts in short time windows.
3. Correlate with new host key acceptance and authentication events.

## Triage Checklist

1. Verify if command belongs to approved remote admin task.
2. Validate source user, source host, and target host context.
3. Check for sequence: discovery -> remote exec -> persistence.
4. Escalate unknown or large-scale lateral behavior.
