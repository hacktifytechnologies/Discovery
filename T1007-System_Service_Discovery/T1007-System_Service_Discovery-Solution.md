# Solution Walkthrough: T1007 (System Service Discovery)

### Step 1: Reconnaissance
Attackers and defenders query installed system services to find persistence mechanisms. 
You can use PowerShell or `sc.exe` to list services. Search for non-standard services or those with strange executable paths.
`Get-WmiObject win32_service | Select-Object Name, DisplayName, PathName | Where-Object {$_.PathName -like "*cmd.exe*"}`
Or query manually:
`Get-Service WinUpdate*`

### Step 2: Identification
You will discover a service with the Display Name `Windows Update Helper Service` and the actual Service Name `WinUpdateHelper99`.

### Step 3: Analysis
Query the specific configuration of this service to view its `BinaryPathName` (BinPath):
`Get-WmiObject win32_service | Where-Object {$_.Name -eq 'WinUpdateHelper99'} | Select-Object PathName`
The output will reveal the malicious `cmd.exe` command containing the challenge flag.