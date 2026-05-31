# 🎤 Whisper Windows GPU Transcriber

A lightweight, portable, and GPU-accelerated setup for transcribing audio and video files directly into SRT subtitles on Windows. It uses the highly optimized [whisper.cpp](https://github.com/ggml-org/whisper.cpp) port with NVIDIA CUDA (cuBLAS) acceleration.

No complex Python environments or installations are required. Just drag, drop, and transcribe.

---

## ✨ Features

*   **⚡ GPU-Accelerated:** Harnesses NVIDIA GPU (CUDA) for blazing-fast transcription.
*   **🖱️ Drag-and-Drop:** Drag any audio or video file directly onto `transcribe.bat` to instantly generate subtitles.
*   **📦 Zero-Config Setup:** Runs a simple setup script to download the model and extract binaries.
*   **⚙️ Advanced PowerShell Script (`transcribe.ps1`):** Supports transcribing with different model sizes (`tiny`, `base`, `small`, `medium`, `large`, `large-v3`) and custom configurations.
*   **🎬 Premiere-Ready:** Generates standard `.srt` files that can be imported directly into Adobe Premiere Pro, DaVinci Resolve, or VLC.

---

## 🛠️ Prerequisites

*   **OS:** Windows 10 or 11 (64-bit)
*   **Hardware:** An NVIDIA GPU (for CUDA acceleration)
*   **Internet Connection:** Required for the initial setup to download the whisper.cpp binaries and models.

---

## 🚀 Setup & Installation

1.  **Download this Repository:** Clone or download this repository to a folder on your computer.
2.  **Run the Setup:**
    *   Double-click `setup_transcribe.bat`.
    *   This script will automatically download the required precompiled CUDA binaries, extract them, and download the default `ggml-medium.bin` model (~500 MB) from Hugging Face.

---

## 📖 How to Use

### Method 1: Simple Drag-and-Drop (Recommended)

1.  Find your audio file (e.g., `.mp3`, `.wav`) or video file (e.g., `.mp4`, `.mkv`).
2.  **Drag and drop** the file directly onto **`transcribe.bat`**.
3.  A command window will open, show transcription progress using your GPU, and close when done.
4.  Your `.srt` subtitle file will appear in the **same folder** as your source media file!

### Method 2: Advanced PowerShell Command

If you want to use a different model size (e.g., the smaller `base` model for speed, or the massive `large-v3` model for accuracy):

1.  Open PowerShell in this folder.
2.  Run the script with the path to your file and your chosen model:
    ```powershell
    .\transcribe.ps1 -FilePath "C:\Path\To\your-audio.mp3" -Model "base"
    ```
    *Available models: `tiny`, `base`, `small`, `medium`, `large`, `large-v3` (it will download automatically on first use).*

---

## 📁 Repository Structure

*   `setup_transcribe.bat` — Automates zip extraction and downloads default model.
*   `transcribe.bat` — Simple CLI drag-and-drop runner for `medium` model.
*   `transcribe.ps1` — Advanced PowerShell runner with model selector.
*   `.gitignore` — Prevents uploading large binaries (DLLs, models, and audio files) to git.

---

## ⚖️ License & Credits

*   Built on top of [ggml-org/whisper.cpp](https://github.com/ggml-org/whisper.cpp) licensed under the MIT License.
*   Models are downloaded from [HuggingFace (ggerganov/whisper.cpp)](https://huggingface.co/ggerganov/whisper.cpp).
