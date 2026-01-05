# Setup script: creates venv and installs dependencies
$ErrorActionPreference = "Stop"

if (-not (Test-Path -Path ".venv")) {
    Write-Host "Creating virtual environment .venv..."
    python -m venv .venv
} else {
    Write-Host ".venv already exists, skipping creation."
}

Write-Host "Upgrading pip and installing requirements..."
& .venv\Scripts\python -m pip install --upgrade pip
& .venv\Scripts\python -m pip install -r requirements.txt

Write-Host "\nDone.  To activate the virtual environment run:"
Write-Host "  .\.venv\Scripts\Activate.ps1"
Write-Host "To run the dev server:"
Write-Host "  .venv\Scripts\python.exe app.py"
Write-Host "To run in production using Waitress:"
Write-Host "  .venv\Scripts\waitress-serve --port=8080 app:app"
