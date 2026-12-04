#!/usr/bin/env bash
# Build the Zensical site and publish it to GitHub Pages (gh-pages branch).
#
# One-time setup: GitHub repo Settings → Pages → Source: "Deploy from a
# branch" → branch "gh-pages" → folder "/ (root)" → Save.
#
# Usage: ./deploy.sh
set -euo pipefail
cd "$(dirname "$0")"
export PATH="$HOME/.local/bin:$PATH"

echo "==> Building site"
uv run zensical build --clean

# Prevent Jekyll from processing the published output
touch site/.nojekyll

echo "==> Publishing to GitHub Pages (gh-pages branch)"
# Commit the contents of site/ as the gh-pages branch, without touching the
# working tree: build a throwaway index, write a tree, create an orphan
# commit, and force-push it to origin/gh-pages.
index_file="$(mktemp)"
export GIT_INDEX_FILE="$index_file"
trap 'rm -f "$index_file"' EXIT
git read-tree --empty
git add -f site
tree=$(git write-tree)
# Use the site/ subtree as the commit's root tree, so the built files sit at
# the branch root (GitHub Pages serves the branch root, not site/).
site_tree=$(git rev-parse "$tree:site")
commit=$(git commit-tree "$site_tree" -m "Deploy $(date -u '+%Y-%m-%d %H:%M:%S UTC')")
git push --force origin "$commit:refs/heads/gh-pages"

echo "==> Published: https://raulikeda.github.io/BookMaterial/"
