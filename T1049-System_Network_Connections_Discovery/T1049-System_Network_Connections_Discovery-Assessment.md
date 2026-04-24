1. Which command flag in `ss -antp` or `netstat -antp` ensures that ports are displayed numerically rather than attempting to resolve their service names? (MCQ)
A) -a
B) -t
C) -n
D) -p
**Answer:** C

2. What specific external IP address was the simulated C2 script continuously beaconing out to? (MCQ)
A) 8.8.8.8
B) 198.51.100.44
C) 10.0.0.5
D) 172.16.0.2
**Answer:** B

3. Which Linux binary was utilized by the script to make the outbound HTTP network connections? (MCQ)
A) wget
B) netcat
C) ping
D) curl
**Answer:** D

4. What URL parameter name (`?name=value`) was used to pass the flag to the C2 server? (Fill in the blank)
**Answer:** id

5. Please submit the exact flag extracted from the outbound connection command: _______________ (Fill in the blank)
**Answer:** flag{active_c2_connection_1049}