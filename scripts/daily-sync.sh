#!/bin/bash
set -euo pipefail

# ============================================================================
# Daily Auto-Sync Script
# Commits and pushes all changes in your PM copilot repo once per day.
# ============================================================================

# CONFIGURE: Set your repo path
REPO_DIR="${PM_COPILOT_DIR:-$(cd "$(dirname "$0")/.." && pwd)}"
LOG_FILE="$REPO_DIR/scripts/daily-sync.log"
GIT="$(which git)"
DATE=$(date '+%Y-%m-%d %H:%M')

exec >> "$LOG_FILE" 2>&1
echo "=========================================="
echo "Daily sync started: $DATE"
echo "=========================================="

cd "$REPO_DIR"

# macOS notification helper (silent fail on Linux)
notify() {
    local title="$1" body="$2"
    osascript -e "display notification \"$body\" with title \"$title\"" 2>/dev/null || true
}

CHANGES=$($GIT status --porcelain)

if [ -z "$CHANGES" ]; then
    echo "No changes to commit. Skipping."
    echo ""
    exit 0
fi

MODIFIED_FILES=$($GIT status --porcelain | grep '^ M\| M ' | sed 's/^...//' || true)
NEW_FILES=$($GIT status --porcelain | grep '^??' | sed 's/^?? //' || true)
DELETED_FILES=$($GIT status --porcelain | grep '^ D\| D ' | sed 's/^...//' || true)

MODIFIED=$(echo "$MODIFIED_FILES" | grep -c . || true)
NEW=$(echo "$NEW_FILES" | grep -c . || true)
DELETED=$(echo "$DELETED_FILES" | grep -c . || true)

echo "Changes detected: ${MODIFIED} modified, ${NEW} new, ${DELETED} deleted"
echo ""

SUMMARY="${MODIFIED} modified, ${NEW} new, ${DELETED} deleted files"

$GIT add -A
$GIT commit -m "Daily auto-sync: $(date '+%Y-%m-%d')" \
    -m "$SUMMARY" \
    -m "$(echo '---'; \
         [ "$MODIFIED" -gt 0 ] && echo "Modified:" && echo "$MODIFIED_FILES" | sed 's/^/  /'; \
         [ "$NEW" -gt 0 ] && echo "New:" && echo "$NEW_FILES" | sed 's/^/  /'; \
         [ "$DELETED" -gt 0 ] && echo "Deleted:" && echo "$DELETED_FILES" | sed 's/^/  /')"

echo "Pushing to origin/main..."
if $GIT push origin main; then
    echo "Sync complete."
    notify "PM Copilot Synced" "$SUMMARY"
else
    echo "Push failed."
    notify "PM Copilot Sync Failed" "Commit saved locally. Push failed — check network."
fi
echo ""
