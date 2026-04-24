# T1135 Setup Script (Windows)
$SharePath = "C:\Corporate_IT_Backups"
if (-not (Test-Path $SharePath)) { New-Item -ItemType Directory -Path $SharePath -Force | Out-Null }
Set-Content -Path "$SharePath\infrastructure_secrets.txt" -Value "Primary DC IP: 10.50.50.10. flag{hidden_smb_share_1135}"
# Create a hidden SMB share (appending $ makes it hidden from standard browsing)
New-SmbShare -Name "IT_Backups$" -Path $SharePath -Description "Internal IT Use Only" -FullAccess "Everyone" | Out-Null
Write-Host "T1135 Setup Complete."