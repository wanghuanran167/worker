<div align="center">

# 🦞 NÜWA Studio

**Distill how anyone thinks, then put them to work as your personal AI team. One person, one company.**

[![License: MIT](https://img.shields.io/badge/License-MIT-3ad8ff.svg)](./LICENSE)
[![Node](https://img.shields.io/badge/Node-%3E%3D18-4a7dff.svg)](https://nodejs.org)
![Status](https://img.shields.io/badge/status-beta-9b7bff.svg)

English · [中文](./README.md)

</div>

---

## What is this

NÜWA is a local-first AI studio that does two things and connects them:

1. **Distill** anyone's way of thinking — from public information, or from chat logs, articles and notes you upload — into a "mind profile": mental models, decision heuristics, expression DNA, and workflow.
2. **Put it to work** — load that profile onto any AI (OpenAI / Claude / DeepSeek / Gemini / local Ollama) and have it write, reply, and reason in that person's voice. Multiple distilled personas can even collaborate inside a "virtual office".

In one line: **Your AI company, staffed by anyone you distill.**

> What's created here isn't a person. It's a mirror.

## ✨ Features

- 🧠 **Two distillation modes** — distill public figures online, or upload material to distill people around you / yourself
- 🔌 **Bring any AI** — OpenAI, Claude, DeepSeek, Gemini, local Ollama; unified backend calls, no CORS issues
- ⚡ **Load persona, assign tasks** — personas and models are decoupled and freely combinable
- 🏢 **Virtual office** — see what each persona is doing in real time: idle / thinking / working / replying, with custom avatars
- 🤝 **Multi-persona collaboration** — ideate → execute → critique → revise
- 💬 **Channels** — Telegram, WeChat (Work/Official webhook + personal via wechaty)
- 🦞 **Export to openclaw** — generate SOUL.md and more in one click
- 🔑 **Bring-your-own-key** — visitors enter their own API keys, stored locally; safe for public sharing

## 🚀 Quick start

Requires [Node.js](https://nodejs.org) 18+.

```bash
git clone https://github.com/yourname/nuwa-studio.git
cd nuwa-studio
npm install
cp .env.example .env   # add the API keys you have
npm start
```

Open `http://localhost:8788` — `/` is the landing page, `/app` is the studio.

> Zero-cost trial: install [Ollama](https://ollama.com) for local models, no key needed.

## 🏗 Architecture

Node.js + Express backend, vanilla HTML/CSS/JS frontend (no build step). Zero runtime dependencies beyond express. All AI calls go through the backend to bypass browser CORS — that's what makes "bring any API" work.

## 🙏 Credits

- Distillation methodology pays tribute to [alchaincyf/nuwa-skill](https://github.com/alchaincyf/nuwa-skill) (MIT).
- Channel & persona integration takes inspiration from [openclaw](https://github.com/openclaw/openclaw).

## ⚖️ Ethics

Distilling real living people involves privacy and personality rights. Use only with legitimate reason; never impersonate or mislead. Personas are mirrors, not the people themselves.

## 📄 License

[MIT](./LICENSE)
