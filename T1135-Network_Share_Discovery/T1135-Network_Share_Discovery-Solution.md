# Solution Walkthrough: T1135 (Network Share Discovery)

### Step 1: Reconnaissance
Attackers enumerate network shares to find accessible data. Hidden shares in Windows end with a `$` and won't show up in normal Network Explorer windows, but they can be enumerated via command line.
Open PowerShell and list all SMB shares on the local machine:
`Get-SmbShare`
Alternatively, via cmd:
`net share`

### Step 2: Identification
Identify the hidden share named `IT_Backups$`. Note its local path `C:\Corporate_IT_Backups`.

### Step 3: Extraction
Navigate to the local path (or access it via `\\127.0.0.1\IT_Backups$`) and read the contents of the file inside.
`Get-Content C:\Corporate_IT_Backups\infrastructure_secrets.txt`