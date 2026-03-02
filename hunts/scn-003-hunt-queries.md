# SCN-003 Hunt Queries

## Windows Hunting Ideas

1. Search file create events where path contains `Start Menu\Programs\Startup`.
2. Filter suspicious script extensions: `.cmd`, `.bat`, `.ps1`, `.vbs`, `.js`.
3. Pivot by same user to see preceding process tree.

## Linux Hunting Ideas

1. Search commands containing `crontab` and `@reboot`.
2. Review writes to `/etc/cron.d`, `/etc/cron.daily`, and user crontab entries.
3. Correlate with recent shell sessions and privilege changes.

## Triage Checklist

1. Confirm if entry belongs to approved automation.
2. Validate parent process and command issuer.
3. Check for repeated or multi-host persistence pattern.
4. Escalate unknown persistence registrations.
