@echo off
rem ==============================================================================
rem Texas Wesleyan University - Local Canvas LMS Course Simulator (Windows Launcher)
rem ==============================================================================
rem Double-click this file or run from Command Prompt to start the viewer.
rem Usage:
rem   start_canvas_viewer.bat          (Starts on default port 3000)
rem   start_canvas_viewer.bat 8080     (Starts on port 8080)
rem ==============================================================================

setlocal enabledelayedexpansion

set PORT=3000
if not "%~1"=="" set PORT=%~1

set SCRIPT_DIR=%~dp0
set VIEWER_PY=%SCRIPT_DIR%tools\utilities\local_canvas_viewer.py

echo =================================================================
echo   Texas Wesleyan University - Canvas LMS Course Simulator
echo =================================================================
echo   Local offline course preview and review testing environment
echo   Includes Undergraduate (BS CIS), Graduate (MCS), and Doctoral (DIT)
echo =================================================================
echo.

rem Check for Python in PATH
where python >nul 2>nul
if %errorlevel% neq 0 (
    where py >nul 2>nul
    if %errorlevel% neq 0 (
        echo [ERROR] Python 3 was not found on this computer.
        echo Please install Python from https://www.python.org/downloads/
        echo (Make sure to check "Add Python to PATH" during installation)
        echo.
        pause
        exit /b 1
    ) else (
        set PYTHON_CMD=py -3
    )
) else (
    set PYTHON_CMD=python
)

echo Starting simulator on http://localhost:%PORT% ...
echo Opening your web browser...
echo.
echo (Press Ctrl+C in this command window to stop the server when done)
echo =================================================================
echo.

rem Open default browser
start "" "http://localhost:%PORT%"

rem Run viewer
%PYTHON_CMD% "%VIEWER_PY%" %PORT%

if errorlevel 1 (
    echo.
    echo Server stopped with an error.
    pause
)
