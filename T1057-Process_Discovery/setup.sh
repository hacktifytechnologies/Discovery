#!/bin/bash
# T1057 Setup Script (Linux)
# Copy the legitimate 'sleep' binary but name it like a kernel thread to hide in plain sight
cp /bin/sleep /tmp/[kworker_u4:2]
# Run it in the background for a long time, passing the flag as a command line argument
/tmp/[kworker_u4:2] 99999 flag{masqueraded_process_1057} &
echo "T1057 Setup Complete."