#!/usr/bin/env bash
set -uo pipefail

if systemctl is-active --quiet mariadb; then
  echo "OK: MariaDB is running"
else
  echo "FAIL: MariaDB is down"
fi

if curl -fs --max-time 5 -o /dev/null http://localhost:8181; then
  echo "OK: web server is answering"
else
  echo "FAIL: web server is not answering"
fi

used=$(df --output=pcent / | tail -n 1 | tr -dc '0-9')

if [ "$used" -lt 80 ]; then
  echo "OK: disk is ${used}% full"
else
  echo "FAIL: disk is ${used}% full"
fi