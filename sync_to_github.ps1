# ====================================================================
# OBSIDIAN AUTO-SYNC CONFIGURATION
# ====================================================================
# Set this to the absolute path of your Obsidian vault
$VaultPath = "c:\Users\user\OneDrive\Desktop\obsidian sync"

$ErrorActionPreference = "Stop"

Set-Location $VaultPath

# Check if there are any changes (modified, deleted, or untracked files)
$status = git status --porcelain
if ([string]::IsNullOrWhiteSpace($status)) {
    Write-Host "No changes detected in Vault. Skipping sync."
    Exit 0
}

Write-Host "Changes detected. Syncing Vault to GitHub..."

# Add all changes
git add .

# Create a commit message with the current date and time
$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$commitMsg = "Auto-sync: $timestamp"

# Commit
git commit -m $commitMsg

# Push to GitHub
git push origin main

Write-Host "Sync complete."
