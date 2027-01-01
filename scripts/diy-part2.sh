#!/bin/bash
# Run inside the LibWrt tree after feeds install, before make defconfig.
set -e

# Default LAN 192.168.2.1 (same as the current Kwrt on this router)
sed -i 's/192.168.1.1/192.168.2.1/g' package/base-files/files/bin/config_generate
grep -q '192.168.2.1' package/base-files/files/bin/config_generate

# Root with empty password on first boot (verify it actually applied)
sed -i 's/^root:[^:]*:/root::/' package/base-files/files/etc/shadow
grep -q '^root::' package/base-files/files/etc/shadow

# Built-in OpenClash core (arm64), pinned by sha256 (2027-01-01 audit).
# To update: download the new tarball, replace CORE_SHA256, rebuild.
CORE_SHA256=aae510c46001b8784b1480be94c3c740db9b387e5419604abaafa4189cd99c6d
mkdir -p files/etc/openclash/core
tmp="$(mktemp -d)"
curl -fsSL --retry 3 -o "$tmp/core.tar.gz" \
  https://raw.githubusercontent.com/vernesong/OpenClash/core/master/meta/clash-linux-arm64.tar.gz
echo "$CORE_SHA256  $tmp/core.tar.gz" | sha256sum -c -
tar -xzf "$tmp/core.tar.gz" -C "$tmp"
core_bin="$(find "$tmp" -maxdepth 2 -type f -name 'clash*' | head -n 1)"
[ -n "$core_bin" ]
file "$core_bin" | grep -qi 'aarch64\|ARM aarch64'
cp "$core_bin" files/etc/openclash/core/clash_meta
chmod +x files/etc/openclash/core/clash_meta
rm -rf "$tmp"
