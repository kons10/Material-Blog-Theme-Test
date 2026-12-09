#!/usr/bin/env bash
set -Eeuo pipefail

OWNER="${GITHUB_OWNER:-kons10}"
REPO="${GITHUB_REPO:-material-blog-theme-test}"
VISIBILITY="${GITHUB_VISIBILITY:-public}"
ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"

command -v gh >/dev/null 2>&1 || {
  echo "error: GitHub CLI (gh) が必要です。" >&2
  exit 1
}
gh auth status >/dev/null 2>&1 || {
  echo "error: gh auth login で GitHub にログインしてください。" >&2
  exit 1
}

cd "$ROOT_DIR"

if gh repo view "$OWNER/$REPO" >/dev/null 2>&1; then
  echo "error: https://github.com/$OWNER/$REPO は既に存在します。" >&2
  echo "既存リポジトリを上書きしないため、作成を中止しました。" >&2
  exit 1
fi

if [ ! -d .git ]; then
  git init
  git branch -M main
fi

if git remote get-url origin >/dev/null 2>&1; then
  echo "error: origin remote が既に設定されています。内容を確認してから手動で作成してください。" >&2
  exit 1
fi

git add .
if ! git diff --cached --quiet; then
  git commit -m "chore: initialize theme test site"
fi

gh repo create "$OWNER/$REPO" "--$VISIBILITY" --source=. --remote=origin
git push -u origin main
printf '\nCreated: https://github.com/%s/%s\n' "$OWNER" "$REPO"
