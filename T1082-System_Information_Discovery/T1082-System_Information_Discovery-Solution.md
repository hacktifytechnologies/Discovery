# Solution Walkthrough: T1082 (System Information Discovery)

### Step 1: Reconnaissance
Upon gaining access to a new Linux system, an attacker's immediate goal is to understand the context of the machine (OS version, kernel, hostname, role). They check `/etc/os-release`, `uname -a`, and look for custom banner files in `/etc/`.
Search for `.info` or profile files in `/etc`:
`ls -la /etc/*profile* /etc/*.info 2>/dev/null`

### Step 2: Extraction
You will discover a file named `/etc/server_profile.info`. Read its contents:
`cat /etc/server_profile.info`

### Step 3: Analysis
The corporate profile file reveals critical infrastructure data (like the deployment zone and hostname) along with the `Status_Flag` challenge flag.