@echo off
title Whisper Transcribe (GPU Accelerated)
echo ============================================
echo  Whisper Transcribe - GPU Accelerated
echo ============================================
echo.

:: Check if file was dragged onto this script
if "%~1"=="" (
    echo USAGE: Drag an audio/video file onto this script,
    echo        or run: transcribe.bat ^<file^>
    echo.
    echo You'll get an .srt file in the same folder.
    pause
    exit /b
)

set FILE=%~1
set DIR=%~dp1
set NAME=%~n1
set MODEL=%~dp0models\ggml-medium.bin

:: Check file exists
if not exist "%FILE%" (
    echo ERROR: File not found: %FILE%
    pause
    exit /b
)

:: Check model exists
if not exist "%MODEL%" (
    echo First run detected - downloading model...
    echo This happens once ^(~500MB download^)
    echo.
    mkdir "%~dp0models" 2>nul
    curl -sL -o "%MODEL%" "https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-medium.bin"
    if not exist "%MODEL%" (
        echo ERROR: Model download failed.
        pause
        exit /b
    )
    echo Model downloaded!
    echo.
)

:: Set whisper executable path (use whisper-cli, main.exe is deprecated)
set WHISPER=%~dp0whisper.cpp\Release\whisper-cli.exe

:: Check CUDA libraries are available
if not exist "%~dp0whisper.cpp\Release\cublas64_12.dll" (
    echo ERROR: CUDA libraries not found.
    echo Re-extract whisper-cublas zip into the whisper.cpp folder.
    pause
    exit /b
)

echo File: %FILE%
echo Model: ggml-medium.bin
echo Output: %DIR%%NAME%.srt
echo.
echo Transcribing on GPU (may take a moment to load)...
echo.

"%WHISPER%" -m "%MODEL%" -f "%FILE%" -osrt -of "%DIR%%NAME%" -pp 2>&1

if %ERRORLEVEL% equ 0 (
    echo.
    echo  ============================================
    echo  SUCCESS: TRANSCRIPTION COMPLETE!
    echo  ============================================
    echo  SRT file: %DIR%%NAME%.srt
    echo.
    echo  To import into Premiere: File -^> Import
    echo  ============================================
) else (
    echo.
    echo  ============================================
    echo  ERROR: Transcription failed ^(exit code: %ERRORLEVEL%^)
    echo  ============================================
)

echo.
pause
