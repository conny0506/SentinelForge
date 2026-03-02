#!/usr/bin/env bash
set -euo pipefail

echo "SCN-003 Linux simulation started..."

echo '@reboot /usr/bin/echo "sentinelforge-persist-test"' > /tmp/lab_cron_job
crontab /tmp/lab_cron_job
rm -f /tmp/lab_cron_job

echo "SCN-003 Linux simulation completed."
