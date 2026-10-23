# ==============================================================================
# Texas Wesleyan University - Local Canvas LMS Course Simulator (PowerShell)
# ==============================================================================
param (
    [int]$Port = 3000
)

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ViewerPy = Join-Path $ScriptDir "tools\utilities\local_canvas_viewer.py"

Write-Host "=================================================================" -ForegroundColor Cyan
Write-Host "  Texas Wesleyan University - Canvas LMS Course Simulator" -ForegroundColor Yellow
Write-Host "=================================================================" -ForegroundColor Cyan
Write-Host "Starting local web server on port $Port..."
Write-Host "Access via browser at: http://localhost:$Port"
Write-Host "Press Ctrl+C to stop the server when done.`n"

# Test python
$pythonCmd = "python"
if (-not (Get-Command "python" -ErrorAction SilentlyContinue)) {
    if (Get-Command "py" -ErrorAction SilentlyContinue) {
        $pythonCmd = "py"
    } else {
        Write-Error "Python 3 was not found in your PATH. Please install Python from https://www.python.org"
        exit 1
    }
}

# Open browser
Start-Process "http://localhost:$Port"

# Run server
& $pythonCmd $ViewerPy $Port
