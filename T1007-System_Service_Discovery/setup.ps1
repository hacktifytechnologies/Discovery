# T1007 Setup Script (Windows)
# Create a rogue service with a malicious binary path containing the flag
$ServiceName = "WinUpdateHelper99"
$BinPath = 'C:\Windows\System32\cmd.exe /c echo "flag{rogue_service_discovered_1007}" > C:\temp\out.txt'
New-Service -Name $ServiceName -BinaryPathName $BinPath -DisplayName "Windows Update Helper Service" -Description "Vital service for system updates." -StartupType Manual | Out-Null
Write-Host "T1007 Setup Complete."