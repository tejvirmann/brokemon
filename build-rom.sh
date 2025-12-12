#!/bin/bash
# Brokemon GBA Build Script

# Set environment variables
export DEVKITPRO=/opt/devkitpro
export DEVKITARM=$DEVKITPRO/devkitARM

# Navigate to pokeemerald directory
cd "$(dirname "$0")/pokeemerald"

# Build the ROM
echo "Building Brokemon ROM..."
make -j4

# Check if build was successful
if [ -f "pokeemerald.gba" ]; then
    echo "✅ Build successful!"
    echo "ROM location: $(pwd)/pokeemerald.gba"
    echo "Size: $(ls -lh pokeemerald.gba | awk '{print $5}')"
    
    # Copy to web app public folder (if needed)
    # cp pokeemerald.gba ../public/roms/brokemon.gba
else
    echo "❌ Build failed!"
    exit 1
fi
