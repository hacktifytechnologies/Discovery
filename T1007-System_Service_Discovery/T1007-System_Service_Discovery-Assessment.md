1. Which command-line utility is natively used in Windows to query, configure, and manage system services? (MCQ)
A) tasklist.exe
B) sc.exe
C) services.msc
D) netstat.exe
**Answer:** B

2. What is the deceptive "Display Name" assigned to the rogue service? (MCQ)
A) Windows Update Service
B) Windows Update Helper Service
C) Microsoft Sync Service
D) Background Intelligent Transfer Service
**Answer:** B

3. What executable is called in the rogue service's `BinaryPathName`? (MCQ)
A) powershell.exe
B) svchost.exe
C) cmd.exe
D) wscript.exe
**Answer:** C

4. What is the exact internal Service Name (not the display name) of the rogue service? (Fill in the blank)
**Answer:** WinUpdateHelper99

5. Please submit the exact flag found inside the service's binary path: _______________ (Fill in the blank)
**Answer:** flag{rogue_service_discovered_1007}