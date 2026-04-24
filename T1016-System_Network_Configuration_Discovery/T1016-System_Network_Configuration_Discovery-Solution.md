# Solution Walkthrough: T1016 (System Network Configuration Discovery)

### Step 1: Reconnaissance
Attackers enumerate network configurations (ARP cache, routing tables, DNS settings) to find pivot targets. The local `hosts` file is frequently checked to discover hidden internal subnets or custom domain mappings.
Display the contents of the Windows hosts file:
`type C:\Windows\System32\drivers\etc\hosts`

### Step 2: Analysis
Scroll to the bottom of the output. You will notice a custom entry mapping `10.99.99.254` to `secret-vault.internal.local`. Appended as a comment on that same line is the challenge flag.