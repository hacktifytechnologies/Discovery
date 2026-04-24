1. What was the exact name of the hidden directory acting as the root for the backups? (MCQ)
A) .backups
B) .hidden_backups
C) .db_configs
D) .assets_bak
**Answer:** B

2. What is the full absolute path of the discovered configuration file? (MCQ)
A) /var/www/html/internal_portal/assets/.hidden_backups/2026/04/db_secret.conf
B) /var/www/html/assets/.hidden_backups/db_secret.conf
C) /opt/backups/2026/04/db_secret.conf
D) /var/www/html/internal_portal/db_secret.conf
**Answer:** A

3. Which database port is specified in the discovered configuration file? (MCQ)
A) 5432
B) 1433
C) 3306
D) 8080
**Answer:** C

4. What filename was given to the discovered configuration file? (Fill in the blank)
**Answer:** db_secret.conf

5. Please submit the exact flag found inside the configuration file: _______________ (Fill in the blank)
**Answer:** flag{deep_directory_discovery_1083}