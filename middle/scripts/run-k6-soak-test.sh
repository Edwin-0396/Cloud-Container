#!/usr/bin/env bash
set -euo pipefail

: "${SERVICE_ENDPOINT:?SERVICE_ENDPOINT must be set to the load balancer URL, e.g. http://xxx.elb.amazonaws.com}"

if ! command -v k6 >/dev/null 2>&1; then
  echo "k6 is not installed. Install from https://k6.io/docs/getting-started/installation/" >&2
  exit 1
fi

SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)

echo "Running soak test against ${SERVICE_ENDPOINT}"
k6 run --tag testtype=soak --tag service=httpd-demo --env SERVICE_ENDPOINT="${SERVICE_ENDPOINT}" "${SCRIPT_DIR}/k6-soak-test.js"
