#!/usr/bin/env bash
set -euo pipefail

THEME_REPO="https://github.com/ams-www/material-blog-theme.git"
THEME_BRANCH="${THEME_BRANCH:-feature/head-refactor-20261209}"
THEME_DIR="themes/material-blog-theme"

echo "=== Hugo version check ==="
hugo version

echo "=== Fetching theme: ${THEME_BRANCH} ==="
rm -rf "${THEME_DIR}"
git clone --depth 1 --branch "${THEME_BRANCH}" "${THEME_REPO}" "${THEME_DIR}"

echo "=== Running build for Cloudflare Pages ==="
if [ -n "${CF_PAGES_URL:-}" ]; then
  hugo --gc --minify --baseURL "${CF_PAGES_URL}"
else
  hugo --gc --minify
fi
