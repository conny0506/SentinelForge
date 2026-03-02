# SCN-002: Credential Access Attempts

## Objective

Detect credential access behavior on Windows and Linux with low-noise, analyst-friendly alerts.

## MITRE ATT&CK Mapping

- T1555: Credentials from Password Stores
- T1003.008: OS Credential Dumping - `/etc/shadow`

## Preconditions

- Wazuh manager running with custom `local_rules.xml`
- Windows endpoint has Sysmon + Wazuh agent
- Linux endpoint has auditd + Wazuh agent

## Simulation Steps

### Windows (lab-safe)

Run from an elevated command prompt or PowerShell:

```powershell
cmdkey /list
vaultcmd /list
```

Expected behavior:
- Process creation telemetry includes credential store discovery commands.
- Wazuh rule `100110` should trigger.

### Linux (lab-safe)

Run from terminal as a controlled test account:

```bash
sudo cat /etc/shadow | head -n 1 > /tmp/shadow_head.txt
```

Expected behavior:
- Access attempt to `/etc/shadow` appears in audit logs.
- Wazuh rule `100120` should trigger.

## Detection Artifacts

- Sigma: `detections/sigma/scn-002-windows-credential-store-discovery.yml`
- Sigma: `detections/sigma/scn-002-linux-shadow-access.yml`
- Wazuh rules: `detections/wazuh/local_rules.xml`

## Hunting Queries

See `hunts/scn-002-hunt-queries.md`.

## Evidence to Capture

1. Alert details with rule id and host
2. Command line and user context
3. Event timestamp and source log
4. False-positive validation notes

## Success Criteria

- Rules trigger for both Windows and Linux tests.
- Alerts contain enough context for triage.
- Re-running tests reproduces same detections.
