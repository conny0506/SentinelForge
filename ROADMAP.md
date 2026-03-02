# Project Roadmap

## Phase 1 - Lab Foundation

- [ ] Create VM topology (Wazuh, Windows, Linux, Kali)
- [ ] Install Wazuh manager and dashboard
- [ ] Install and register Windows/Linux agents
- [ ] Enable Sysmon on Windows
- [ ] Validate telemetry flow from both endpoints

Exit criteria:
- Wazuh dashboard receives endpoint logs from Windows and Linux.

## Phase 2 - Scenario 001 (Initial Detection Baseline)

- [ ] Execute controlled suspicious script activity on Windows
- [ ] Execute controlled suspicious command chain on Linux
- [ ] Collect raw events and alert outputs
- [ ] Tune detection rules to reduce noise
- [ ] Document ATT&CK mapping and evidence

Exit criteria:
- Scenario 001 has working detections and hunting queries with evidence.

## Phase 3 - Detection Expansion

- [ ] Add credential access scenario
- [ ] Add persistence scenario
- [ ] Add lateral movement scenario
- [ ] Add exfiltration scenario
- [ ] Create at least 10 detections (Sigma + Wazuh)

Exit criteria:
- Five scenarios implemented with mapped detections.

## Phase 4 - Automation and Quality

- [ ] Add Python scripts to summarize alert counts
- [ ] Add rule test notes and false-positive analysis
- [ ] Add basic quality checks for file consistency

Exit criteria:
- Evidence generation and summarization are repeatable.

## Phase 5 - Reporting and CV Packaging

- [ ] Write final technical report
- [ ] Add architecture diagram
- [ ] Add ATT&CK coverage matrix
- [ ] Add concise project highlights for CV bullets

Exit criteria:
- Repository is publish-ready with clear outcomes and metrics.

## Suggested Timeline (4 Weeks)

1. Week 1: Phase 1
2. Week 2: Phase 2
3. Week 3: Phase 3
4. Week 4: Phase 4 + Phase 5
