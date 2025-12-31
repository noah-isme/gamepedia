#!/bin/bash
# Script to fix Waydroid visual artifacts (dithering/low quality)

echo "🔧 Applying Waydroid Graphic Fixes..."

# 1. Force Software Rendering (SwiftShader) if hardware is glitches
# This is usually the safest bet for "ugly" dithering on unsupported GPUs
sudo waydroid prop set persist.waydroid.gpu_mode swiftshader

# 2. Set specific graphic properties to avoid format mismatch
sudo waydroid prop set ro.hardware.gralloc default
sudo waydroid prop set ro.hardware.egl swiftshader

echo "🔄 Restarting Waydroid Session..."
waydroid session stop
export WAYLAND_DISPLAY=wayland-1
waydroid session start
