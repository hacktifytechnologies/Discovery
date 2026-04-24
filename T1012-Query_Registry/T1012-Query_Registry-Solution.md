# Solution Walkthrough: T1012 (Query Registry)

### Step 1: Reconnaissance
Attackers query the Windows Registry to discover installed software, specific legacy versions, or custom configurations that might be exploitable.
You can use PowerShell to recursively search the `HKLM:\SOFTWARE` directory for custom corporate keys.
`Get-ChildItem -Path HKLM:\SOFTWARE | Where-Object { $_.Name -match "LegacyCorp" }`

### Step 2: Extraction
You will identify the `LegacyCorp\RemoteAdmin` path. Query its properties:
`Get-ItemProperty -Path "HKLM:\SOFTWARE\LegacyCorp\RemoteAdmin"`

### Step 3: Analysis
The output reveals the installed VNC version and a `ConfigNote` containing the challenge flag.