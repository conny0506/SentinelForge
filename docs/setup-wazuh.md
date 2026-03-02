# Wazuh Setup Notes

## 1. Install Wazuh Server

Follow official Wazuh installation docs for your target Ubuntu version.

Minimum checks after install:

- Manager service running
- Indexer reachable
- Dashboard login works

## 2. Deploy Project Configurations on Wazuh Server

Copy project detection files into manager paths:

1. `detections/wazuh/local_decoders.xml` -> `/var/ossec/etc/decoders/local_decoder.xml`
2. `detections/wazuh/local_rules.xml` -> `/var/ossec/etc/rules/local_rules.xml`

Then validate and restart:

```bash
sudo /var/ossec/bin/wazuh-logtest -t
sudo systemctl restart wazuh-manager
sudo systemctl status wazuh-manager --no-pager
```

## 3. Register Agents

Install and enroll:

- Windows agent on Windows endpoint
- Linux agent on Linux endpoint

Validate in dashboard that both agents are active.

## 4. Apply Agent Config Templates

Use project templates:

- `configs/wazuh/agents/windows-agent_ossec.conf`
- `configs/wazuh/agents/linux-agent_ossec.conf`

Replace `WAZUH_MANAGER_IP` with manager address, then restart each agent service.

## 5. Windows Telemetry

- Install Sysmon.
- Apply `configs/windows/sysmon/sysmon-config-minimal.xml` (or your hardened variant).
- Confirm events are visible through Wazuh.

## 6. Linux Telemetry

- Install and enable auditd.
- Apply `configs/linux/auditd/cyber-lab.rules` to audit rules directory and reload auditd.
- Confirm process execution logs are visible through Wazuh.

## 7. Baseline Validation

Run harmless commands on each endpoint and verify:

1. Events appear in Wazuh.
2. Hostname and user fields are correct.
3. Timestamps are synchronized (NTP/timezone check).
