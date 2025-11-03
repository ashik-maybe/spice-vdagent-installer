#!/usr/bin/env bash
# spice-vdagent installer for QEMU/virt-manager clipboard sync
# SPDX-License-Identifier: MIT

set -e

echo -e "\n🧠 Detecting your distro and package manager..."

# Parse /etc/os-release for better detection
if [[ -f /etc/os-release ]]; then
    source /etc/os-release
    DISTRO_ID="${ID,,}"
    DISTRO_LIKE="${ID_LIKE,,}"
else
    echo "❌ Cannot detect distro. /etc/os-release missing."
    exit 1
fi

# Detect package manager
if command -v apt-get &>/dev/null || [[ "$DISTRO_ID" =~ debian|ubuntu|linuxmint|pop ]]; then
    PKG="apt"
elif command -v dnf &>/dev/null || [[ "$DISTRO_ID" =~ fedora|rhel|centos|rocky|alma ]]; then
    PKG="dnf"
elif command -v yum &>/dev/null; then
    PKG="yum"
elif command -v pacman &>/dev/null || [[ "$DISTRO_ID" =~ arch|manjaro|endeavouros ]]; then
    PKG="pacman"
elif command -v xbps-install &>/dev/null || [[ "$DISTRO_ID" == "void" ]]; then
    PKG="xbps"
elif command -v zypper &>/dev/null || [[ "$DISTRO_ID" =~ opensuse|sles ]]; then
    PKG="zypper"
elif command -v emerge &>/dev/null || [[ "$DISTRO_ID" == "gentoo" ]]; then
    PKG="emerge"
else
    echo "❌ Unsupported distro or package manager: $DISTRO_ID"
    exit 1
fi

echo "📦 Package manager detected: $PKG"

# Install spice-vdagent
echo "🚀 Installing spice-vdagent..."

case "$PKG" in
    apt)
        sudo apt update && sudo apt install -y spice-vdagent
        ;;
    dnf)
        sudo dnf install -y spice-vdagent
        ;;
    yum)
        sudo yum install -y spice-vdagent
        ;;
    pacman)
        sudo pacman -Sy --noconfirm spice-vdagent
        ;;
    xbps)
        sudo xbps-install -Sy spice-vdagent
        ;;
    zypper)
        sudo zypper install -y spice-vdagent
        ;;
    emerge)
        sudo emerge app-emulation/spice-vdagent
        ;;
esac

# Detect init system
if pidof systemd &>/dev/null; then
    INIT="systemd"
elif pidof openrc-init &>/dev/null; then
    INIT="openrc"
else
    INIT="unknown"
fi

# Enable service
echo "🔧 Enabling spice-vdagent service..."

if [[ "$INIT" == "systemd" ]]; then
    sudo systemctl enable --now spice-vdagent.service || true
elif [[ "$INIT" == "openrc" ]]; then
    sudo rc-update add spice-vdagent default
    sudo rc-service spice-vdagent start
else
    echo "⚠️ Unknown init system. Please enable spice-vdagent manually."
fi

echo -e "\n✅ Clipboard sync is now enabled in your guest VM!"
echo "💡 Restart your VM if it was already running."

