# Solution Walkthrough: T1057 (Process Discovery)

### Step 1: Reconnaissance
Attackers run commands like `ps` or `top` to discover running processes, looking for security software or vulnerable applications. Malware often masquerades as legitimate system processes (like `kworker`).
Run the process status command showing all arguments:
`ps auxww | grep kworker`

### Step 2: Identification
You will notice legitimate `[kworker]` threads, but you will also spot a suspicious process executing from `/tmp` named `/tmp/[kworker_u4:2]`. True kernel threads do not run from `/tmp` and usually do not have absolute paths in the `ps` output.

### Step 3: Analysis
Look at the command-line arguments passed to this suspicious process in the `ps aux` output. The flag is passed directly as an argument to the process.