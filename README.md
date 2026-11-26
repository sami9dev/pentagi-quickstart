# PentAGI 1-Command Setup & Launcher

Quickstart repo to run **PentAGI** on any machine (Windows, Linux, or macOS) with a single command.

---

## 🚀 Quick Start

### 1. Prerequisites
* **Docker Desktop** (or Docker engine) installed and running.

---

### 2. Windows (1-Command)

Open PowerShell or CMD in the cloned folder and run:
```cmd
setup.bat
```
*(Or double-click `setup.bat` in Windows Explorer)*.

---

### 3. Linux / macOS (1-Command)

```bash
chmod +x setup.sh && ./setup.sh
```

---

## 🌐 Web Console Access

Once launched, access the dashboard at:
* **URL:** [https://localhost:8443](https://localhost:8443) *(Accept the self-signed SSL certificate in browser)*
* **Default Login:** `admin@pentagi.com`
* **Default Password:** `admin`

---

## ⚙️ Configuration (.env)

The setup script automatically initializes `.env` from `.env.example`.
To change or add API keys:
* Open `.env`
* Set `GEMINI_API_KEY=your_key` or `OPEN_AI_KEY=your_key`
* Restart with `docker compose restart pentagi`

---

## 🛑 Stop PentAGI

```bash
docker compose down
```
