#!/usr/bin/env bash
set -euo pipefail

# Bootstrap only for a Linux machine with a compatible NVIDIA GPU and driver.
# This script does NOT provision cloud compute or install a GPU driver.

command -v git >/dev/null 2>&1 || { echo 'Git is required.' >&2; exit 1; }
command -v python3 >/dev/null 2>&1 || { echo 'Python 3 is required.' >&2; exit 1; }
command -v nvidia-smi >/dev/null 2>&1 || { echo 'No NVIDIA GPU driver detected; this script cannot create a cloud GPU.' >&2; exit 1; }

if [ ! -d ComfyUI ]; then git clone https://github.com/comfyanonymous/ComfyUI.git; fi
python3 -m venv .venv
. .venv/bin/activate
python -m pip install --upgrade pip
pip install -r ComfyUI/requirements.txt

echo 'Dependencies installed. Start locally with:'
echo 'source .venv/bin/activate && cd ComfyUI && python main.py --listen 127.0.0.1'
echo 'Do not expose this server publicly without authentication and HTTPS.'
