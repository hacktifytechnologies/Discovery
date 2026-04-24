# T1016 Setup Script (Windows)
# Append a custom local DNS entry in the hosts file to simulate internal network discovery
$HostsFile = "C:\Windows\System32\drivers\etc\hosts"
$Entry = "`n10.99.99.254 secret-vault.internal.local # flag{network_config_hosts_1016}"
Add-Content -Path $HostsFile -Value $Entry -Force
Write-Host "T1016 Setup Complete."