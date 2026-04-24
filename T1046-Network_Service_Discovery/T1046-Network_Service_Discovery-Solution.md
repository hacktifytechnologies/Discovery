# Solution Walkthrough: T1046 (Network Service Discovery)

### Step 1: Reconnaissance
Attackers often look for internal services bound to the loopback interface (`127.0.0.1`) that aren't exposed externally. Use native tools to list listening ports.
`ss -tulpn` or `netstat -tulpn`

### Step 2: Identification
You will see a Python process listening on `127.0.0.1` port `13337`.

### Step 3: Interaction
Use `curl` or `nc` to interact with this local service to discover what it is hosting.
`curl http://127.0.0.1:13337/banner.txt`
This will reveal the developer banner and the challenge flag.