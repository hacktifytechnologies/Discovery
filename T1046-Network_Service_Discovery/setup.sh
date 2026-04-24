#!/bin/bash
# T1046 Setup Script (Linux)
mkdir -p /opt/dev_service
echo "Welcome to the internal dev socket. flag{hidden_local_service_1046}" > /opt/dev_service/banner.txt
# Run a lightweight python HTTP server bound ONLY to localhost on an unusual port in the background
nohup python3 -m http.server 13337 --bind 127.0.0.1 --directory /opt/dev_service > /dev/null 2>&1 &
echo "T1046 Setup Complete."