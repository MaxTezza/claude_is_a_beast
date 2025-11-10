# GitHub Setup Instructions

## Create the Repository on GitHub

### Option 1: Using GitHub Website (Easiest)

1. **Go to:** https://github.com/new

2. **Repository settings:**
   - **Repository name:** `claude_is_a_beast`
   - **Description:** "Session summaries and documentation from AI collaboration (Claude Code + Gemini)"
   - **Visibility:** Public (or Private if you prefer)
   - **DO NOT** initialize with README (we already have one)
   - **DO NOT** add .gitignore
   - **DO NOT** add license

3. **Click:** "Create repository"

4. **Copy the repository URL** - it will look like:
   ```
   https://github.com/YOUR_USERNAME/claude_is_a_beast.git
   ```

5. **In your terminal, run these commands:**
   ```bash
   cd /home/mtez/claude_is_a_beast
   git remote add origin https://github.com/YOUR_USERNAME/claude_is_a_beast.git
   git push -u origin master
   ```

6. **Done!** Your repository is now on GitHub.

---

### Option 2: Using GitHub CLI (If Installed)

If you have `gh` CLI installed:

```bash
cd /home/mtez/claude_is_a_beast

# Login to GitHub (if not already)
gh auth login

# Create repo
gh repo create claude_is_a_beast --public --source=. --remote=origin --push

# Done!
```

---

## Verify Setup

After setting up, verify with:

```bash
cd /home/mtez/claude_is_a_beast
git remote -v
```

You should see:
```
origin  https://github.com/YOUR_USERNAME/claude_is_a_beast.git (fetch)
origin  https://github.com/YOUR_USERNAME/claude_is_a_beast.git (push)
```

---

## Using the Closing Script

### At the End of Each Session:

```bash
bash /home/mtez/close_session.sh
```

This will:
- ✅ Add timestamp to session summary
- ✅ Update the repository with latest changes
- ✅ Commit changes with automated message
- ✅ Push to GitHub (if remote is configured)
- ✅ Show session stats and reminders

### Manual Update (Anytime):

```bash
bash /home/mtez/claude_is_a_beast/update_session.sh
```

---

## Troubleshooting

### "Permission denied (publickey)"

You need to set up SSH keys or use HTTPS with credentials:

**Option A: Use HTTPS (easier)**
```bash
cd /home/mtez/claude_is_a_beast
git remote set-url origin https://github.com/YOUR_USERNAME/claude_is_a_beast.git
```

GitHub will prompt for username/password when pushing.

**Option B: Set up SSH key**
```bash
# Generate SSH key
ssh-keygen -t ed25519 -C "your_email@example.com"

# Copy public key
cat ~/.ssh/id_ed25519.pub

# Add to GitHub: Settings → SSH and GPG keys → New SSH key
```

### "Updates were rejected"

If you made changes on GitHub directly:

```bash
cd /home/mtez/claude_is_a_beast
git pull --rebase origin master
git push origin master
```

### "Authentication failed"

For HTTPS, use a Personal Access Token instead of password:

1. Go to: https://github.com/settings/tokens
2. Generate new token (classic)
3. Select: `repo` scope
4. Use token as password when git prompts

---

## Repository Structure

```
claude_is_a_beast/
├── README.md              # Repository overview
├── session_summary.md     # Combined session summaries (auto-updated)
├── update_session.sh      # Manual update script
└── GITHUB_SETUP.md        # This file
```

---

## Benefits of This Setup

✅ **Continuity:** Never lose context between sessions
✅ **Documentation:** Complete record of all work done
✅ **Collaboration:** Share with others or review later
✅ **Backup:** Git history preserves all versions
✅ **Automation:** Closing script handles everything

---

## Next Session

When starting a new Claude Code session, just say:

> "Check session_summary.md for context on what we've done"

Claude will read the summary and pick up right where you left off!

---

**Created:** November 9, 2024
**Repository:** https://github.com/YOUR_USERNAME/claude_is_a_beast (once created)
