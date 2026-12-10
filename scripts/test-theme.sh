#!/usr/bin/env bash
set -Eeuo pipefail

# Build the test site against a selected material-blog-theme branch.
ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
THEME_REPO="${THEME_REPO:-https://github.com/ams-www/material-blog-theme.git}"
THEME_BRANCH="${1:-${THEME_BRANCH:-main}}"
THEME_NAME="material-blog-theme"
TMP_DIR="$(mktemp -d "${TMPDIR:-/tmp}/material-blog-theme-test.XXXXXX")"

cleanup() {
  rm -rf "$TMP_DIR"
}
trap cleanup EXIT

die() {
  printf 'error: %s\n' "$*" >&2
  exit 1
}

command -v git >/dev/null 2>&1 || die "git not found."
command -v hugo >/dev/null 2>&1 || die "hugo not found. Please install Hugo Extended."

printf '%s\n' "== Hugo version =="
hugo version

mkdir -p "$TMP_DIR/themes"
printf '\n%s\n' "== Clone theme: ${THEME_BRANCH} =="
git clone --depth 1 --single-branch --branch "$THEME_BRANCH" \
  "$THEME_REPO" "$TMP_DIR/themes/$THEME_NAME"

printf '\n%s\n' "== Build test site =="
hugo \
  --source "$ROOT_DIR" \
  --themesDir "$TMP_DIR/themes" \
  --destination "$TMP_DIR/public" \
  --environment production \
  --cleanDestinationDir

printf '\n%s\n' "== Verify generated files =="
test -s "$TMP_DIR/public/index.html" || die "The home page was not generated."
test -s "$TMP_DIR/public/post/test-post/index.html" || {
  # Permalink style may vary; verify at least one generated HTML page.
  find "$TMP_DIR/public" -type f -name '*.html' -print -quit | grep -q . \
    || die "No HTML was generated."
}

printf '\n%s\n' "Build succeeded for ${THEME_NAME}@${THEME_BRANCH}."
