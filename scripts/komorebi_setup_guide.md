# Komorebi Installation & Setup Guide

A quick reference for installing, configuring, and managing the komorebi tiling window manager on Windows.

## 📦 Installation

### Method 1: Winget (Recommended)
```powershell
# Install komorebi
winget install --id LGUG2Z.komorebi --accept-source-agreements --accept-package-agreements

# Restart terminal to refresh PATH
```

### Method 2: Scoop
```powershell
# Add extras bucket (if not already added)
scoop bucket add extras

# Install komorebi
scoop install komorebi

# Restart terminal to refresh PATH
```

## ⚙️ Initial Setup

### 1. Generate Configuration Files
```powershell
# Creates example config files in ~/.config/komorebi/
komorebic quickstart
```

### 2. Start Komorebi
```powershell
# Start with hotkey daemon and status bar
komorebic start --whkd --bar

# Or start with just basic functionality
komorebic start
```

### 3. Enable Autostart
```powershell
# Basic autostart
komorebic enable-autostart

# Autostart with additional components
komorebic enable-autostart --whkd --bar

# Autostart with custom config
komorebic enable-autostart --config "C:\path\to\your\komorebi.json"
```

## 🔧 Management Commands

### Start/Stop
```powershell
# Start komorebi
komorebic start

# Stop komorebi
komorebic stop

# Restart komorebi
komorebic stop && komorebic start
```

### Configuration
```powershell
# Reload configuration
komorebic reload-configuration

# Check version
komorebic --version

# Get help
komorebic --help
```

### Autostart Management
```powershell
# Enable autostart
komorebic enable-autostart

# Disable autostart
komorebic disable-autostart

# Check if autostart is enabled
ls "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Startup\komorebi.lnk"
```

## 🗑️ Uninstallation

### Winget Uninstall
```powershell
# Stop komorebi
komorebic stop

# Disable autostart
komorebic disable-autostart

# Uninstall
winget uninstall --id LGUG2Z.komorebi
```

### Scoop Uninstall
```powershell
# Stop komorebi
komorebic stop

# Disable autostart
komorebic disable-autostart

# Uninstall
scoop uninstall komorebi
```

### Clean Uninstall (Both Methods)
```powershell
# Stop all processes
Get-Process -Name komorebi -ErrorAction SilentlyContinue | Stop-Process -Force
Get-Process -Name komorebic -ErrorAction SilentlyContinue | Stop-Process -Force

# Disable autostart
komorebic disable-autostart

# Uninstall via winget
winget uninstall --id LGUG2Z.komorebi

# Uninstall via scoop (if applicable)
scoop uninstall komorebi

# Optional: Remove config files
Remove-Item "$env:USERPROFILE\.config\komorebi" -Recurse -Force
```

## 📁 Configuration File Locations

- **Config Directory**: `~/.config/komorebi/` or `%USERPROFILE%\.config\komorebi\`
- **Main Config**: `komorebi.json`
- **Hotkeys**: `whkdrc`
- **Status Bar**: `komorebi.bar.json`
- **Applications**: `applications.json`

## 🔧 Troubleshooting

### PowerShell Execution Policy Error
```powershell
# Temporarily bypass for one command
PowerShell -ExecutionPolicy Bypass -Command "your-command-here"

# Or set policy for current user
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Command Not Found After Installation
```powershell
# Refresh PATH in current session
$env:PATH = [System.Environment]::GetEnvironmentVariable("PATH", "Machine") + ";" + [System.Environment]::GetEnvironmentVariable("PATH", "User")

# Or restart your terminal
```

### Komorebi Won't Start
```powershell
# Check if already running
Get-Process -Name komorebi

# Kill existing processes
Get-Process -Name komorebi -ErrorAction SilentlyContinue | Stop-Process -Force

# Try starting again
komorebic start
```

### Environment Variable Setup (If Needed)
If your config uses `$Env:KOMOREBI_CONFIG_HOME`:
1. Go to **System Properties** → **Environment Variables** → **User Variables**
2. Add new variable:
   - **Name**: `KOMOREBI_CONFIG_HOME`
   - **Value**: `C:\Users\YourUsername\.config\komorebi`

## 🚀 Quick Start Sequence

For a fresh installation:
```powershell
# 1. Install
winget install --id LGUG2Z.komorebi --accept-source-agreements --accept-package-agreements

# 2. Restart terminal, then setup
komorebic quickstart
komorebic enable-autostart --whkd --bar

# 3. Start using
komorebic start --whkd --bar
```

## 📚 Useful Resources

- **Official Documentation**: https://lgug2z.github.io/komorebi/
- **GitHub Repository**: https://github.com/LGUG2Z/komorebi
- **Discord Community**: Available in the GitHub README
- **Configuration Examples**: Run `komorebic quickstart` for sample configs