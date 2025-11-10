#!/bin/bash
# Session Summary Update Script
# Automatically updates the session summary and pushes to GitHub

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
    exit 0
fi

# Stage changes
echo "✓ Staging changes..."
git add -A

# Create commit
echo "✓ Creating commit..."
git commit -m "Update session summary - $TIMESTAMP

Automated update via closing script

🤖 Generated with Claude Code (claude.ai/code)" || {
    echo "⚠ Nothing to commit (might be up to date)"
    exit 0
}

# Push to GitHub (if remote is configured)
if git remote get-url origin &> /dev/null; then
    echo "✓ Pushing to GitHub..."
    git push origin master || git push origin main || {
        echo "⚠ Push failed. You may need to set up the remote or authenticate."
        echo "  Run: gh auth login"
        echo "  Or manually set remote: git remote add origin <your-repo-url>"
        exit 1
    }
    echo "✓ Successfully pushed to GitHub!"
else
    echo "⚠ No remote repository configured."
    echo ""
    echo "To set up GitHub remote:"
    echo "1. Create repo on GitHub: https://github.com/new"
    echo "   Repository name: claude_is_a_beast"
    echo "2. Then run:"
    echo "   cd $REPO_DIR"
    echo "   git remote add origin https://github.com/YOUR_USERNAME/claude_is_a_beast.git"
    echo "   git push -u origin master"
    echo ""
    echo "✓ Changes committed locally (not pushed)"
fi

echo ""
echo "=========================================="
echo "Session summary updated successfully!"
echo "=========================================="
