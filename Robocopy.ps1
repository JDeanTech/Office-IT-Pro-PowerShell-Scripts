## Robocopy Powershell Script
## This script will copy files from a source to a destination using Robocopy and log the output to a specified log file. It also connects to a network drive before copying and disconnects after the operation is complete.


## Variable Declarations
$MyDestinaton = "\\10.0.20.50\Jotunheim\New"
$MySource = "C:\Jotunheim"
$LogFile = "\\10.0.20.50\Asgard\CodeSpace\Powershell-Automation-Scripts\robocopyLogs.txt"

## Connect to Network Drive
net use \\10.0.20.50\Jotunheim

## Write the source, destination, and log file information to the console with color coding for better visibility and to verify the paths before starting the copy operation.
Write-Host "Source is $MySource" -ForegroundColor White
Write-Host "Destination is $MyDestinaton" -ForegroundColor Blue
Write-Host "Logs Written $LogFile" -ForegroundColor Yellow

## Prompts User to Confirm the start of the Robocopy operation with specified parameters:
## /E - Copies all subdirectories, including empty ones.
## /XO - Excludes older files from being copied to the destination.
## /Z - Copies files in restartable mode.
## /R:5 - Specifies the number of retries on failed copies (5 times).
## /W:10 - Specifies the wait time between retries (10 seconds).
## /V - Produces verbose output, showing skipped files.
## /ETA - Displays the estimated time of arrival for the copy operation.
## /TEE - Outputs to the console window, as well as the log file.
## /LOG+: - Appends the output to the specified log file.
Read-Host -Prompt "Ready to Copy Now Hit Enter to Start"
robocopy $MySource $MyDestinaton /E /XO /Z /R:5 /W:10 /V /ETA /TEE "/LOG+:$LogFile"

## Disconnect from Network Drive
net use \\10.0.20.50\Jotunheim /delete

## Final Output to Console
Write-Host "Copying Complete" -ForegroundColor Green
Write-Host "Network Drive Disconnected" -ForegroundColor Red
Read-Host -Prompt "Press Enter to Exit"
