## Make sure to open Powershell this way to be able to bypass Execution Policy restrictions 
## powershell.exe -NoProfile -ExecutionPolicy Bypass -File "C:\Powershell-Automation-Scripts\DC-DNS-Settings.ps1"

## Ensure the script is run as an administrator
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process -FilePath (Get-Process -Id $PID).Path -Verb RunAs -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`""
    exit
}

## Configure External Forwarder DNS settings for the domain controller
# Configure DNS forwarders to public resolvers
Set-DnsServerForwarder -IPAddress "1.1.1.1","9.9.9.9" -UseRootHint $true

Write-Host "External forwarder DNS settings have been configured."

## Configure Internal DNS settings for the domain controller