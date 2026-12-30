#!/usr/bin/env bash
# Writes tvqa.json: build number and official download link of tvQuickActions (direct, stable).
set -euo pipefail
curl -fsS --retry 3 --max-time 30 https://auth.tvqa.app/v2/app/releases |
  jq -e --arg month "$(date -u +%Y-%m)" '.direct.stable
    | if (.versionCode | type) == "number" and .versionCode > 0 then . else error("no version code") end
    | {versionCode: (.versionCode | tostring), versionName, url: "https://auth.tvqa.app/download", month: $month}' > new.json
mv new.json tvqa.json
