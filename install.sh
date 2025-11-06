#!/usr/bin/env bash
set -e

REQUIRED=(ffmpeg zenity notify-send)
MISSING=()

echo "Checking dependencies..."
for cmd in "${REQUIRED[@]}"; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    MISSING+=("$cmd")
  fi
done

if [ ${#MISSING[@]} -ne 0 ]; then
  echo "Missing: ${MISSING[*]}"
  read -p "Install missing packages now? [y/N] " yn
  if [[ "$yn" =~ ^[Yy]$ ]]; then
    sudo apt update
    sudo apt install -y "${MISSING[@]}"
  else
    echo "Please install dependencies before using the scripts."
    exit 1
  fi
fi

mkdir -p ~/.local/share/nemo/scripts
cp scripts/aac2flac_replace scripts/aac2flac_mkv scripts/toaac_replace scripts/toaac_mp4 ~/.local/share/nemo/scripts/
chmod +x ~/.local/share/nemo/scripts/aac2flac_replace
chmod +x ~/.local/share/nemo/scripts/aac2flac_mkv
chmod +x ~/.local/share/nemo/scripts/toaac_replace
chmod +x ~/.local/share/nemo/scripts/toaac_mp4

echo "Installed scripts to ~/.local/share/nemo/scripts"
echo "Restart Nemo or open a new file manager window; then right-click -> Scripts -> choose script."
