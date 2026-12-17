#!/bin/bash
set -euo pipefail
: "${REPO:?}"
: "${GITHUB_PAT:?}"

token=$(curl -fsSL -X POST \
  -H "Authorization: Bearer $GITHUB_PAT" \
  -H "Accept: application/vnd.github+json" \
  "https://api.github.com/repos/$REPO/actions/runners/registration-token" | jq -r .token)

cd /home/runner
# The container filesystem survives restarts (reboot, docker restart), so a
# previous registration's local config is still here and config.sh would
# refuse with "already configured". Drop it; --replace handles the GitHub side.
# Newer runner versions rename these (e.g. .runner -> .runner_migrated), so glob.
rm -f .runner .runner_* .credentials .credentials_*

./config.sh --unattended --replace \
  --url "https://github.com/$REPO" \
  --token "$token" \
  --name "${RUNNER_NAME:-resume-builder}" \
  --labels resume

exec ./run.sh
