#!/bin/bash

# Exit on any error
set -e

# Define source and destination directories
SRC_DIR="$(pwd)"
DEST_DIR="$HOME"

# Copy .bashrc
if [ -f "$SRC_DIR/.bashrc" ]; then
    echo "Copying .bashrc to $DEST_DIR/.bashrc"
    cp "$SRC_DIR/.bashrc" "$DEST_DIR/.bashrc"
else
    echo "Warning: .bashrc not found in $SRC_DIR"
fi

# Copy .kali-theme
# Note: Ensure Oh My Posh is installed and configured to use .kali-modify.omp.json
if [ -f "$SRC_DIR/.kali-modify.omp.json" ]; then
    echo "Copying .kali-modify.omp.json to $DEST_DIR/.kali-modify.omp.json"
    cp "$SRC_DIR/.kali-modify.omp.json" "$DEST_DIR/.kali-modify.omp.json"
else
    echo "Warning: .kali-modify.omp.json not found in $SRC_DIR"
fi

# Copy .tmux.conf
if [ -f "$SRC_DIR/.tmux.conf" ]; then
    echo "Copying .tmux.conf to $DEST_DIR/.tmux.conf"
    cp "$SRC_DIR/.tmux.conf" "$DEST_DIR/.tmux.conf"
else
    echo "Warning: .tmux.conf not found in $SRC_DIR"
fi

# Copy .config directory (including lazygit and nvim folders)
if [ -d "$SRC_DIR/.config" ]; then
    echo "Copying .config directory to $DEST_DIR/.config"
    # Create .config directory if it doesn't exist
    mkdir -p "$DEST_DIR/.config"
    # Copy entire .config directory, preserving structure
    cp -r "$SRC_DIR/.config/." "$DEST_DIR/.config/"
else
    echo "Warning: .config directory not found in $SRC_DIR"
fi

echo "Dotfiles setup completed!"
