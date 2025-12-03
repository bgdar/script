#!/bin/bash

# Folder default Screenshot
SHOT_DIR="$HOME/Pictures/ScreenShots/"

# Pastikan folder ada
mkdir -p "$SHOT_DIR"

# Nama file dengan timestamp
FILE="$SHOT_DIR/screenshot_$(date +%Y-%m-%d_%H-%M-%S).png"

# Screenshot area menggunakan maim
maim -s "$FILE"

# Jika file tidak dibuat (user cancel selection), exit
if [ ! -f "$FILE" ]; then
    notify-send "Screenshot dibatalkan."
    exit 1
fi

# Copy gambar ke clipboard
xclip -selection clipboard -t image/png -i "$FILE"

# Notifikasi 
notif-send "Screenshot" "Saved to:\n$FILE\nCopied to clipboard!"

# Sound (opsional)
paplay /usr/share/sounds/freedesktop/stereo/camera-shutter.oga 2>/dev/null \
  || canberra-gtk-play --id="camera-shutter" 2>/dev/null

