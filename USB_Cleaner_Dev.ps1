# Development version with drive info display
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

# ===== REMOVE FROM HERE TO DISABLE WARNINGS/CONFIRMATIONS =====
# Get drive information
$drive = Get-WmiObject -Class Win32_LogicalDisk | Where-Object { $_.DeviceID -eq $driveLetter }
$volume = Get-WmiObject -Class Win32_Volume | Where-Object { $_.DriveLetter -eq $driveLetter }

Write-Host "=== DRIVE INFORMATION ===" -ForegroundColor Cyan
Write-Host "Drive: $driveLetter" -ForegroundColor White
Write-Host "Label: $($drive.VolumeName)" -ForegroundColor White
Write-Host "File System: $($drive.FileSystem)" -ForegroundColor White
$driveType = if ($drive.DriveType -eq 2) { 'Removable (USB)' } elseif ($drive.DriveType -eq 3) { 'Fixed (HDD/SSD)' } else { 'Other' }
Write-Host "Drive Type: $driveType" -ForegroundColor White
Write-Host "Total Size: $([math]::Round($drive.Size/1GB, 2)) GB" -ForegroundColor White
Write-Host "Free Space: $([math]::Round($drive.FreeSpace/1GB, 2)) GB" -ForegroundColor White
Write-Host "=========================" -ForegroundColor Cyan
Write-Host ""

$confirmation = Read-Host "WARNING: This will DELETE ALL DATA from the above drive. Type 'YES' to continue"

if ($confirmation -eq "YES") {
    Write-Host "Cleaning drive..." -ForegroundColor Red
# ===== TO HERE FOR SILENT OPERATION =====
    
    # Remove files and folders
    Get-ChildItem -Path $driveLetter -Recurse -ErrorAction SilentlyContinue | Remove-Item -Force -Recurse -ErrorAction SilentlyContinue
    
# ===== REMOVE FROM HERE TO DISABLE SUCCESS MESSAGE =====
    Write-Host "Drive cleanup completed!" -ForegroundColor Green
} else {
    Write-Host "Operation cancelled." -ForegroundColor Yellow
}
# ===== TO HERE FOR SILENT OPERATION =====

# ===== REMOVE THIS LINE TO DISABLE PAUSE =====
Read-Host "Press Enter to exit"