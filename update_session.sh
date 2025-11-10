#!/bin/bash
# Session Summary Update Script
# Automatically updates the session summary and pushes to GitHub + Google Drive

set -e

REPO_DIR="/home/mtez/claude_is_a_beast"
SUMMARY_SOURCE="/home/mtez/session_summary.md"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

echo "=========================================="
echo "Updating Session Summary Repository"
echo "=========================================="
echo ""

# Navigate to repo
cd "$REPO_DIR"

# Copy latest session summary
if [ -f "$SUMMARY_SOURCE" ]; then
    echo "✓ Copying updated session_summary.md..."
    cp "$SUMMARY_SOURCE" "$REPO_DIR/session_summary.md"
else
    echo "⚠ Warning: $SUMMARY_SOURCE not found"
    echo "  Creating placeholder..."
    echo "# Session Summary\n\nNo summary file found. Update needed." > "$REPO_DIR/session_summary.md"
fi

# Check if there are changes
if git diff --quiet && git diff --cached --quiet; then
    echo "✓ No changes detected. Repository is up to date."
else
    # Stage changes
    echo "✓ Staging changes..."
    git add -A

    # Create commit
    echo "✓ Creating commit..."
    git commit -m "Update session summary - $TIMESTAMP

Automated update via closing script

🤖 Generated with Claude Code (claude.ai/code)" || {
        echo "⚠ Nothing to commit (might be up to date)"
    }
fi

# Push to GitHub (if remote is configured)
if git remote get-url origin &> /dev/null; then
    echo "✓ Pushing to GitHub..."
    git push origin master 2>/dev/null || git push origin main 2>/dev/null || {
        echo "⚠ Push failed. You may need to authenticate."
        echo "  Run: gh auth login"
        exit 1
    }
    echo "✓ Successfully pushed to GitHub!"
else
    echo "⚠ No remote repository configured."
    echo "  Run: bash /home/mtez/SETUP_GITHUB_AND_GDRIVE.sh"
    echo "✓ Changes committed locally (not pushed)"
fi

# Sync to Google Drive (if rclone is configured)
if command -v rclone &> /dev/null; then
    if rclone listremotes | grep -q "gdrive:"; then
        echo "✓ Syncing to Google Drive..."
        rclone copy "$SUMMARY_SOURCE" "gdrive:Claude Sessions/" 2>/dev/null && {
            echo "✓ Session summary synced to Google Drive!"
        } || {
            echo "⚠ Google Drive sync failed (you may need to reauth)"
        }
    else
        echo "⚠ Google Drive not configured."
        echo "  Run: bash /home/mtez/SETUP_GITHUB_AND_GDRIVE.sh"
    fi
fi

echo ""
echo "=========================================="
echo "Session summary updated successfully!"
echo "=========================================="
