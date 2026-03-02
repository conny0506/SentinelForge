#!/usr/bin/env python3
"""
Summarize Wazuh alert counts by rule id and agent name.

Usage:
  python automation/alert_summary.py datasets/alerts_sample.jsonl
"""

from __future__ import annotations

import json
import sys
from collections import Counter


def load_alerts(path: str) -> list[dict]:
    alerts = []
    with open(path, "r", encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            alerts.append(json.loads(line))
    return alerts


def summarize(alerts: list[dict]) -> tuple[Counter, Counter]:
    by_rule = Counter()
    by_agent = Counter()
    for alert in alerts:
        rule_id = str(alert.get("rule", {}).get("id", "unknown"))
        agent = alert.get("agent", {}).get("name", "unknown")
        by_rule[rule_id] += 1
        by_agent[agent] += 1
    return by_rule, by_agent


def main() -> int:
    if len(sys.argv) != 2:
        print("Usage: python automation/alert_summary.py <alerts.jsonl>")
        return 1

    path = sys.argv[1]
    alerts = load_alerts(path)
    by_rule, by_agent = summarize(alerts)

    print("Alerts by rule id:")
    for rule_id, count in by_rule.most_common():
        print(f"  {rule_id}: {count}")

    print("\nAlerts by agent:")
    for agent, count in by_agent.most_common():
        print(f"  {agent}: {count}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
