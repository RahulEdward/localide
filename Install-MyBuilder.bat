@echo off
title MyBuilder Installer v1.3.0
color 0A
echo.
echo  ███╗   ███╗██╗   ██╗██████╗ ██╗   ██╗██╗██╗     ██████╗ ███████╗██████╗ 
echo  ████╗ ████║╚██╗ ██╔╝██╔══██╗██║   ██║██║██║     ██╔══██╗██╔════╝██╔══██╗
echo  ██╔████╔██║ ╚████╔╝ ██████╔╝██║   ██║██║██║     ██║  ██║█████╗  ██████╔╝
echo  ██║╚██╔╝██║  ╚██╔╝  ██╔══██╗██║   ██║██║██║     ██║  ██║██╔══╝  ██╔══██╗
echo  ██║ ╚═╝ ██║   ██║   ██████╔╝╚██████╔╝██║███████╗██████╔╝███████╗██║  ██║
echo  ╚═╝     ╚═╝   ╚═╝   ╚═════╝  ╚═════╝ ╚═╝╚══════╝╚═════╝ ╚══════╝╚═╝  ╚═╝
echo.
echo                        MyBuilder Installer v1.3.0
echo                        AI App Builder - Setup Wizard
echo.
echo ================================================================================

REM Check for admin rights
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [ERROR] This installer requires administrator privileges.
    echo Please right-click and select "Run as administrator"
    echo.
    pause
    exit /b 1
)

echo [INFO] Administrator privileges confirmed ✓
echo.

REM Check if source files exist
if not exist "apps\studio\dist\win-unpacked\mybuilder.exe" (
    echo [ERROR] MyBuilder application files not found!
    echo Please ensure the build is complete before running installer.
    echo.
    pause
    exit /b 1
)

echo [INFO] Application files found ✓
echo.

REM Get install path
set "INSTALL_PATH=%ProgramFiles%\MyBuilder"
echo Default installation path: %INSTALL_PATH%
set /p "CUSTOM_PATH=Press Enter to use default, or type custom path: "
if not "%CUSTOM_PATH%"=="" set "INSTALL_PATH=%CUSTOM_PATH%"

echo.
echo [INFO] Installing MyBuilder to: %INSTALL_PATH%
echo.

REM Create install directory
echo [STEP 1/5] Creating installation directory...
if not exist "%INSTALL_PATH%" (
    mkdir "%INSTALL_PATH%"
    if %errorLevel% neq 0 (
        echo [ERROR] Failed to create installation directory
        pause
        exit /b 1
    )
)
echo [INFO] Installation directory ready ✓

REM Copy files
echo.
echo [STEP 2/5] Copying application files...
xcopy /E /I /H /Y /Q "apps\studio\dist\win-unpacked\*" "%INSTALL_PATH%\" >nul
if %errorLevel% neq 0 (
    echo [ERROR] Failed to copy application files
    pause
    exit /b 1
)
echo [INFO] Application files copied ✓

REM Create Start Menu shortcut
echo.
echo [STEP 3/5] Creating Start Menu shortcut...
powershell -Command "& {$WshShell = New-Object -comObject WScript.Shell; $Shortcut = $WshShell.CreateShortcut('%ProgramData%\Microsoft\Windows\Start Menu\Programs\MyBuilder.lnk'); $Shortcut.TargetPath = '%INSTALL_PATH%\mybuilder.exe'; $Shortcut.WorkingDirectory = '%INSTALL_PATH%'; $Shortcut.Description = 'MyBuilder - AI App Builder'; $Shortcut.Save()}" >nul 2>&1
echo [INFO] Start Menu shortcut created ✓

REM Create Desktop shortcut
echo.
echo [STEP 4/5] Creating Desktop shortcut...
powershell -Command "& {$WshShell = New-Object -comObject WScript.Shell; $Shortcut = $WshShell.CreateShortcut('%PUBLIC%\Desktop\MyBuilder.lnk'); $Shortcut.TargetPath = '%INSTALL_PATH%\mybuilder.exe'; $Shortcut.WorkingDirectory = '%INSTALL_PATH%'; $Shortcut.Description = 'MyBuilder - AI App Builder'; $Shortcut.Save()}" >nul 2>&1
echo [INFO] Desktop shortcut created ✓

REM Register in Programs and Features
echo.
echo [STEP 5/5] Registering application...
reg add "HKLM\Software\Microsoft\Windows\CurrentVersion\Uninstall\MyBuilder" /v "DisplayName" /t REG_SZ /d "MyBuilder" /f >nul
reg add "HKLM\Software\Microsoft\Windows\CurrentVersion\Uninstall\MyBuilder" /v "DisplayVersion" /t REG_SZ /d "1.3.0" /f >nul
reg add "HKLM\Software\Microsoft\Windows\CurrentVersion\Uninstall\MyBuilder" /v "Publisher" /t REG_SZ /d "MyBuilder Team" /f >nul
reg add "HKLM\Software\Microsoft\Windows\CurrentVersion\Uninstall\MyBuilder" /v "InstallLocation" /t REG_SZ /d "%INSTALL_PATH%" /f >nul
reg add "HKLM\Software\Microsoft\Windows\CurrentVersion\Uninstall\MyBuilder" /v "DisplayIcon" /t REG_SZ /d "%INSTALL_PATH%\mybuilder.exe" /f >nul
reg add "HKLM\Software\Microsoft\Windows\CurrentVersion\Uninstall\MyBuilder" /v "EstimatedSize" /t REG_DWORD /d 500000 /f >nul
echo [INFO] Application registered ✓

echo.
echo ================================================================================
echo.
color 0E
echo  🎉 INSTALLATION COMPLETED SUCCESSFULLY! 🎉
echo.
color 0F
echo  MyBuilder v1.3.0 has been installed to:
echo  %INSTALL_PATH%
echo.
echo  You can now:
echo  • Find MyBuilder in your Start Menu
echo  • Use the Desktop shortcut
echo  • Uninstall via Control Panel ^> Programs and Features
echo.
echo ================================================================================
echo.

set /p "LAUNCH=Launch MyBuilder now? (Y/n): "
if /i "%LAUNCH%" neq "n" (
    echo.
    echo [INFO] Launching MyBuilder...
    start "" "%INSTALL_PATH%\mybuilder.exe"
)

echo.
echo Thank you for installing MyBuilder!
echo Visit https://mybuilder.dev for support and updates.
echo.
pause