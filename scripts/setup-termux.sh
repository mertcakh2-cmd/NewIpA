#!/data/data/com.termux/files/usr/bin/bash
# Run in Termux (from F-Droid or GitHub). Creates an Ubuntu environment.
set -euo pipefail
pkg update -y
pkg install -y proot-distro git gh
proot-distro install ubuntu || echo "Ubuntu may already be installed, continuing."
echo
echo "Next:  proot-distro login ubuntu --bind \$HOME:/mnt/termux"
echo "Then:  cd /mnt/termux/<this repo> && bash scripts/setup-ubuntu.sh"
