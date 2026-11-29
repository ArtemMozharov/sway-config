#!/usr/bin/env bash
set -euo pipefail

# Bluejay is a native Qt app; use Qt's GTK platform theme plugin so it follows
# the GTK palette selected by the desktop theme switcher.
export QT_QPA_PLATFORMTHEME=gtk3
exec bluejay "$@"
