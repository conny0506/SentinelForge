# SCN-003: Persistence Mechanisms

## Objective

Detect persistence attempts on Windows and Linux through common startup execution points.

## MITRE ATT&CK Mapping

- T1547.001: Registry Run Keys / Startup Folder
- T1053.003: Scheduled Task/Job - Cron

## Preconditions

- Wazuh manager running with project custom rules
- Windows endpoint has Sysmon + Wazuh agent
- Linux endpoint has auditd + Wazuh agent

## Simulation Steps

### Windows (lab-safe)

Run from PowerShell as test user:

```powershell
$startup = "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Startup"
New-Item -Path $startup -Name "lab-startup-test.cmd" -ItemType File -Force
```

Expected behavior:
- File create event under Startup folder is collected.
- Wazuh rule `100130` should trigger.

### Linux (lab-safe)

Run from shell:

```bash
echo '@reboot /usr/bin/echo "lab-persist-test"' > /tmp/lab_cron_job
crontab /tmp/lab_cron_job
```

Expected behavior:
- Cron modification command appears in telemetry.
- Wazuh rule `100131` should trigger.

## Detection Artifacts

- Sigma: `detections/sigma/scn-003-windows-startup-folder-persistence.yml`
- Sigma: `detections/sigma/scn-003-linux-cron-persistence.yml`
- Wazuh rules: `detections/wazuh/local_rules.xml`

## Hunting Queries

See `hunts/scn-003-hunt-queries.md`.

## Evidence to Capture

1. Wazuh alert details with rule ids
2. Host, user, and command/file context
3. Event source log and timestamp
4. Tuning notes for expected administrative activity

## Success Criteria

- Both Windows and Linux persistence tests generate detections.
- Alerts include enough context for analyst triage.
- Scenario is reproducible on clean lab rebuild.
