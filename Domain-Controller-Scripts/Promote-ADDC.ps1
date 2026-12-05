## Make sure to open Powershell this way to be able to bypass Execution Policy restrictions 
## powershell.exe -NoProfile -ExecutionPolicy Bypass -File "C:\Powershell-Automation-Scripts\Promote-ADDC.ps1"

## Ensure the script is run as an administrator
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process -FilePath (Get-Process -Id $PID).Path -Verb RunAs -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`""
    exit
}

## Install Active Directory Domain Services (AD DS) role on the server
Install-WindowsFeature -Name AD-Domain-Services -IncludeManagementTools
## Installing Remote Server Administration Tools (RSAT) for Active Directory Domain Services
Install-WindowsFeature -Name RSAT-ADDS -IncludeManagementTools

## Installing DFS Replication and its management console
## This is necessary for setting up replication between domain controllers
Install-WindowsFeature -Name FS-DFS-Replication 
Install-WindowsFeature -Name RSAT-DFS-MGMT-Con

## Importing the Active Directory Deployment module
Import-Module ADDSDeployment
## Promoting the server to a domain controller
Install-ADDSDomainController -DomainName "dean.internal" -NoGlobalCatalog:$false -CreateDNSDelegation:$false -Credential (Get-Credential) -CriticalReplicationOnly:$false -DatabasePath "C:\Windows\NTDS" -LogPath "C:\Windows\NTDS" -SysvolPath "C:\Windows\SYSVOL" -InstallDns:$true -NoRebootOnCompletion:$false -SiteName "Default-First-Site-Name" -Force:$true