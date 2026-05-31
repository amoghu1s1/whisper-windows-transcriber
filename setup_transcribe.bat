@echo off
title Setting up Whisper Transcribe...
echo ============================================
echo  Setting up Whisper Transcribe
echo ============================================
echo.

set SCRIPT_DIR=%~dp0
set ZIP_PATH=%SCRIPT_DIR%whisper-cublas-12.4.0-bin-x64.zip
set EXTRACT_DIR=%SCRIPT_DIR%whisper.cpp
set MODELS_DIR=%SCRIPT_DIR%models

:: Step 1: Extract the CUDA-enabled whisper.cpp
echo [1/3] Checking whisper.cpp (CUDA-enabled)...
if exist "%EXTRACT_DIR%\Release\whisper-cli.exe" (
    echo   Already extracted. Skipping.
) else (
    if not exist "%ZIP_PATH%" (
        echo   Downloading whisper-cublas-12.4.0-bin-x64.zip [~460 MB]...
        curl -L --progress-bar -o "%ZIP_PATH%" "https://github.com/ggml-org/whisper.cpp/releases/download/v1.8.5/whisper-cublas-12.4.0-bin-x64.zip"
    )
    if exist "%ZIP_PATH%" (
        echo   Extracting to %EXTRACT_DIR%...
        powershell -Command "Expand-Archive -Path '%ZIP_PATH%' -DestinationPath '%EXTRACT_DIR%' -Force"
        echo   Extracted successfully.
    ) else (
        echo   ERROR: Download failed. Please download the zip manually from:
        echo   https://github.com/ggml-org/whisper.cpp/releases/download/v1.8.5/whisper-cublas-12.4.0-bin-x64.zip
        pause
        exit /b
    )
)

:: Step 2: Create models directory
echo [2/3] Creating models folder...
mkdir "%MODELS_DIR%" 2>nul
echo   Done.

:: Step 3: Download the medium model (if needed)
echo [3/3] Checking for medium model...
set MODEL_PATH=%MODELS_DIR%\ggml-medium.bin
if not exist "%MODEL_PATH%" (
    echo   Downloading ggml-medium.bin [~1.5 GB]...
    echo   This happens once.
    curl -L --progress-bar -o "%MODEL_PATH%" "https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-medium.bin"
    if exist "%MODEL_PATH%" (
        echo   Model downloaded!
    ) else (
        echo   ERROR: Download failed. Try again later.
        pause
        exit /b
    )
) else (
    echo   Model already exists. Skipping.
)

set "BIN_OK= "
set "MODEL_OK= "

if exist "%EXTRACT_DIR%\Release\whisper-cli.exe" set "BIN_OK=x"
if exist "%MODEL_PATH%" set "MODEL_OK=x"

echo.
echo ============================================
echo  Setup Status Checklist:
echo ============================================
echo  [%BIN_OK%] 1. whisper.cpp CUDA binaries
echo  [%MODEL_OK%] 2. ggml-medium.bin Model file
echo ============================================
echo.

if "%BIN_OK%%MODEL_OK%"=="xx" (
    echo  ============================================
    echo  SUCCESS: SETUP COMPLETE - Ready to transcribe!
    echo  ============================================
    echo.
    echo  To transcribe, drag and drop an audio/video file onto:
    echo    - transcribe.bat [simple]
    echo    - transcribe.ps1 [advanced - model selector]
) else (
    echo  ============================================
    echo  ERROR: SETUP FAILED - Some components are missing.
    echo  ============================================
    echo  Please check the checklist above and try running setup again.
)
echo.
pause
