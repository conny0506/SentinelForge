#!/usr/bin/env bash
set -euo pipefail

echo "SCN-004 Linux simulation started..."

ssh localhost 'echo sentinelforge-lateral-test'

echo "SCN-004 Linux simulation completed."
