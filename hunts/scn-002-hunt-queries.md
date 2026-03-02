# SCN-002 Hunt Queries

## Windows Hunting Ideas

1. Search process command lines containing `cmdkey /list` or `vaultcmd /list`.
2. Pivot on same user and host for follow-on suspicious commands.
3. Review parent process for interactive shell vs automation agent.

## Linux Hunting Ideas

1. Search audit events touching `/etc/shadow`.
2. Filter execution commands containing `cat`, `grep`, `cp`, `head`, `tail`, `awk`, `sed`.
3. Correlate with `sudo` authentication events from same user/session.

## Triage Checklist

1. Confirm user role and expected privileges.
2. Validate whether the command was approved maintenance activity.
3. Check if activity repeats across multiple endpoints.
4. Escalate if source user/process is unknown or anomalous.
