# 🧠 Vision Lab — Local Offline AI Workstation

### Powered by Gemma 4 · Ollama · Open WebUI

> A fully offline, privacy-first AI workstation that runs on your local machine — no cloud, no API keys, no subscriptions. Chat, analyze images, extract handwritten text via OCR, summarize documents, and reason through complex problems — all without an internet connection.

---

## 📑 Table of Contents

1. [Introduction](#-introduction)
2. [Key Features](#-key-features)
3. [System Architecture](#-system-architecture)
4. [Hardware Requirements](#-hardware-requirements)
5. [Software Prerequisites](#-software-prerequisites)
6. [Setup & Installation](#-setup--installation)
   - [Step 1 — Install Ollama](#step-1--install-ollama)
   - [Step 2 — Install Python](#step-2--install-python)
   - [Step 3 — Clone This Repository](#step-3--clone-this-repository)
   - [Step 4 — Run the Automated Installer](#step-4--run-the-automated-installer)
   - [Step 5 — (Alternative) Manual Installation](#step-5--alternative-manual-installation)
7. [Running the Workstation](#-running-the-workstation)
   - [Quick Launch (Recommended)](#quick-launch-recommended)
   - [Manual Launch](#manual-launch)
8. [Expanding the Context Window](#-expanding-the-context-window)
9. [How to Use](#-how-to-use)
10. [Use Cases](#-use-cases)
11. [Advantages](#-advantages)
12. [Known Limitations](#-known-limitations)
13. [Testing Checklist](#-testing-checklist)
14. [Troubleshooting](#-troubleshooting)
15. [Future Enhancements](#-future-enhancements)
16. [Project Structure](#-project-structure)
17. [License](#-license)

---

## 📖 Introduction

This project delivers a **complete local AI system** that mirrors the capabilities of cloud-based AI assistants like ChatGPT — but runs entirely on your own hardware. It combines three open-source components:

| Component      | Role                                              |
| -------------- | ------------------------------------------------- |
| **Ollama**     | Model runtime engine — loads and runs AI models   |
| **Gemma 4**    | Google's open-weight AI model — the brain         |
| **Open WebUI** | Browser-based chat interface — the face           |

All data stays on your machine. No telemetry. No cloud calls. Fully air-gappable after the initial setup.

---

## ✨ Key Features

| Feature                        | Description                                              |
| ------------------------------ | -------------------------------------------------------- |
| 💬 **Offline AI Chat**          | Full conversational AI — works without internet          |
| 🖼️ **Image Analysis**          | Upload images for visual understanding and description   |
| ✍️ **Handwritten OCR**          | Extract text from photos of handwritten notes            |
| 📐 **Diagram Review**           | Analyze architecture, engineering, and UML diagrams      |
| 📄 **Document Summarization**   | Condense long documents and research papers              |
| 💻 **Code Assistance**          | Write, review, explain, and debug code                   |
| 🧠 **Reasoning & Analysis**     | Complex multi-step reasoning and logical analysis        |
| 🔒 **Full Privacy**             | Zero data leaves your machine                            |

---

## 🏗️ System Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                      USER (Browser)                         │
│                   http://localhost:8080                      │
└────────────────────────┬────────────────────────────────────┘
                         │  HTTP
                         ▼
┌─────────────────────────────────────────────────────────────┐
│                      Open WebUI                             │
│               (Chat Interface Layer)                        │
│       Image Upload  ·  Chat  ·  Document Analysis           │
└────────────────────────┬────────────────────────────────────┘
                         │  REST API → 127.0.0.1:11434
                         ▼
┌─────────────────────────────────────────────────────────────┐
│                        Ollama                               │
│               (Model Runtime Engine)                        │
│            Model Loading  ·  Inference                      │
└────────────────────────┬────────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────┐
│                    Gemma 4 Model                            │
│                (AI Processing Core)                         │
│     Reasoning  ·  Vision  ·  OCR  ·  Summarization         │
└─────────────────────────────────────────────────────────────┘
```

**Data Flow:**

```
User → Open WebUI → Ollama API (localhost) → Gemma 4 → Response → Open WebUI → User
```

> 🔒 All communication is strictly on `127.0.0.1` — nothing leaves your machine.

---

## 💻 Hardware Requirements

### Minimum Specifications

| Component | Requirement                    |
| --------- | ------------------------------ |
| **CPU**   | 4-core processor               |
| **RAM**   | 8 GB (16 GB strongly recommended) |
| **Storage** | 20 GB free disk space        |
| **GPU**   | Not required (CPU-only mode supported) |

### Recommended Specifications

| Component | Requirement                    |
| --------- | ------------------------------ |
| **CPU**   | 8-core processor or better     |
| **RAM**   | 16 GB or higher                |
| **GPU**   | NVIDIA with 6 GB+ VRAM        |
| **Storage** | SSD with 30 GB+ free space   |

> 💡 **Tip:** A dedicated GPU dramatically improves response speed. NVIDIA GPUs with CUDA support are recommended. AMD ROCm is also supported on Linux.

---

## 📋 Software Prerequisites

Before you begin, ensure the following are installed on your system:

| Software     | Version   | Download Link                                      |
| ------------ | --------- | -------------------------------------------------- |
| **OS**       | Windows 10/11 or Linux | —                                       |
| **Ollama**   | Latest    | [ollama.com/download](https://ollama.com/download) |
| **Python**   | 3.10+     | [python.org/downloads](https://www.python.org/downloads/) |
| **Git**      | Any       | [git-scm.com](https://git-scm.com/) *(optional)*  |

---

## 🚀 Setup & Installation

### Step 1 — Install Ollama

1. Go to [https://ollama.com/download](https://ollama.com/download)
2. Download and run the installer for your OS
3. Follow the on-screen instructions
4. Verify the installation by opening a terminal and running:

```bash
ollama --version
```

You should see output like `ollama version 0.x.x`.

---

### Step 2 — Install Python

1. Go to [https://www.python.org/downloads/](https://www.python.org/downloads/)
2. Download **Python 3.10 or later**
3. During installation, **check the box** that says:

   > ✅ Add Python to PATH

4. Verify the installation:

```bash
python --version
```

You should see `Python 3.10.x` or higher.

---

### Step 3 — Clone This Repository

```bash
git clone https://github.com/Souvik-Ghost/vision-lab.git
cd vision-lab
```

Or download and extract the ZIP file manually.

---

### Step 4 — Run the Automated Installer

> ⚠️ **This step requires an internet connection** to download the AI model (~3-5 GB) and install Open WebUI. After this one-time setup, the system runs fully offline.

Open **PowerShell as Administrator** and run:

```powershell
# Allow script execution for this session
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

# Run the installer
.\install.ps1
```

**The installer will automatically:**

1. ✅ Verify Ollama is installed
2. ✅ Verify Python 3.10+ is installed
3. ✅ Install Open WebUI via `pip`
4. ✅ Download the Gemma 4 model (`gemma3:4b`)
5. ✅ Create a custom model (`gemma-4-vision`) with a 32K context window

**Optional flags:**

```powershell
# Skip model download (if you already have the model)
.\install.ps1 -SkipModelPull

# Skip Open WebUI installation (if already installed)
.\install.ps1 -SkipOpenWebUI
```

---

### Step 5 — (Alternative) Manual Installation

If you prefer to set things up manually, follow these steps:

**a) Download the Gemma 4 model:**

```bash
ollama pull gemma3:4b
```

**b) Install Open WebUI:**

```bash
pip install open-webui
```

**c) Create the custom model with extended context window:**

```bash
ollama create gemma-4-vision -f Modelfile
```

**d) Verify the model is available:**

```bash
ollama list
```

You should see both `gemma3:4b` and `gemma-4-vision` listed.

---

## ▶️ Running the Workstation

### Quick Launch (Recommended)

**Windows:** Simply **double-click** the `start.bat` file, or run from terminal:

```bat
start.bat
```

**Linux / macOS:**

```bash
chmod +x start.sh   # first time only
./start.sh
```

This will:

1. Verify Ollama is available
2. Start the Ollama service in the background
3. Launch Open WebUI
4. Auto-open your browser to the interface

Then open your browser and navigate to:

### 🌐 **[http://localhost:8080](http://localhost:8080)**

> 📌 On first launch, Open WebUI will ask you to create a local admin account. This is stored locally on your machine.

---

### Manual Launch

If you prefer to start each component manually:

**Terminal 1 — Start Ollama:**

```bash
ollama serve
```

**Terminal 2 — Start Open WebUI:**

```bash
open-webui serve
```

Then open [http://localhost:8080](http://localhost:8080) in your browser.

---

## 📏 Expanding the Context Window

By default, models in Ollama use a 2,048-token context window. This project includes a `Modelfile` that expands it to **32,768 tokens**, allowing you to work with much larger documents.

The custom model `gemma-4-vision` is created automatically during installation. To use it:

1. Open Open WebUI in your browser
2. Click the **model selector** dropdown at the top
3. Choose **`gemma-4-vision`**

To manually recreate or modify the model:

```bash
# Edit the Modelfile if needed, then run:
ollama create gemma-4-vision -f Modelfile
```

**Modelfile contents:**

```
FROM gemma3:4b
PARAMETER num_ctx 32768
PARAMETER temperature 0.7

SYSTEM """You are a helpful, accurate, and privacy-focused AI assistant running entirely on the user's local machine. You excel at reasoning, code assistance, document analysis, and image understanding. Always provide clear, well-structured responses."""
```

> 💡 You can adjust `num_ctx` to any value (e.g., `8192`, `16384`, `65536`) depending on your available RAM. The `temperature` parameter controls response creativity (0.0 = deterministic, 1.0 = more creative).

---

## 🎯 How to Use

### Chat with the AI

1. Open [http://localhost:8080](http://localhost:8080)
2. Select your model (`gemma3:4b` or `gemma-4-vision`)
3. Type your message and press Enter
4. The AI responds in real-time, streamed to your browser

### Analyze an Image

1. Click the **attachment/upload** icon in the chat input
2. Select an image file from your computer
3. Type a prompt like: *"What do you see in this image?"*
4. The model will describe and analyze the image content

### OCR — Extract Handwritten Text

1. Upload a photo of handwritten text
2. Prompt: *"Extract all the handwritten text from this image"*
3. The model will return the digitized text

### Summarize a Document

1. Paste the full document text into the chat (use `gemma-4-vision` for large docs)
2. Prompt: *"Summarize the key points of this document"*
3. Receive a structured summary

### Code Assistance

1. Paste code or describe what you need
2. Prompt: *"Review this code and suggest improvements"* or *"Write a Python function that..."*
3. Get code generation, review, and debugging help

---

## 🌍 Use Cases

- 📚 **Research** — Analyze and summarize academic papers offline
- 🏢 **Enterprise** — Audit sensitive internal documents without cloud exposure
- 📐 **Engineering** — Review architecture and engineering diagrams
- ✍️ **Digitization** — OCR handwritten notes into editable text
- 🎓 **Education** — AI tutoring and homework assistance
- 🔒 **Security** — Secure internal AI chatbot for classified workflows
- 💻 **Development** — Local code assistant without sending code to the cloud

---

## ✅ Advantages

| Advantage              | Details                                              |
| ---------------------- | ---------------------------------------------------- |
| 🔌 **Fully Offline**    | No internet required after initial setup             |
| 💰 **Zero Cost**        | No API fees, no subscriptions, no usage limits       |
| 🔒 **Maximum Privacy**  | All data stays on your local machine                 |
| ⚙️ **Customizable**     | Tune context window, temperature, and parameters     |
| 🖥️ **Local Hardware**  | Runs on consumer-grade PC hardware                   |
| 🌐 **Browser-Based**   | No desktop app needed — works in any modern browser  |
| 📦 **Portable**         | Can be set up on air-gapped machines                 |

---

## ⚠️ Known Limitations

| Limitation                     | Workaround / Notes                                  |
| ------------------------------ | --------------------------------------------------- |
| Requires 8 GB+ RAM             | Close other applications to free memory             |
| Slower without GPU              | Use a smaller model or reduce `num_ctx`             |
| Initial download is large       | ~3-5 GB for the model (one-time)                    |
| Not as fast as cloud APIs       | Expected — local inference trades speed for privacy |
| Model quality vs GPT-4          | Gemma 4 is excellent for its size but smaller than proprietary models |

---

## 🧪 Testing Checklist

After setup, run through these tests to verify everything works:

| # | Test                          | How to Test                                                | Expected Result                          |
|---|-------------------------------|------------------------------------------------------------|------------------------------------------|
| 1 | **Chat Response**             | Send: *"Hello, who are you?"*                              | Coherent, relevant response              |
| 2 | **Image Upload**              | Upload any photo and ask *"Describe this image"*           | Accurate description of image contents   |
| 3 | **OCR Extraction**            | Upload handwritten notes, ask to extract text              | Readable text output                     |
| 4 | **Long Document**             | Paste a 2000+ word document, ask for summary               | Structured summary (use `gemma-4-vision`)|
| 5 | **Offline Mode**              | Disconnect WiFi/Ethernet, repeat test 1                    | System works identically                 |
| 6 | **Code Generation**           | Ask: *"Write a Python function to sort a list"*            | Working code output                      |
| 7 | **Reasoning**                 | Ask a multi-step logic puzzle                              | Step-by-step reasoning                   |

---

## 🔧 Troubleshooting

### "Ollama is not recognized"

Ollama is not in your system PATH. Reinstall Ollama or add its installation directory to your PATH environment variable.

### "Connection refused" on localhost:8080

Open WebUI isn't running. Make sure you started it with `open-webui serve` or `start.bat`.

### "Model not found"

The model hasn't been pulled yet. Run:
```bash
ollama pull gemma3:4b
```

### Slow responses

- Ensure no other heavy applications are consuming RAM/CPU
- If using CPU-only mode, responses will be slower — this is expected
- Reduce `num_ctx` in the Modelfile to lower memory usage

### "CUDA out of memory"

Your GPU doesn't have enough VRAM for the model. Options:
1. Use a smaller model
2. Reduce `num_ctx`
3. Set `OLLAMA_NUM_GPU=0` to force CPU-only mode

### Open WebUI won't install via pip

Try upgrading pip first:
```bash
python -m pip install --upgrade pip
pip install open-webui
```

---

## 🔮 Future Enhancements

- 🎙️ Voice assistant integration (speech-to-text + TTS)
- 🤖 Multi-agent workflows with tool use
- 🔗 Local REST API for custom application integration
- 📖 RAG (Retrieval-Augmented Generation) knowledge base with local documents
- 🌐 Web automation and browsing tools
- 📊 Data analysis and visualization pipelines

---

## 📁 Project Structure

```
vision-lab/
├── .gitignore         # Git ignore rules
├── README.md          # This file — full project documentation
├── Modelfile          # Ollama model config (32K context, system prompt)
├── install.ps1        # Automated setup script (PowerShell)
├── start.bat          # One-click launcher (Windows)
└── start.sh           # One-click launcher (Linux / macOS)
```

---

## 📄 License

This project is open for personal and educational use.

**Gemma 4** is released under Google's [Gemma Terms of Use](https://ai.google.dev/gemma/terms). Please review and comply with the terms before deployment.

---

<p align="center">
  <strong>Built for privacy · Built for performance · Built to run offline</strong><br>
  🧠 Vision Lab — Your Local AI Workstation
</p>
