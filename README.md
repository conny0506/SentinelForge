# SentinelForge: Detection Engineering + Threat Hunting Lab

Blue-team focused cybersecurity project for CV/portfolio.

Project name: **SentinelForge**

## Project Goal

Build a reproducible lab with **Wazuh + Windows + Linux** and produce practical detection content:

- attack simulation steps
- detection rules (Sigma + Wazuh)
- threat hunting queries
- measurable detection outcomes

## Scope

This is a medium-sized project with both engineering and security analysis work:

1. Build lab architecture (Wazuh manager + agents + attacker host).
2. Simulate attack techniques in a controlled environment.
3. Develop detections and reduce false positives.
4. Map detections to MITRE ATT&CK.
5. Deliver technical report and evidence artifacts.

## Architecture

- `Wazuh Server`: Ubuntu VM (manager + indexer + dashboard)
- `Windows Endpoint`: Sysmon + Wazuh Agent
- `Linux Endpoint`: auditd/journald + Wazuh Agent
- `Attacker VM`: Kali Linux (for controlled simulations)

See full details in [`docs/architecture.md`](docs/architecture.md).

## Attack Scenarios

Initial planned scenarios:

1. Suspicious script execution (Windows + Linux)
2. Credential access attempts (Windows + Linux)
3. Persistence mechanisms (Windows + Linux)
4. Lateral movement attempts (Windows + Linux)
5. Data exfiltration behavior

Scenario specs live under [`docs/scenarios`](docs/scenarios).

## Repository Structure

```text
.
|-- automation/               # Python helper scripts
|-- configs/                  # Wazuh agent, Sysmon, auditd templates
|-- datasets/                 # Sample sanitized logs and evidence
|-- detections/
|   |-- sigma/                # Sigma rules
|   `-- wazuh/                # Wazuh custom rules/decoders
|-- docs/
|   |-- scenarios/            # Scenario design and mapping
|   |-- architecture.md       # Lab architecture
|   `-- setup-wazuh.md        # Setup notes
|-- hunts/                    # Threat hunting queries/playbooks
|-- reports/                  # Final report and templates
`-- simulations/              # Controlled simulation scripts
```

## Tech Stack

- SIEM/XDR: Wazuh
- Platforms: Windows + Linux
- Detection format: Sigma (YAML), Wazuh rules (XML)
- Scripting: Python, PowerShell, Bash
- Telemetry: Sysmon, Windows Event Logs, auditd/journald

## Success Criteria

- At least **5 attack scenarios** documented and executed.
- At least **10 detection rules** with ATT&CK mapping.
- False positive notes for each rule.
- Reproducible setup docs and final report.

## Quick Start

1. Read [`docs/architecture.md`](docs/architecture.md).
2. Set up Wazuh and agents from [`docs/setup-wazuh.md`](docs/setup-wazuh.md).
3. Run Scenario 001 from [`docs/scenarios/SCN-001-suspicious-script-execution.md`](docs/scenarios/SCN-001-suspicious-script-execution.md).
4. Run Scenario 002 from [`docs/scenarios/SCN-002-credential-access-attempts.md`](docs/scenarios/SCN-002-credential-access-attempts.md).
5. Run Scenario 003 from [`docs/scenarios/SCN-003-persistence-mechanisms.md`](docs/scenarios/SCN-003-persistence-mechanisms.md).
6. Run Scenario 004 from [`docs/scenarios/SCN-004-lateral-movement-attempts.md`](docs/scenarios/SCN-004-lateral-movement-attempts.md).
7. Validate detections under `detections/`.

## Disclaimer

All simulations are for legal, isolated lab environments only.
