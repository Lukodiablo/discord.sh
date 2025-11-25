#!/bin/bash

DISCORD_URL="https://discordapp.com/api/download?platform=linux&format=deb"
TEMP_DEB="/tmp/discord-latest.deb"

set -e

# Download latest Discord .deb
echo "Downloading latest Discord package..."
if ! wget -O "$TEMP_DEB" "$DISCORD_URL"; then
    echo "❌ Failed to download Discord .deb package."
    exit 1
fi

# Remove old Discord install
echo "Removing old Discord installation..."
if ! sudo apt remove -y discord; then
    echo "⚠️ Discord removal failed or Discord was not installed. Continuing..."
fi

# Install new package
echo "Installing new Discord package..."
if ! sudo apt install -y "$TEMP_DEB"; then
    echo "❌ Failed to install Discord .deb package."
    rm -f "$TEMP_DEB"
    exit 2
fi

# Clean up
echo "Cleaning up temporary files..."
if ! rm -f "$TEMP_DEB"; then
    echo "⚠️ Failed to remove temporary .deb file."
fi

echo "✅ Discord has been updated to the latest version!"