# Require admin privileges
param([switch]$Elevated)

function Test-Admin {
    $currentUser = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
    $currentUser.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

if ((Test-Admin) -eq $false) {
    Start-Process powershell.exe -Verb RunAs -ArgumentList ("-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"")
    exit
}

$driveLetter = "D:"
#$confirmation = Read-Host "WARNING: This will DELETE ALL DATA from RICK ($driveLetter). Type 'YES' to continue"

#if ($confirmation -eq "YES") {
 #   Write-Host "Cleaning RICK drive..." -ForegroundColor Red
    
    # Remove files and folders
Get-ChildItem -Path $driveLetter -Recurse -ErrorAction SilentlyContinue | Remove-Item -Force -Recurse -ErrorAction SilentlyContinue
    
 #   Write-Host "RICK drive cleanup completed!" -ForegroundColor Green
#} else {
#    Write-Host "Operation cancelled." -ForegroundColor Yellow
#}

#Read-Host "Press Enter to exit"