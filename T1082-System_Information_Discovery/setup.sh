#!/bin/bash
# T1082 Setup Script (Linux)
# Simulating a custom corporate MOTD / System profile file that attackers look for
cat << 'EOF' > /etc/server_profile.info
=========================================
CORPORATE SERVER PROFILE
=========================================
Hostname: corp-db-prod-01
OS: Ubuntu 22.04 LTS
Kernel: 5.15.0-101-generic
Deployment_Zone: DMZ-Tier-2
Admin_Contact: sysadmin@corp.local
Status_Flag: flag{sysinfo_profile_discovered_1082}
=========================================
EOF
chmod 644 /etc/server_profile.info
Write-Host "T1082 Setup Complete."