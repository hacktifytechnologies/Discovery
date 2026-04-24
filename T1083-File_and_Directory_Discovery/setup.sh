#!/bin/bash
# T1083 Setup Script (Linux)
mkdir -p /var/www/html/internal_portal/assets/.hidden_backups/2026/04/
cat << 'EOF' > /var/www/html/internal_portal/assets/.hidden_backups/2026/04/db_secret.conf
DB_HOST=127.0.0.1
DB_PORT=3306
DB_USER=root
FLAG=flag{deep_directory_discovery_1083}
EOF
chmod 755 /var/www/html/internal_portal/assets/.hidden_backups/2026/04/
chmod 644 /var/www/html/internal_portal/assets/.hidden_backups/2026/04/db_secret.conf
Write-Host "T1083 Setup Complete."