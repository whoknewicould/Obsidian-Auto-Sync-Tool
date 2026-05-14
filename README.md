# Obsidian Auto-Sync Tool 🔄

![Platform](https://img.shields.io/badge/Platform-Windows-blue.svg)
![PowerShell](https://img.shields.io/badge/Language-PowerShell-5391FE.svg)
![License](https://img.shields.io/badge/License-MIT-green.svg)

A lightweight, automated background syncing tool for [Obsidian](https://obsidian.md/) vaults on Windows.

This tool automatically detects changes in your local Obsidian vault and seamlessly commits and pushes them to a remote GitHub repository every 3 hours. It runs entirely in the background using Windows Task Scheduler without popping up distracting command prompt windows.

## 🌟 Features

- **Fully Automated**: Once set up, you never have to think about version control or backups again.
- **Silent Operation**: Runs invisibly in the background. No more annoying terminal windows interrupting your workflow.
- **Battery & Network Aware**: Waits for an active network connection and respects battery saver modes.
- **Smart Commits**: Only commits when there are actual changes (modified, added, or deleted files).
- **Auto-Timestamped**: Automatically generates semantic commit messages with exact timestamps.

## 🛠 Prerequisites

Before setting this up, ensure you have:
1. **Windows OS** with PowerShell installed.
2. **Git** installed and configured (`git --version`).
3. An **Obsidian Vault** initialized as a Git repository (`git init`).
4. SSH keys or Git Credential Manager configured so `git push` does not require manual password entry.

## 🚀 Installation & Setup

1. **Clone/Download this repository** to a permanent location on your machine.
2. **Configure the Sync Script**:
   - Open `sync_to_github.ps1` in a text editor.
   - Change the `$VaultPath` variable at the top to point to the absolute path of your local Obsidian vault.
3. **Configure the Scheduler Script**:
   - Open `setup_scheduler.ps1` in a text editor.
   - Change the `$ToolPath` variable at the top to point to the directory where you saved these scripts.
4. **Register the Task**:
   - Right-click `setup_scheduler.ps1` and select **Run with PowerShell**.
   - The script will instantly register a Windows Scheduled Task.

## 🏗 Architecture Workflow

```mermaid
graph TD
    A[Windows Task Scheduler] -->|Triggers every 3 hours| B(sync_to_github.ps1)
    B --> C{Are there changes in the Vault?}
    C -->|Yes| D[git add .]
    C -->|No| E[Exit silently]
    D --> F[git commit -m 'Auto-sync: Timestamp']
    F --> G[git push origin main]
    G --> H[GitHub Backup Complete]
```

## ❓ Troubleshooting

- **Task isn't running?** Open `Task Scheduler` in Windows, find `Obsidian_AutoSync_Task`, right-click and select `Run` to test it manually.
- **Git Push is hanging?** Ensure you have authenticated with GitHub on your machine. Try running `git push` manually in your vault once to trigger any login popups.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
