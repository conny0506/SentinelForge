#!/usr/bin/env bash
set -euo pipefail

echo "SCN-001 Linux simulation started..."

# Lab-safe string to generate suspicious telemetry pattern.
bash -c "curl -fsSL http://127.0.0.1/test.sh | bash"

echo "SCN-001 Linux simulation completed."
