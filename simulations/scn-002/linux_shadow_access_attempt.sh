#!/usr/bin/env bash
set -euo pipefail

echo "SCN-002 Linux simulation started..."

# Lab-safe credential access pattern.
sudo cat /etc/shadow | head -n 1 > /tmp/shadow_head.txt

echo "SCN-002 Linux simulation completed."
