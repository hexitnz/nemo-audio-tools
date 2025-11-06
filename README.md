# Nemo AAC ↔ FLAC / AAC scripts

Right-click Nemo scripts to convert audio streams in video files.

## Provided scripts (put into ~/.local/share/nemo/scripts):

- **aac2flac_replace** — Convert audio to FLAC (16-bit, 48 kHz) and replace original file.
- **aac2flac_mkv** — Convert audio to FLAC (16-bit, 48 kHz) and create a new .mkv (original kept).
- **toaac_replace** — Convert non-AAC audio streams (FLAC/WAV/PCM etc.) to AAC (192 kb/s, 48 kHz) and replace original.
- **toaac_mp4** — Convert non-AAC audio to AAC and create a new .mp4 (original kept).

All scripts preserve video streams, subtitles, metadata and chapters, and show a Zenity progress window.

## Installation

Extract the archive and run the included installer:

```bash
tar -xzf nemo-aac2flac-scripts.tar.gz
cd nemo-aac2flac-scripts
./install.sh
```

Installer will check for dependencies (, , ) and offer to install them on Debian/Ubuntu-based systems.

## Notes

- Option A policy: scripts will transcode non-AAC audio (FLAC/WAV/etc.) to AAC when using `toaac_*` scripts. Existing AAC streams may also be re-encoded to AAC if you use these scripts (intentional to simplify mapping).
- For archival purpose prefer FLAC; for distribution prefer AAC in MP4.
