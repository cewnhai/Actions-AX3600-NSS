#!/bin/bash
# Run inside the LibWrt tree after feeds install, before make defconfig.
set -e

# Default LAN 192.168.2.1 (same as the current Kwrt on this router)
sed -i 's/192.168.1.1/192.168.2.1/g' package/base-files/files/bin/config_generate

# Root with empty password on first boot
sed -i 's/^root:[^:]*:/root::/' package/base-files/files/etc/shadow || true

# Built-in OpenClash core (arm64), so it works without a first download
mkdir -p files/etc/openclash/core
tmp="$(mktemp -d)"
curl -fsSL -o "$tmp/core.tar.gz" \
  https://raw.githubusercontent.com/vernesong/OpenClash/core/master/meta/clash-linux-arm64.tar.gz
tar -xzf "$tmp/core.tar.gz" -C "$tmp"
core_bin="$(find "$tmp" -maxdepth 2 -type f -name 'clash*' | head -n 1)"
cp "$core_bin" files/etc/openclash/core/clash_meta
chmod +x files/etc/openclash/core/clash_meta
rm -rf "$tmp"
