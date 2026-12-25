#!/usr/bin/env bash
# Run the site playbook twice. The second run must report changed=0 for
# every host - that is the idempotency proof for the README screenshot.
set -euo pipefail
cd "$(dirname "$0")/.."

echo "=== First run ==="
ansible-playbook playbooks/site.yml

echo
echo "=== Second run (must show changed=0) ==="
output="$(ansible-playbook playbooks/site.yml)"
echo "$output"

if echo "$output" | grep -E 'changed=[1-9]' >/dev/null; then
  echo "FAIL: second run still made changes - not idempotent yet."
  exit 1
fi
echo "PASS: second run made no changes. Idempotent."
