1. Which command provides a detailed snapshot of current running processes along with their full command-line arguments? (MCQ)
A) ls -la /proc
B) ps auxww
C) netstat -an
D) whoami
**Answer:** B

2. What type of legitimate Linux kernel thread was the malicious process attempting to masquerade as? (MCQ)
A) systemd
B) rsyslogd
C) kworker
D) cron
**Answer:** C

3. What absolute path was the masqueraded process executing from, giving away its malicious nature? (MCQ)
A) /bin/
B) /usr/sbin/
C) /tmp/
D) /opt/
**Answer:** C

4. What integer value was passed as the first argument to the masqueraded sleep process? (Fill in the blank)
**Answer:** 99999

5. Please submit the exact flag found in the process arguments: _______________ (Fill in the blank)
**Answer:** flag{masqueraded_process_1057}