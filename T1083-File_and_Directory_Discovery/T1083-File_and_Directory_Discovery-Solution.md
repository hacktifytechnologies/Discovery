# Solution Walkthrough: T1083 (File and Directory Discovery)

### Step 1: Reconnaissance
Attackers traverse file systems to find sensitive files. Searching the `/var/www/html` directory is common for web server reconnaissance. You can use tools like `find` to look for specific file extensions like `.conf` or `.bak`.
`find /var/www/html -type f -name "*.conf" 2>/dev/null`

### Step 2: Extraction
You will discover a file named `db_secret.conf` buried in a hidden directory structure (`.hidden_backups`).
Read the file:
`cat /var/www/html/internal_portal/assets/.hidden_backups/2026/04/db_secret.conf`

### Step 3: Analysis
The configuration file reveals internal database connection strings and the challenge flag.