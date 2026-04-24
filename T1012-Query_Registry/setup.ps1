# T1012 Setup Script (Windows)
$RegPath = "HKLM:\SOFTWARE\LegacyCorp\RemoteAdmin"
if (-not (Test-Path $RegPath)) { New-Item -Path $RegPath -Force | Out-Null }
New-ItemProperty -Path $RegPath -Name "VNC_Version" -Value "4.1.2_Vulnerable" -PropertyType String | Out-Null
New-ItemProperty -Path $RegPath -Name "ConfigNote" -Value "flag{registry_enumerated_1012}" -PropertyType String | Out-Null
Write-Host "T1012 Setup Complete."