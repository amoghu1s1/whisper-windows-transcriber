<#
.SYNOPSIS
    Transcribe audio/video to SRT using whisper.cpp with GPU acceleration.
.DESCRIPTION
    Drag and drop any audio/video file onto this script.
    Outputs an SRT file in the same folder.
.PARAMETER FilePath
    Path to the audio or video file to transcribe.
#>

param(
    [Parameter(Mandatory=$true, Position=0)]
    [string]$FilePath,

    [Parameter(Mandatory=$false)]
    [ValidateSet("tiny", "base", "small", "medium", "large", "large-v3")]
    [string]$Model = "medium"
)

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ModelsDir = Join-Path $ScriptDir "models"
$WhisperDir = Join-Path $ScriptDir "whisper.cpp"

$ModelFiles = @{
    "tiny"    = "ggml-tiny.bin"
    "base"    = "ggml-base.bin"
    "small"   = "ggml-small.bin"
    "medium"  = "ggml-medium.bin"
    "large"   = "ggml-large.bin"
    "large-v3" = "ggml-large-v3.bin"
}

$ModelUrls = @{
    "tiny"    = "https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-tiny.bin"
    "base"    = "https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-base.bin"
    "small"   = "https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-small.bin"
    "medium"  = "https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-medium.bin"
    "large"   = "https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-large.bin"
    "large-v3" = "https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-large-v3.bin"
}

# Resolve file
if (-not (Test-Path $FilePath)) {
    Write-Host "[ERROR] File not found: $FilePath" -ForegroundColor Red
    Write-Host "`nDrag an audio/video file onto this script, or run:"
    Write-Host "  .\transcribe.ps1 <file> [model]`n"
    Read-Host "Press Enter to exit"
    exit 1
}

$FileInfo = Get-Item $FilePath
$File = $FileInfo.FullName
$OutDir = $FileInfo.DirectoryName
$BaseName = $FileInfo.BaseName

# Ensure directories exist
New-Item -ItemType Directory -Force -Path $ModelsDir | Out-Null
New-Item -ItemType Directory -Force -Path $WhisperDir | Out-Null

# Check whisper binary
$MainExe = Join-Path $WhisperDir "Release\whisper-cli.exe"
if (-not (Test-Path $MainExe)) {
    Write-Host "[ERROR] whisper.cpp binary not found!" -ForegroundColor Red
    Write-Host "Expected at: $MainExe"
    Write-Host "`nMake sure you extracted the whisper-cublas zip into:"
    Write-Host "  $WhisperDir"
    Read-Host "Press Enter to exit"
    exit 1
}

# Download model if needed
$ModelFile = Join-Path $ModelsDir $ModelFiles[$Model]
if (-not (Test-Path $ModelFile)) {
    $sizeMB = if ($Model -eq 'large' -or $Model -eq 'large-v3') { '3000' }
              elseif ($Model -eq 'medium') { '1500' }
              elseif ($Model -eq 'small') { '460' }
              elseif ($Model -eq 'base') { '140' }
              else { '75' }
              
    Write-Host "[DOWNLOAD] Downloading $Model model (~$sizeMB MB)..." -ForegroundColor Yellow
    Write-Host "  This happens once and is cached for later use."
    $url = $ModelUrls[$Model]
    $wc = New-Object System.Net.WebClient
    $wc.DownloadFile($url, $ModelFile)
    if (-not (Test-Path $ModelFile)) {
        Write-Host "[ERROR] Model download failed!" -ForegroundColor Red
        Read-Host "Press Enter to exit"
        exit 1
    }
    Write-Host "[SUCCESS] Model downloaded!" -ForegroundColor Green
}

Write-Host ""
Write-Host "[INFO] Transcribing with whisper.cpp (GPU)" -ForegroundColor Cyan
Write-Host "   File:  $File" -ForegroundColor Gray
Write-Host "   Model: $Model" -ForegroundColor Gray
Write-Host "   GPU:   NVIDIA GeForce RTX 4050" -ForegroundColor Gray
Write-Host ""

$SrtPath = Join-Path $OutDir "$BaseName.srt"

# Run transcription
& $MainExe -m $ModelFile -f $File -osrt -of (Join-Path $OutDir $BaseName) -pp

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "[SUCCESS] Done!" -ForegroundColor Green
    Write-Host "   SRT file: $SrtPath"
    Write-Host ""
    Write-Host "[INFO] To import into Premiere:" -ForegroundColor Gray
    Write-Host "   File -> Import -> select the .srt file" -ForegroundColor Gray
    Write-Host "   Then drag the captions track onto your timeline" -ForegroundColor Gray
    
    # Try to open the folder
    Start-Process "explorer.exe" -ArgumentList "/select,`"$SrtPath`""
} else {
    Write-Host ""
    Write-Host "[ERROR] Transcription failed (exit code: $LASTEXITCODE)" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}
