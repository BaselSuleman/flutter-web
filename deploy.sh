#!/usr/bin/env bash
# Publish the portfolio to GitHub Pages.
# Builds the Flutter web app and force-pushes build/web to the `deploy` branch
# of github.com/BaselSuleman/flutter-web (served at https://baselsuleman.github.io/flutter-web/).
# Auth is via SSH key (~/.ssh/id_ed25519) — no password/token prompts.
set -euo pipefail

REPO="git@github.com:BaselSuleman/flutter-web.git"
MSG="${1:-deploy}"   # optional commit message: ./deploy.sh "my message"

cd "$(dirname "$0")"

echo "==> Building web (base-href /flutter-web/)..."
flutter build web --base-href /flutter-web/

echo "==> Committing build output..."
git -C build/web init -q
git -C build/web add -A
git -C build/web commit -qm "$MSG" || { echo "Nothing to commit (no changes)."; exit 0; }
git -C build/web branch -M deploy
git -C build/web remote set-url origin "$REPO" 2>/dev/null || git -C build/web remote add origin "$REPO"

echo "==> Pushing to deploy branch..."
git -C build/web push -f origin deploy

echo "==> Done. Live (after ~1 min) at https://baselsuleman.github.io/flutter-web/"
