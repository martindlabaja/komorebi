# whkd Troubleshooting: "program not found" Error

## Problem

When running `whkd`, you may encounter this error:

```
Error:
   0: program not found

Location:
   src\main.rs:132
```

Or:

```
The application panicked (crashed).
Message:  could not load whkdrc from "C:\\Users\\<username>\\.config\\whkdrc"
```

## Cause

The `.shell` directive in the whkdrc config file specifies a shell that cannot be found in the system PATH. This commonly happens when using `.shell powershell` but PowerShell is not available in the PATH context where whkd runs.

## Solution

Change the shell from `powershell` to `cmd` in your whkdrc config file.

### Config file location
```
%USERPROFILE%\.config\whkdrc
```
(e.g., `C:\Users\optical\.config\whkdrc`)

### Fix

Change the first line from:
```
.shell powershell
```

To:
```
.shell cmd
```

### Important

When using `.shell cmd`, you must use cmd syntax for commands, not PowerShell syntax.

For example, the whkd reload command changes from:
```
# PowerShell syntax (won't work with .shell cmd)
alt + o : taskkill /f /im whkd.exe; Start-Process whkd -WindowStyle hidden
```

To:
```
# cmd syntax (works with .shell cmd)
alt + o : taskkill /f /im whkd.exe && start /b whkd
```

## Verification

After making the change, restart whkd:
```powershell
taskkill /f /im whkd.exe
Start-Process whkd -WindowStyle hidden
```

Then verify it's running:
```powershell
Get-Process whkd
```
