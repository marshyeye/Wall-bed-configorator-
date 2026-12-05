#!/usr/bin/env bash
# Copies README.md and log.txt (and any extra files you list) into the
# GitHub repo, commits, and pushes. Run it from the folder holding the files.
#
# Usage:  bash push_to_github.sh
#         bash push_to_github.sh extra_file.html another_file.png

set -euo pipefail

REPO_URL="https://github.com/marshyeye/Wall-bed-configorator-.git"
SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORK_DIR="$(mktemp -d)"
FILES=("README.md" "log.txt" "$@")

trap 'rm -rf "$WORK_DIR"' EXIT

echo "Cloning repo..."
git clone "$REPO_URL" "$WORK_DIR/repo"

for f in "${FILES[@]}"; do
  if [ -f "$SRC_DIR/$f" ]; then
    cp "$SRC_DIR/$f" "$WORK_DIR/repo/"
    echo "Copied $f"
  else
    echo "Skipped $f (not found in $SRC_DIR)"
  fi
done

cd "$WORK_DIR/repo"
git add -A

if git diff --cached --quiet; then
  echo "No changes to push."
  exit 0
fi

git commit -m "Update project files ($(date +%Y-%m-%d))"
git push origin main
echo "Done. Changes are backed up on GitHub."
