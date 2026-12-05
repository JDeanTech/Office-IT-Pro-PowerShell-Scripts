## Make sure to open Powershell this way to be able to bypass Execution Policy restrictions 
## powershell.exe -NoProfile -ExecutionPolicy Bypass -File "C:\Powershell-Automation-Scripts\AddtoDomain-Settings.ps1"

## Ensure the script is run as an administrator
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process -FilePath (Get-Process -Id $PID).Path -Verb RunAs -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`""
    exit
}

## Set the time zone for the server to Central Standard Time
Set-TimeZone -Name "Central Standard Time"
w32tm /resync
Write-Host "Time has been resynchronized."


## Add to dean.internal domain
Add-Computer -DomainName "dean.internal" -Force -Credential (Get-Credential) -Restart

