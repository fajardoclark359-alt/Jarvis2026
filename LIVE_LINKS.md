# 🌐 OpenJarvis Live Links

## Public Access URLs

| Service | URL | Status |
|---------|-----|--------|
| **🖥️ Dashboard UI** | `https://itchy-dragonfly-23.loca.lt` | Live |
| **🔌 API Server** | `https://jarvis2026-api.loca.lt` | Live |

## How to Access from Anywhere

1. Open your browser on any device
2. Go to: **https://itchy-dragonfly-23.loca.lt**
3. **Click on the page first** (to unlock browser audio/microphone)
4. Start chatting with Jarvis!

## Features

- 🎤 **Voice I/O** — Jarvis speaks (female voice af_heart) and listens via microphone
- 📎 **File attachments** — Word (.docx/.doc), PDF, TXT, MD, CSV
- 🧠 **Smart AI** — NVIDIA Nemotron via NIM Cloud
- 💬 **Multi-language** — Tagalog, English, and more
- 🔊 **Speaking sensor** — Blinking indicator while Jarvis speaks

## Running Locally

```bash
export PATH="$HOME/.local/bin:$PATH"
export NIM_API_KEY="your-nvidia-api-key"
cd /home/hunterx/OpenJarvis
source .venv/bin/activate

jarvis serve --host 127.0.0.1 --port 8000 &
jarvis gui --no-browser --frontend-port 5182 &
```

## Repository

- **GitHub:** https://github.com/fajardoclark359-alt/Jarvis2026
- **Branch:** main

> ⚠️ Live links are temporary — they work while your computer is on and servers are running.