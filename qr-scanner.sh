#!/bin/bash
# QR Code Scanner for KDE Plasma Wayland
# Captures a screen region and opens detected QR code URLs in the browser

# Temporary file for the screenshot
TEMP_FILE=$(mktemp /tmp/qr-screenshot-XXXXXX.png)

# Cleanup function
cleanup() {
    rm -f "$TEMP_FILE"
}
trap cleanup EXIT

# Use spectacle (KDE's screenshot tool) to capture a region
# -r = rectangular region selection
# -b = background mode (no GUI window)
# -n = no notification
# -o = output file
spectacle -r -b -n -o "$TEMP_FILE"

# Check if screenshot was taken (user might have cancelled)
if [ ! -s "$TEMP_FILE" ]; then
    notify-send "QR Scanner" "Screenshot cancelled or failed" -i dialog-warning
    exit 1
fi

# Detect QR code using zbarimg
QR_CONTENT=$(zbarimg --quiet --raw "$TEMP_FILE" 2>/dev/null)

# Check if QR code was found
if [ -z "$QR_CONTENT" ]; then
    notify-send "QR Scanner" "No QR code detected in selection" -i dialog-error
    exit 1
fi

# Trim whitespace
QR_CONTENT=$(echo "$QR_CONTENT" | tr -d '\n' | xargs)

# Show notification with detected content
notify-send "QR Scanner" "Detected: $QR_CONTENT" -i dialog-information

# Check if it's a URL and open in browser
if [[ "$QR_CONTENT" =~ ^https?:// ]]; then
    xdg-open "$QR_CONTENT"
elif [[ "$QR_CONTENT" =~ ^www\. ]]; then
    xdg-open "https://$QR_CONTENT"
else
    # For non-URL content, copy to clipboard and notify
    echo -n "$QR_CONTENT" | wl-copy
    notify-send "QR Scanner" "Content copied to clipboard (not a URL):\n$QR_CONTENT" -i dialog-information
fi
