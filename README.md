# 🎤 Whisper Windows GPU Transcriber

A lightweight, portable, and GPU-accelerated setup for transcribing audio and video files directly into SRT subtitles on Windows. It uses the highly optimized [whisper.cpp](https://github.com/ggml-org/whisper.cpp) port with NVIDIA CUDA (cuBLAS) acceleration.

No complex Python environments, PyTorch downloads, or installations are required. Just drag, drop, and transcribe.

---

## 🎬 Why I Made This (The Backstory)

Hey! I'm Amogh. I make videos, and generating subtitles for them was always a tedious chore. I wanted to run OpenAI's Whisper locally on my PC to save time and keep my files private, but setting up Python, configuring virtual environments, downloading PyTorch (which is huge), and troubleshooting CUDA drivers was a massive headache.

I put this custom setup together to bypass all that friction. It wraps the raw, high-performance C++ implementation of Whisper into simple, portable Windows scripts. Now, I can just drag and drop my audio or video files and get ready-to-use `.srt` subtitles in seconds. I'm sharing this here hoping it saves other creators and editors just as much time as it saves me!

---

## ✨ Features

*   **⚡ GPU-Accelerated:** Harnesses your NVIDIA GPU (CUDA) for blazing-fast transcription.
*   **🖱️ Drag-and-Drop simplicity:** Drag any audio or video file directly onto `transcribe.bat` to instantly generate subtitles.
*   **📦 1-Click Automated Setup:** Run `setup_transcribe.bat` once. It automatically downloads the precompiled CUDA binaries and the AI models for you.
*   **⚙️ Custom Model Selector (`transcribe.ps1`):** An advanced PowerShell script that lets you choose between different model sizes (`tiny` to `large-v3`) based on your speed and accuracy needs.
*   **🎬 Premiere & DaVinci Ready:** Generates standard, clean `.srt` subtitle files that import flawlessly into Adobe Premiere Pro, DaVinci Resolve, or VLC.

---

## 🛠️ Prerequisites

*   **Operating System:** Windows 10 or 11 (64-bit).
*   **Hardware:** An NVIDIA GPU (for CUDA acceleration).
*   **NVIDIA Drivers:** Make sure your graphics drivers are up to date so they support CUDA 12.

---

## 🚀 Setup & Installation

1.  **Download this Repository:** Click the green **Code** button above and download the ZIP (or clone it using git).
2.  **Run the Setup:**
    *   Double-click **`setup_transcribe.bat`**.
    *   The script will automatically download the official precompiled CUDA binaries, extract them, and download the default `ggml-medium.bin` model (~1.5 GB) from Hugging Face.
    *   *That's it! You're ready to transcribe.*

---

## 📖 How to Use

### Method 1: Drag-and-Drop (easiest)
1. Find your video or audio file in File Explorer.
2. **Drag and drop** it directly onto **`transcribe.bat`**.
3. A terminal window will pop up showing the GPU loading and transcription progress.
4. Once done, the window closes, and your `.srt` file will be generated in the **same folder** as your source media file!

### Method 2: Advanced PowerShell Command
If you want to use a different model size for more speed or better accuracy:
1. Open PowerShell in this folder.
2. Run the script with the path to your file and your chosen model:
    ```powershell
    .\transcribe.ps1 -FilePath "C:\Path\To\your-video.mp4" -Model "base"
    ```
    *(The script will automatically download the selected model on its first run).*

---

## 📊 Model Comparison Guide

Here is a quick reference guide on which model to choose when using `transcribe.ps1`:

| Model Size | File Size | Speed | Accuracy | Best For... |
| :--- | :--- | :--- | :--- | :--- |
| **`tiny`** | ~75 MB | ⚡ Blazing | Basic | Speed testing or clean, clear English voiceovers. |
| **`base`** | ~140 MB | 🚀 Very Fast | Good | A great balance of speed for standard dialogue. |
| **`small`** | ~460 MB | 🚄 Fast | Great | High-speed transcriptions with low error rates. |
| **`medium`** | ~1.5 GB | ⏱️ Moderate | Excellent | **(Default)** Fantastic accuracy, supports multi-language audio. |
| **`large-v3`** | ~3.0 GB | 🐢 Slower | Maximum | The absolute best transcription quality; works well with accents. |

---

## ⚙️ How to Import Subtitles to Video Editors

### **Adobe Premiere Pro**
1. Go to **File → Import** and select your generated `.srt` file.
2. Drag the imported subtitle item from your Project panel directly onto your Timeline.
3. Premiere will create a dedicated Captions track. You can style the font, size, and color in the **Essential Graphics** panel.

### **DaVinci Resolve**
1. Go to **File → Import → Subtitle...** and select the `.srt` file.
2. Drag it onto your timeline above your video track.
3. Customize the style under the **Inspector** tab on the top-right.

---

## 💡 Troubleshooting & FAQ

#### **Why did the console open and close instantly?**
This usually means a required file is missing or your GPU driver is outdated. Open a command prompt inside your folder and run `transcribe.bat "your-file.mp3"` manually to read the error output.

#### **Does it work with non-English languages?**
Yes! The default `medium` model is a multilingual model. It will automatically detect the language being spoken and transcribe it.

#### **Can I use this without an NVIDIA GPU?**
This repository is pre-configured specifically for NVIDIA GPUs (using CUDA DLLs). Running it on an AMD GPU, Intel GPU, or a CPU-only laptop is not supported out of the box and will lead to initialization errors.

---

## ⚖️ License & Credits

*   Built on top of the incredible C/C++ port [ggml-org/whisper.cpp](https://github.com/ggml-org/whisper.cpp) (MIT License).
*   Models are hosted and downloaded from [HuggingFace (ggerganov/whisper.cpp)](https://huggingface.co/ggerganov/whisper.cpp).
