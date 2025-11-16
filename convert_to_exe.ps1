# Script to convert PowerShell scripts to EXE
# First install PS2EXE if not already installed
try {
    Get-Module -ListAvailable -Name PS2EXE | Out-Null
} catch {
    Write-Host "Installing PS2EXE module..." -ForegroundColor Yellow
    Install-Module -Name PS2EXE -Force -Scope CurrentUser
}

# Convert development version to EXE
Write-Host "Converting USB_Cleaner_Dev.ps1 to EXE..." -ForegroundColor Green
Invoke-PS2EXE -InputFile "USB_Cleaner_Dev.ps1" -OutputFile "USB_Cleaner_Dev.exe" -RequireAdmin

# Convert production version to EXE
Write-Host "Converting USB_Cleaner.ps1 to EXE..." -ForegroundColor Green
Invoke-PS2EXE -InputFile "USB_Cleaner.ps1" -OutputFile "USB_Cleaner.exe" -RequireAdmin

Write-Host "Conversion completed!" -ForegroundColor Green
Write-Host "Files created:" -ForegroundColor Cyan
Write-Host "- USB_Cleaner_Dev.exe (with warnings)" -ForegroundColor White
Write-Host "- USB_Cleaner.exe (production)" -ForegroundColor White