#!/usr/bin/env bash
# Builds the site and uploads it to the server as a new release, then points
# "current" at it. Nginx serves whatever "current" points to.
#
# Server layout:
#   /var/www/xenoshoots-photography/releases/<date>-<commit>/   one folder per deploy
#   /var/www/xenoshoots-photography/current -> releases/...     the live release

set -euo pipefail

SERVER="xeno-vps"
SITE_DIR="/var/www/xenoshoots-photography"
KEEP_RELEASES=5

# Run from the project root, wherever the script is called from
cd "$(dirname "$0")/.."

# 1. Only deploy what's on GitHub's main branch, which CI has checked
if [[ "$(git branch --show-current)" != "main" ]]; then
  echo "Deploy from the main branch only." >&2
  exit 1
fi
if [[ -n "$(git status --porcelain)" ]]; then
  echo "You have uncommitted changes. Commit or stash them first." >&2
  exit 1
fi
git fetch --quiet origin
if [[ "$(git rev-parse HEAD)" != "$(git rev-parse origin/main)" ]]; then
  echo "Your main isn't the same as GitHub's. Run git pull first." >&2
  exit 1
fi

# 2. Build
npm run build

# 3. Upload into a new release folder
RELEASE="$(date +%Y-%m-%d-%H%M%S)-$(git rev-parse --short HEAD)"
echo "Uploading release $RELEASE..."
rsync -az out/ "$SERVER:$SITE_DIR/releases/$RELEASE/"

# 4. Point "current" at the new release, in one atomic step
ssh "$SERVER" "cd '$SITE_DIR' && ln -sfn 'releases/$RELEASE' current.new && mv -T current.new current"

# 5. Keep only the newest releases
ssh "$SERVER" "cd '$SITE_DIR/releases' && ls -1 | sort | head -n -$KEEP_RELEASES | xargs -r rm -rf --"

echo "Deployed $RELEASE"