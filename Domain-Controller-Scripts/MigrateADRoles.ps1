## Script to be able to migrate Active Directory FSMO Roles to another domain controller
## powershell.exe -NoProfile -ExecutionPolicy Bypass -File "C:\Powershell-Automation-Scripts\MigrateADRoles.ps1"

## Ensure the script is run as an administrator
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process -FilePath (Get-Process -Id $PID).Path -Verb RunAs -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`""
    exit
}

## Migrating all roles with one line of code
Move-ADDirectoryServerOperationMasterRole -Identity "dlab-vm-adsvr02" -OperationMasterRole 0,1,2,3,4

## Migrating each role one by one
## Move-ADDirectoryServerOperationMasterRole -Identity "new-fsmo-role-server" OperationMasterRole PDCEmulator
## Move-ADDirectoryServerOperationMasterRole -Identity "new-fsmo-role-server" OperationMasterRole RIDMaster
## Move-ADDirectoryServerOperationMasterRole -Identity "new-fsmo-role-server" OperationMasterRole InfrastructureMaster
## Move-ADDirectoryServerOperationMasterRole -Identity "new-fsmo-role-server" OperationMasterRole SchemaMaster
## Move-ADDirectoryServerOperationMasterRole -Identity "new-fsmo-role-server" OperationMasterRole DomainNaming_master