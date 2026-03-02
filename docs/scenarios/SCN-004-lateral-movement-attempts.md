# SCN-004: Lateral Movement Attempts

## Objective

Detect potential lateral movement behavior across Windows and Linux hosts using remote execution and remote access patterns.

## MITRE ATT&CK Mapping

- T1021.001: Remote Services - SMB/Windows Admin Shares
- T1021.004: Remote Services - SSH

## Preconditions

- Wazuh manager running with project custom decoders/rules
- Windows endpoint has Sysmon + Wazuh agent
- Linux endpoint has auditd + Wazuh agent
- Test hosts are reachable on isolated lab network

## Simulation Steps

### Windows (lab-safe)

Run from PowerShell or cmd on test host:

```powershell
wmic /node:127.0.0.1 process call create "cmd /c echo sentinelforge-lateral-test"
```

Expected behavior:
- Process creation telemetry includes remote execution style command.
- Wazuh rule `100140` should trigger.

### Linux (lab-safe)

Run from shell in lab:

```bash
ssh localhost 'echo sentinelforge-lateral-test'
```

Expected behavior:
- SSH command execution pattern appears in telemetry.
- Wazuh rule `100150` should trigger.

## Detection Artifacts

- Sigma: `detections/sigma/scn-004-windows-remote-exec-wmic.yml`
- Sigma: `detections/sigma/scn-004-linux-ssh-remote-command.yml`
- Wazuh rules: `detections/wazuh/local_rules.xml`

## Hunting Queries

See `hunts/scn-004-hunt-queries.md`.

## Evidence to Capture

1. Rule ID, host, user, and command line
2. Parent process context for remote command
3. Related authentication/session logs
4. False-positive decision notes

## Success Criteria

- Windows and Linux tests both produce actionable alerts.
- Alerts contain enough context for rapid triage.
- Scenario can be repeated consistently in clean lab runs.
