param(
    [string]$VenvName = ".venv",
    [switch]$SkipFlutter,
    [switch]$SkipTesseractHint
)

$ErrorActionPreference = "Stop"

function Write-Step {
    param([string]$Message)
    Write-Host ""
    Write-Host "==> $Message" -ForegroundColor Cyan
}

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$venvPath = Join-Path $projectRoot $VenvName
$requirementsPath = Join-Path $projectRoot "requirements-python.txt"
$mobilePath = Join-Path $projectRoot "mobile"

Write-Step "Projet detecte dans $projectRoot"

if (-not (Test-Path $requirementsPath)) {
    throw "Fichier introuvable: $requirementsPath"
}

Write-Step "Verification de Python"
$pythonCommand = Get-Command python -ErrorAction SilentlyContinue
if (-not $pythonCommand) {
    throw "Python n'est pas installe ou n'est pas dans le PATH."
}

Write-Step "Creation de l'environnement virtuel ($VenvName)"
if (-not (Test-Path $venvPath)) {
    python -m venv $venvPath
} else {
    Write-Host "Environnement virtuel deja present: $venvPath" -ForegroundColor Yellow
}

$venvPython = Join-Path $venvPath "Scripts\python.exe"
if (-not (Test-Path $venvPython)) {
    throw "Python du venv introuvable: $venvPython"
}

Write-Step "Mise a jour de pip, setuptools et wheel"
& $venvPython -m pip install --upgrade pip setuptools wheel

Write-Step "Installation des bibliotheques Python"
& $venvPython -m pip install -r $requirementsPath

Write-Step "Verification rapide des bibliotheques principales"
$pythonCheck = @"
modules = [
    "fastapi",
    "uvicorn",
    "torch",
    "torchvision",
    "PIL",
    "numpy",
    "matplotlib",
    "notebook",
    "pytesseract",
]
for module in modules:
    __import__(module)
print("Verification Python OK")
"@
& $venvPython -c $pythonCheck

if (-not $SkipFlutter) {
    Write-Step "Installation des dependances Flutter"
    $flutterCommand = Get-Command flutter -ErrorAction SilentlyContinue
    if ($flutterCommand -and (Test-Path $mobilePath)) {
        Push-Location $mobilePath
        try {
            flutter pub get
        } finally {
            Pop-Location
        }
    } else {
        Write-Host "Flutter non detecte dans le PATH. Lancez 'flutter pub get' plus tard dans /mobile." -ForegroundColor Yellow
    }
}

if (-not $SkipTesseractHint) {
    Write-Step "Rappel Tesseract OCR"
    Write-Host "Le package Python 'pytesseract' est installe, mais le logiciel Tesseract doit aussi etre installe sur Windows." -ForegroundColor Yellow
    Write-Host "Exemple avec winget :" -ForegroundColor Yellow
    Write-Host "winget install UB-Mannheim.TesseractOCR" -ForegroundColor Green
}

Write-Step "Termine"
Write-Host "Pour activer l'environnement virtuel dans PowerShell :" -ForegroundColor Green
Write-Host ".\$VenvName\Scripts\Activate.ps1" -ForegroundColor Green
Write-Host ""
Write-Host "Pour lancer le backend :" -ForegroundColor Green
Write-Host "cd backend" -ForegroundColor Green
Write-Host "..\$VenvName\Scripts\python.exe -m uvicorn app.main:app --reload" -ForegroundColor Green
Write-Host ""
Write-Host "Pour lancer Jupyter :" -ForegroundColor Green
Write-Host ".\$VenvName\Scripts\python.exe -m notebook" -ForegroundColor Green
