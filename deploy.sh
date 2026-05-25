#!/bin/bash
set -euo pipefail

# Deploy ClipFlow AI site to public GitHub repo for TikTok app verification.
# Prerequisite: create empty PUBLIC repo https://github.com/new?name=clipflow-ai

SITE_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_URL="${1:-https://github.com/winners2006/clipflow-ai.git}"
TMP="$(mktemp -d)"

cleanup() { rm -rf "$TMP"; }
trap cleanup EXIT

cp -R "$SITE_DIR"/. "$TMP/"
cd "$TMP"

git init -b main
git add .
git commit -m "Deploy ClipFlow AI site for TikTok developer app"
git remote add origin "$REPO_URL"
git push -f origin main

cat <<EOF

Deployed to: $REPO_URL

Next steps (one time):
1. Open https://github.com/winners2006/clipflow-ai/settings/pages
2. Build and deployment → Source: Deploy from branch
3. Branch: main, Folder: / (root) → Save
4. Wait 1-2 minutes

Your TikTok URLs:
  Website:        https://winners2006.github.io/clipflow-ai/
  Privacy Policy: https://winners2006.github.io/clipflow-ai/privacy.html
  Terms:          https://winners2006.github.io/clipflow-ai/terms.html

TikTok domain verification:
  Developer Portal → App → URL properties → URL prefix verification
  Prefix: https://winners2006.github.io/clipflow-ai/
  Upload the signature file TikTok gives you into this folder and run deploy again.

EOF
