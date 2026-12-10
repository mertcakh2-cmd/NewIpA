#!/usr/bin/env bash
# EXPERIMENTAL. Run inside the proot Ubuntu. Installs xtool.
# Install Swift 6.4 first: https://swift.org/install/linux
set -euo pipefail
apt-get update
apt-get install -y curl git usbmuxd
command -v swift >/dev/null || {
  echo "Swift not found. Install Swift 6.4 (aarch64) from https://swift.org/install/linux then re-run."
  exit 1
}
mkdir -p /opt/xtool && cd /opt/xtool
curl -fL "https://github.com/xtool-org/xtool/releases/latest/download/xtool-$(uname -m).AppImage" -o xtool.AppImage
chmod +x xtool.AppImage
# proot has no FUSE, so unpack the AppImage instead of mounting it.
./xtool.AppImage --appimage-extract >/dev/null
ln -sf /opt/xtool/squashfs-root/AppRun /usr/local/bin/xtool
xtool --help >/dev/null
echo "Done. Download Xcode 27 (.xip) from developer.apple.com, then run: xtool setup"
