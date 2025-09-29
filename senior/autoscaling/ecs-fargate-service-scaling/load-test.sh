#!/usr/bin/env bash
set -euo pipefail

: "${LOAD_BALANCER_DNS:?Set LOAD_BALANCER_DNS to the Application Load Balancer DNS name}"

if ! command -v hey >/dev/null 2>&1; then
  echo "Install hey (https://github.com/rakyll/hey) for lightweight HTTP load testing" >&2
  exit 1
fi

echo "Generating load against http://${LOAD_BALANCER_DNS}"
hey -z 5m -c 50 "http://${LOAD_BALANCER_DNS}"
