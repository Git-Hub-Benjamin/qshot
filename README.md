# QShot - QR Code Screen Scanner

A quick and simple QR code scanner for KDE Plasma (Wayland) that lets you scan QR codes directly from your screen.

## Features

- **Global keyboard shortcut**: Press `Meta+Shift+Q` to activate
- **Screen region selection**: Click and drag to select the QR code area (similar to Windows+Shift+S)
- **Automatic URL opening**: Detected URLs open directly in your browser
- **Clipboard integration**: Non-URL content is copied to clipboard
- **Desktop notifications**: Shows what was detected

## Requirements

- Debian/Ubuntu-based Linux with KDE Plasma (Wayland)
- Dependencies:
  - `zbar-tools` - QR code detection
  - `kde-spectacle` - Screenshot tool with region selection
  - `wl-clipboard` - Wayland clipboard support
  - `libnotify-bin` - Desktop notifications

## Installation

1. Install dependencies:
```bash
sudo apt install zbar-tools kde-spectacle wl-clipboard libnotify-bin
```

2. Copy the script to your bin directory:
```bash
mkdir -p ~/bin
cp qr-scanner.sh ~/bin/
chmod +x ~/bin/qr-scanner.sh
```

3. Install the desktop entry:
```bash
mkdir -p ~/.local/share/applications
cp qr-scanner.desktop ~/.local/share/applications/
chmod +x ~/.local/share/applications/qr-scanner.desktop
```

4. Configure the global keyboard shortcut:
```bash
kwriteconfig5 --file kglobalshortcutsrc --group "qr-scanner.desktop" --key "_k_friendly_name" "QR Code Scanner"
kwriteconfig5 --file kglobalshortcutsrc --group "qr-scanner.desktop" --key "_launch" "Meta+Shift+Q,none,QR Code Scanner"
```

5. Update the desktop database:
```bash
update-desktop-database ~/.local/share/applications/
```

6. Log out and log back in, or reload KDE shortcuts from **System Settings → Shortcuts → Custom Shortcuts**

## Usage

1. Press `Meta+Shift+Q` (Windows/Super key + Shift + Q)
2. Your screen will dim and show a crosshair cursor
3. Click and drag to select the area containing the QR code
4. Release to capture
5. If a URL is detected, it opens in your browser automatically
6. If non-URL content is detected, it's copied to your clipboard

## Manual Testing

You can test the script manually without the keyboard shortcut:
```bash
~/bin/qr-scanner.sh
```

## License

MIT

## Author

Created for efficient QR code scanning on Linux with KDE Plasma Wayland.
