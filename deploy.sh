#!/bin/bash
# Deploy the latest commit of toolforge-repos/wikisource to https://wikisource.toolforge.org/
# Run as the tool account:  become wikisource  →  ~/public_html/deploy.sh
set -euo pipefail

DIR="$HOME/public_html"
REPO="https://gitlab.wikimedia.org/toolforge-repos/wikisource.git"

cd "$DIR"
if [ "$(git remote get-url origin 2>/dev/null)" != "$REPO" ]; then
  echo "Warning: $DIR is a clone of '$(git remote get-url origin 2>/dev/null || echo none)', not $REPO" >&2
  exit 1
fi

echo "Before: $(git log -1 --oneline)"
git fetch --quiet origin
BRANCH="$(git symbolic-ref --short HEAD)"
git reset --hard --quiet "origin/$BRANCH"   # server copy always matches the repo exactly
echo "After:  $(git log -1 --oneline)"

if ls "$DIR"/index.php >/dev/null 2>&1; then
  echo "Warning: index.php exists and is served instead of index.html" >&2
fi

if ! toolforge webservice status 2>/dev/null | grep -qi running; then
  echo "Webservice not running – starting it"
  toolforge webservice php8.2 start
fi

sleep 2
echo -n "Served page: "
curl -s https://wikisource.toolforge.org/ | grep -o '<title>[^<]*</title>' || echo "(could not read)"
