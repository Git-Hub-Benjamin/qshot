#!/bin/bash
# Quick installation script for QShot

set -e

echo "Installing QShot - QR Code Screen Scanner"
echo "=========================================="
echo ""

# Check if running on Linux
if [[ "$OSTYPE" != "linux-gnu"* ]]; then
    echo "Error: This script is for Linux only"
    exit 1
fi

# Install dependencies
echo "Installing dependencies..."
sudo apt install -y zbar-tools kde-spectacle wl-clipboard libnotify-bin

# Create bin directory
echo "Setting up directories..."
mkdir -p ~/bin
mkdir -p ~/.local/share/applications

# Copy files
echo "Installing files..."
cp qr-scanner.sh ~/bin/
chmod +x ~/bin/qr-scanner.sh

cp qr-scanner.desktop ~/.local/share/applications/
chmod +x ~/.local/share/applications/qr-scanner.desktop

# Update path in desktop file for current user
sed -i "s|/home/benji/bin/qr-scanner.sh|$HOME/bin/qr-scanner.sh|g" ~/.local/share/applications/qr-scanner.desktop

# Configure keyboard shortcut
echo "Configuring keyboard shortcut..."
kwriteconfig5 --file kglobalshortcutsrc --group "qr-scanner.desktop" --key "_k_friendly_name" "QR Code Scanner"
kwriteconfig5 --file kglobalshortcutsrc --group "qr-scanner.desktop" --key "_launch" "Meta+Shift+Q,none,QR Code Scanner"

# Update desktop database
update-desktop-database ~/.local/share/applications/ 2>/dev/null || true

echo ""
echo "✅ Installation complete!"
echo ""
echo "To activate the keyboard shortcut:"
echo "  1. Log out and log back in, OR"
echo "  2. Go to System Settings → Shortcuts → Custom Shortcuts"
echo ""
echo "Usage: Press Meta+Shift+Q to scan a QR code from your screen"
echo ""
