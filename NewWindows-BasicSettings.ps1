## Make sure to open Powershell this way to be able to bypass Execution Policy restrictions 
## powershell.exe -NoProfile -ExecutionPolicy Bypass -File "C:\Powershell-Automation-Scripts\NewWinServer-BasicSettings.ps1"

## Ensure the script is run as an administrator
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process -FilePath (Get-Process -Id $PID).Path -Verb RunAs -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`""
    exit
}

## Ip Address Settings
$Interface = Get-NetAdapter -Name "Ethernet"
Set-NetIPInterface -InterfaceIndex $Interface.InterfaceIndex -Dhcp Enabled


## Set the time zone for the server to Central Standard Time
Set-TimeZone -Name "Central Standard Time"
w32tm /resync
Write-Host "Time has been resynchronized."

## Enable Remote Desktop
# 1. Allow RDP connections (registry)
Set-ItemProperty -Path 'HKLM:\System\CurrentControlSet\Control\Terminal Server' -Name 'fDenyTSConnections' -Value 0

# 2. Enable NLA (Network Level Authentication)
Set-ItemProperty -Path 'HKLM:\System\CurrentControlSet\Control\Terminal Server\WinStations\RDP-Tcp' -Name 'UserAuthentication' -Value 1

# 3. Open the firewall (allows TCP 3389 inbound)
Enable-NetFirewallRule -DisplayGroup "Remote Desktop"

# 4. Start the service
Start-Service -Name "TermService"

# 5. Check Settings
Get-ItemProperty -Path 'HKLM:\System\CurrentControlSet\Control\Terminal Server' -Name 'fDenyTSConnections'

Write-Host "Remote Desktop has been enabled."

## Get Downloads from TrueNAS server
$TrueNASServer = "\\10.0.20.50\Midguard"
New-Item -ItemType Directory -Force -Path "C:\DOWNLOADS"

Net Use Z: "$TrueNASServer" -UserName "DEAN\jdean"
Read-Host "Ready for file transfer from $TrueNASServer to C:\DOWNLOADS? Press Enter to continue"
robocopy Z:\Downloads\Installers C:\DOWNLOADS /E /R:1 /W:1


Read-Host "Press Enter to continue and purge the credentials of the TrueNAS server"
Net Use Z: /delete
cmdkey /delete:TARGET=\\$TrueNASServer


## Rename the server
Write-Host "Current computer name: $env:COMPUTERNAME"
$NewName = Read-Host "Enter the new computer name"
## Confirm the rename operation with the user
$ConfirmRename = Read-Host "Are you sure you want to rename this computer to '$NewName'? (Y/N)"
if ($ConfirmRename -notmatch '^[Yy]$') { Write-Host "Rename cancelled."; exit }

Rename-Computer -NewName $NewName -Force
Write-Host "Computer has been renamed to $NewName and will restart to apply changes."

## Restart the server to apply changes
Restart-Computer -Force