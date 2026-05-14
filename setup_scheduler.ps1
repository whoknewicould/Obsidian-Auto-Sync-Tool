# ====================================================================
# SCHEDULER CONFIGURATION
# ====================================================================
# The folder where this script (and sync_to_github.ps1) is saved
$ToolPath = "c:\Users\user\OneDrive\Desktop\Obsidian-Auto-Sync-Tool"

$taskName = "Obsidian_AutoSync_Task"
$scriptPath = Join-Path $ToolPath "sync_to_github.ps1"
$actionExec = "powershell.exe"
$actionArgs = "-WindowStyle Hidden -ExecutionPolicy Bypass -File `"$scriptPath`""

Write-Host "Configuring Windows Task Scheduler..."

# Remove existing task if it exists (from previous versions)
Unregister-ScheduledTask -TaskName "Obsidian_SecondBrain_AutoSync" -Confirm:$false -ErrorAction SilentlyContinue
Unregister-ScheduledTask -TaskName $taskName -Confirm:$false -ErrorAction SilentlyContinue

# Create the action
$action = New-ScheduledTaskAction -Execute $actionExec -Argument $actionArgs

# Create the trigger (run every 3 hours)
$trigger = New-ScheduledTaskTrigger -Once -At (Get-Date) -RepetitionInterval (New-TimeSpan -Hours 3)

# Create the settings
$settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -StartWhenAvailable -RunOnlyIfNetworkAvailable

# Register the task
Register-ScheduledTask -Action $action -Trigger $trigger -TaskName $taskName -Description "Auto-syncs Obsidian vault to GitHub every 3 hours." -Settings $settings

Write-Host "Success! Scheduled task '$taskName' has been created to run every 3 hours."
