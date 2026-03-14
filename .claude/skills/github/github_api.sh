#!/bin/bash
# GitHub API CLI Helper
# Usage: github_api.sh <METHOD> <endpoint> [json_data]

ENV_FILE="C:/Users/Administrator/Desktop/0314/.env"

# Load token
if [ -f "$ENV_FILE" ]; then
    export GITHUB_TOKEN=$(grep GITHUB_TOKEN "$ENV_FILE" | cut -d= -f2 | tr -d '\r')
fi

if [ -z "$GITHUB_TOKEN" ]; then
    echo "ERROR: GITHUB_TOKEN not found in $ENV_FILE" >&2
    exit 1
fi

METHOD=${1:-GET}
ENDPOINT=${2:-/user}
DATA=${3:-}

BASE_URL="https://api.github.com"

HEADERS=(
    -H "Authorization: Bearer $GITHUB_TOKEN"
    -H "Accept: application/vnd.github+json"
    -H "X-GitHub-Api-Version: 2022-11-28"
)

if [ -n "$DATA" ]; then
    curl -s -X "$METHOD" "${HEADERS[@]}" -H "Content-Type: application/json" \
         -d "$DATA" "${BASE_URL}${ENDPOINT}"
else
    curl -s -X "$METHOD" "${HEADERS[@]}" "${BASE_URL}${ENDPOINT}"
fi
