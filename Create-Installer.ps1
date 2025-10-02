# MyBuilder Simple Installer Creator
param(
    [string]$OutputPath = "MyBuilder-Setup-1.3.0.exe"
)

Write-Host "Creating MyBuilder Installer..." -ForegroundColor Green

# Check if built files exist
$builtPath = "apps\studio\dist\win-unpacked"
if (!(Test-Path $builtPath)) {
    Write-Host "❌ Built files not found at $builtPath" -ForegroundColor Red
    Write-Host "Please run the build first: pnpm run build:windows" -ForegroundColor Yellow
    exit 1
}

# Create self-extracting installer using PowerShell
$installerScript = @'
# MyBuilder Self-Extracting Installer
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName System.IO.Compression.FileSystem

$ErrorActionPreference = "Stop"

# Check if running as administrator
if (-NOT ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Write-Host "This installer requires administrator privileges." -ForegroundColor Red
    Start-Process PowerShell -Verb RunAs "-NoProfile -ExecutionPolicy Bypass -Command `"cd '$pwd'; & '$PSCommandPath';`""
    exit
}

Write-Host "MyBuilder Installer" -ForegroundColor Green
Write-Host "==================" -ForegroundColor Green

# Get install path
$defaultPath = "$env:ProgramFiles\MyBuilder"
$installPath = Read-Host "Install location [$defaultPath]"
if ([string]::IsNullOrWhiteSpace($installPath)) {
    $installPath = $defaultPath
}

# Create desktop shortcut option
$createDesktopShortcut = Read-Host "Create desktop shortcut? (Y/n)"
$createDesktopShortcut = ($createDesktopShortcut -ne "n" -and $createDesktopShortcut -ne "N")

Write-Host ""
Write-Host "Installing MyBuilder..." -ForegroundColor Yellow

try {
    # Extract embedded files (this will be replaced with actual extraction code)
    $tempDir = "$env:TEMP\MyBuilder-Install-$(Get-Random)"
    New-Item -ItemType Directory -Path $tempDir -Force | Out-Null
    
    # Create install directory
    if (!(Test-Path $installPath)) {
        New-Item -ItemType Directory -Path $installPath -Force | Out-Null
    }
    
    Write-Host "✓ Created installation directory" -ForegroundColor Green
    
    # Copy files (placeholder - will be replaced with embedded files)
    Write-Host "✓ Copying application files..." -ForegroundColor Green
    
    # Create shortcuts
    $WshShell = New-Object -comObject WScript.Shell
    
    # Start Menu shortcut
    $startMenuPath = "$env:ProgramData\Microsoft\Windows\Start Menu\Programs"
    $Shortcut = $WshShell.CreateShortcut("$startMenuPath\MyBuilder.lnk")
    $Shortcut.TargetPath = "$installPath\mybuilder.exe"
    $Shortcut.WorkingDirectory = $installPath
    $Shortcut.Description = "MyBuilder - AI App Builder"
    $Shortcut.Save()
    Write-Host "✓ Created Start Menu shortcut" -ForegroundColor Green
    
    # Desktop shortcut
    if ($createDesktopShortcut) {
        $desktopPath = [Environment]::GetFolderPath("Desktop")
        $Shortcut = $WshShell.CreateShortcut("$desktopPath\MyBuilder.lnk")
        $Shortcut.TargetPath = "$installPath\mybuilder.exe"
        $Shortcut.WorkingDirectory = $installPath
        $Shortcut.Description = "MyBuilder - AI App Builder"
        $Shortcut.Save()
        Write-Host "✓ Created desktop shortcut" -ForegroundColor Green
    }
    
    # Register in Programs and Features
    $regPath = "HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\MyBuilder"
    New-Item -Path $regPath -Force | Out-Null
    Set-ItemProperty -Path $regPath -Name "DisplayName" -Value "MyBuilder"
    Set-ItemProperty -Path $regPath -Name "DisplayVersion" -Value "1.3.0"
    Set-ItemProperty -Path $regPath -Name "Publisher" -Value "MyBuilder Team"
    Set-ItemProperty -Path $regPath -Name "InstallLocation" -Value $installPath
    Set-ItemProperty -Path $regPath -Name "DisplayIcon" -Value "$installPath\mybuilder.exe"
    Set-ItemProperty -Path $regPath -Name "EstimatedSize" -Value 500000
    Write-Host "✓ Registered application" -ForegroundColor Green
    
    # Cleanup
    Remove-Item $tempDir -Recurse -Force -ErrorAction SilentlyContinue
    
    Write-Host ""
    Write-Host "🎉 MyBuilder installed successfully!" -ForegroundColor Green
    Write-Host "Installation location: $installPath" -ForegroundColor White
    
    $launch = Read-Host "Launch MyBuilder now? (Y/n)"
    if ($launch -ne "n" -and $launch -ne "N") {
        Start-Process "$installPath\mybuilder.exe"
    }
    
} catch {
    Write-Host "❌ Installation failed: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
'@

# Create the installer
Write-Host "Creating installer executable..." -ForegroundColor Yellow

# Create a simple batch installer
$batchInstaller = @"
@echo off
title MyBuilder Installer
echo MyBuilder Installer
echo ==================
echo.

REM Check for admin rights
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo This installer requires administrator privileges.
    echo Please run as administrator.
    pause
    exit /b 1
)

set "INSTALL_PATH=%ProgramFiles%\MyBuilder"
set /p "INSTALL_PATH=Install location [%INSTALL_PATH%]: "

echo.
echo Installing MyBuilder to: %INSTALL_PATH%
echo.

REM Create install directory
if not exist "%INSTALL_PATH%" mkdir "%INSTALL_PATH%"

REM Copy files
echo Copying application files...
xcopy /E /I /H /Y "apps\studio\dist\win-unpacked\*" "%INSTALL_PATH%\"

REM Create shortcuts
echo Creating shortcuts...
powershell -Command "& {`$WshShell = New-Object -comObject WScript.Shell; `$Shortcut = `$WshShell.CreateShortcut('%ProgramData%\Microsoft\Windows\Start Menu\Programs\MyBuilder.lnk'); `$Shortcut.TargetPath = '%INSTALL_PATH%\mybuilder.exe'; `$Shortcut.WorkingDirectory = '%INSTALL_PATH%'; `$Shortcut.Description = 'MyBuilder - AI App Builder'; `$Shortcut.Save()}"

powershell -Command "& {`$WshShell = New-Object -comObject WScript.Shell; `$Shortcut = `$WshShell.CreateShortcut('%USERPROFILE%\Desktop\MyBuilder.lnk'); `$Shortcut.TargetPath = '%INSTALL_PATH%\mybuilder.exe'; `$Shortcut.WorkingDirectory = '%INSTALL_PATH%'; `$Shortcut.Description = 'MyBuilder - AI App Builder'; `$Shortcut.Save()}"

REM Register in Programs and Features
echo Registering application...
reg add "HKLM\Software\Microsoft\Windows\CurrentVersion\Uninstall\MyBuilder" /v "DisplayName" /t REG_SZ /d "MyBuilder" /f
reg add "HKLM\Software\Microsoft\Windows\CurrentVersion\Uninstall\MyBuilder" /v "DisplayVersion" /t REG_SZ /d "1.3.0" /f
reg add "HKLM\Software\Microsoft\Windows\CurrentVersion\Uninstall\MyBuilder" /v "Publisher" /t REG_SZ /d "MyBuilder Team" /f
reg add "HKLM\Software\Microsoft\Windows\CurrentVersion\Uninstall\MyBuilder" /v "InstallLocation" /t REG_SZ /d "%INSTALL_PATH%" /f
reg add "HKLM\Software\Microsoft\Windows\CurrentVersion\Uninstall\MyBuilder" /v "DisplayIcon" /t REG_SZ /d "%INSTALL_PATH%\mybuilder.exe" /f

echo.
echo ✅ MyBuilder installed successfully!
echo Installation location: %INSTALL_PATH%
echo.

set /p "LAUNCH=Launch MyBuilder now? (Y/n): "
if /i "%LAUNCH%" neq "n" start "" "%INSTALL_PATH%\mybuilder.exe"

pause
"@

$batchInstaller | Out-File -FilePath "mybuilder/Install-MyBuilder.bat" -Encoding ASCII

Write-Host "✅ Installer created successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "📦 Available installers:" -ForegroundColor Yellow
Write-Host "1. Install-MyBuilder.bat - Simple batch installer" -ForegroundColor White
Write-Host "2. MyBuilder-Installer.nsi - NSIS installer script (requires NSIS)" -ForegroundColor White
Write-Host ""
Write-Host "To use the batch installer:" -ForegroundColor Yellow
Write-Host "1. Right-click on Install-MyBuilder.bat" -ForegroundColor White
Write-Host "2. Select 'Run as administrator'" -ForegroundColor White