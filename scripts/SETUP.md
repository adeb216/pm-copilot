# Daily Sync Setup

The `daily-sync.sh` script automatically commits and pushes all changes in your repo once per day. This means your knowledge base is always backed up and versioned without you thinking about it.

## Quick Setup

### 1. Make the script executable

```bash
chmod +x scripts/daily-sync.sh
```

### 2. Test it manually

```bash
./scripts/daily-sync.sh
```

Check `scripts/daily-sync.log` for output.

### 3. Schedule it

#### macOS (launchd) — Recommended

Create `~/Library/LaunchAgents/com.pm-copilot.daily-sync.plist`:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.pm-copilot.daily-sync</string>
    <key>ProgramArguments</key>
    <array>
        <string>/bin/bash</string>
        <string>FULL_PATH_TO_YOUR_REPO/scripts/daily-sync.sh</string>
    </array>
    <key>StartCalendarInterval</key>
    <dict>
        <key>Hour</key>
        <integer>18</integer>
        <key>Minute</key>
        <integer>0</integer>
    </dict>
    <key>EnvironmentVariables</key>
    <dict>
        <key>PATH</key>
        <string>/usr/local/bin:/usr/bin:/bin:/opt/homebrew/bin</string>
    </dict>
    <key>StandardOutPath</key>
    <string>FULL_PATH_TO_YOUR_REPO/scripts/daily-sync-launchd.log</string>
    <key>StandardErrorPath</key>
    <string>FULL_PATH_TO_YOUR_REPO/scripts/daily-sync-launchd.log</string>
</dict>
</plist>
```

Replace `FULL_PATH_TO_YOUR_REPO` with your actual repo path, then load it:

```bash
launchctl load ~/Library/LaunchAgents/com.pm-copilot.daily-sync.plist
```

#### Linux (cron)

```bash
crontab -e
```

Add:
```
0 18 * * * /path/to/your/repo/scripts/daily-sync.sh
```

## Configuration

The script auto-detects the repo directory from its own location. You can also set the `PM_COPILOT_DIR` environment variable to override:

```bash
export PM_COPILOT_DIR="/path/to/your/pm-copilot"
```

## What It Does

1. Checks for uncommitted changes
2. Stages all changes (`git add -A`)
3. Creates a descriptive commit with file counts
4. Pushes to `origin/main`
5. Sends a macOS notification (success or failure)
6. Logs everything to `scripts/daily-sync.log`

## Troubleshooting

- **Push fails:** Check that your Git credentials (SSH key or credential helper) work non-interactively
- **No notification:** macOS only; notifications require Terminal notification permissions
- **Nothing happens:** Check `scripts/daily-sync.log` for errors
