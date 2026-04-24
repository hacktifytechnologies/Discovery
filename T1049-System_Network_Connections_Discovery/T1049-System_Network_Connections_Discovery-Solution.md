# Solution Walkthrough: T1049 (System Network Connections Discovery)

### Step 1: Reconnaissance
To identify compromise or map active communications, Red and Blue teams enumerate current network connections. The `ss` or `netstat` command can reveal active outbound connections.
`ss -antp` or `netstat -antp`

### Step 2: Identification
While watching the network connections (you may need to run `watch -n 1 ss -antp` or capture traffic via `tcpdump`), you will observe periodic `SYN_SENT` or `ESTABLISHED` outbound connections to the IP `198.51.100.44` on port `80`.

### Step 3: Deep Dive
Check the process making the connection or look at the script executing it:
`ps aux | grep curl`
You will see the full `curl` command being executed containing the flag in the URL parameter.