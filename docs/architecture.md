# Lab Architecture

## Components

1. Wazuh Server (Ubuntu)
2. Windows Endpoint (Wazuh Agent + Sysmon)
3. Linux Endpoint (Wazuh Agent + auditd)
4. Attacker VM (Kali)

## Logical Topology

```text
Kali (Attacker) ----\
                      \
Windows Endpoint -------> Wazuh Server (Manager/Indexer/Dashboard)
                      /
Linux Endpoint -------/
```

## Network Notes

- Keep all machines in an isolated virtual network.
- Allow endpoint-to-Wazuh communication ports.
- Disable exposure to public internet where possible.

## Logging Plan

- Windows:
  - Sysmon process creation
  - PowerShell logs
  - Security logs
- Linux:
  - auditd process execution
  - auth logs
  - shell history (for local testing context)

## Security and Safety

- Use test accounts only.
- Do not run simulations on production systems.
- Keep payloads non-destructive and lab-safe.
