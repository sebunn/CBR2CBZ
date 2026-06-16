@echo off
setlocal enabledelayedexpansion

REM Path to 7-Zip executable – change if installed elsewhere
set "ZIP_PATH=C:\Program Files\7-Zip\7zFM.exe"

echo Searching for .cbr files recursively...
for /r %%f in (*.cbr) do (
    echo Converting: %%f
    set "file=%%f"
    set "name=%%~nf"
    set "dir=%%~dpf"

    REM Create a temp folder in the same directory
    "%ZIP_PATH%" x "!file!" -o"!dir!!name!" -y >nul

    REM Create CBZ archive from extracted content
    "%ZIP_PATH%" a -tzip "!dir!!name!.cbz" "!dir!!name!\*" >nul

    REM Clean up extracted folder
    rmdir /s /q "!dir!!name!"
)

echo.
echo ✅ All .CBR files converted to .CBZ (recursively).
pause