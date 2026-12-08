#!/usr/bin/env bash
# Copies the published data files to Cloudflare R2 (bucket motorcoachnav-data, served at
# https://data.motorcoachnav.com/), where the iPhone app downloads them from (Josh's choice, Dec 7, 2026: off GitHub
# before launch). GitHub's main branch keeps getting the same files, for older builds and as the app's backup.
# Usage: ci/cloudflare-upload.sh <folder with the published files>
# Needs the secrets R2_ACCOUNT_ID, R2_ACCESS_KEY_ID, R2_SECRET_ACCESS_KEY (an R2 "Object Read & Write" token).
# Anything that goes wrong is written to $DATA_FALLBACKS, so the run turns red, and never stops the job: the GitHub
# copy is already published.
set -uo pipefail
dir="$1"
bucket="motorcoachnav-data"
site="https://data.motorcoachnav.com"
problem() { echo "::error title=Cloudflare::$1"; echo "Cloudflare: $1" >> "${DATA_FALLBACKS:-/dev/null}"; }

if [ -z "${R2_ACCOUNT_ID:-}" ] || [ -z "${R2_ACCESS_KEY_ID:-}" ] || [ -z "${R2_SECRET_ACCESS_KEY:-}" ]; then
  problem "the R2_ACCOUNT_ID, R2_ACCESS_KEY_ID or R2_SECRET_ACCESS_KEY secret is missing, so nothing was copied"
  exit 0
fi
export AWS_ACCESS_KEY_ID="$R2_ACCESS_KEY_ID" AWS_SECRET_ACCESS_KEY="$R2_SECRET_ACCESS_KEY" AWS_DEFAULT_REGION=auto
# Only the checksums R2 needs (newer AWS command lines send more by default).
export AWS_REQUEST_CHECKSUM_CALCULATION=when_required AWS_RESPONSE_CHECKSUM_VALIDATION=when_required
# One piece per file, never multipart: R2's tag is then the file's MD5, so a file republished byte for byte keeps
# its tag and phones checking with If-None-Match skip it (a multipart upload gets a new tag every time).
aws configure set default.s3.multipart_threshold 1GB
endpoint="https://${R2_ACCOUNT_ID}.r2.cloudflarestorage.com"

# The JSON files the app reads; history.json is the builder's own record and stays on the data branch. Nothing is
# deleted from the bucket: a file the app stops reading does no harm.
if ! aws s3 sync "$dir" "s3://$bucket" --endpoint-url "$endpoint" --only-show-errors --no-progress \
     --exclude "*" --include "*.json" --exclude ".git/*" --exclude "history.json" \
     --content-type "application/json" --cache-control "no-cache"; then
  problem "copying the files to the bucket failed (phones fall back on GitHub)"
  exit 0
fi
echo "Copied $(cd "$dir" && find . -name '*.json' -not -path './.git/*' -not -name history.json | wc -l) files to Cloudflare"

# Check phones can read it: the state list comes back, the same as published, and asking again with its tag says
# unchanged (304), so phones don't download unchanged files again.
headers=$(mktemp); body=$(mktemp)
status=$(curl -sS -o "$body" -D "$headers" -w '%{http_code}' --compressed "$site/states/index.json?check=$RANDOM" || echo 0)
if [ "$status" != "200" ] || ! cmp -s "$body" "$dir/states/index.json"; then
  problem "$site/states/index.json answered $status or differs from what was published"
  exit 0
fi
tag=$(grep -i '^etag:' "$headers" | head -1 | cut -d' ' -f2- | tr -d '\r')
again=$(curl -sS -o /dev/null -w '%{http_code}' --compressed -H "If-None-Match: $tag" "$site/states/index.json" || echo 0)
if [ "$again" != "304" ]; then
  echo "::warning title=Cloudflare::Asking again with the file's tag ($tag) answered $again, not 304: phones would download unchanged files again"
fi
echo "::notice title=Cloudflare::The data files are on $site (encoding: $(grep -i '^content-encoding:' "$headers" | cut -d' ' -f2- | tr -d '\r' || true))"
