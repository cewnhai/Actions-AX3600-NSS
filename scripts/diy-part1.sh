#!/bin/bash
# Run inside the LibWrt tree before feeds update.
# Third-party packages, pinned to exact commits (2027-01-01 audit:
# supply chain locking). To update a pin: git ls-remote <repo> HEAD,
# replace the SHA below, rebuild and verify on the router.
set -e
cd package

sparse_pkg() {
  # $1 repo, $2 pinned commit, $3 subdir in repo, $4 dest dir
  git clone --filter=blob:none --sparse "$1" "$4.tmp"
  (cd "$4.tmp" && git checkout -q "$2" && git sparse-checkout set "$3")
  mv "$4.tmp/$3" "$4"
  rm -rf "$4.tmp"
}

full_pkg() {
  # $1 repo, $2 pinned commit, $3 dest dir
  git clone "$1" "$3"
  (cd "$3" && git checkout -q "$2")
}

sparse_pkg https://github.com/linkease/nas-packages-luci bea57739e0943da2441cc7afb2b5ab1ad42257eb luci/luci-app-ddnsto luci-app-ddnsto
sparse_pkg https://github.com/linkease/nas-packages 1e53acb0dcabb64f820022bd33ae4b002c2f783c network/services/ddnsto ddnsto
sparse_pkg https://github.com/vernesong/OpenClash e553e82e01c697aefbe1555261a503f425e00ccd luci-app-openclash luci-app-openclash

full_pkg https://github.com/sbwml/luci-app-openlist2.git 33b3a5d8d517984cabf6c5c4cda27062b3a04a19 openlist
full_pkg https://github.com/sirpdboy/luci-app-taskplan.git babd67a496a592ad9bd625fbc08db804cff45ab9 luci-app-taskplan

# MaoFan theme + app: upstream packages/* go under package/maofan/
full_pkg https://github.com/huladabang/luci-theme-maofan.git 81dc08a8549209b0333bfa420e911fee662fccf5 maofan-src
mkdir -p maofan
cp -r maofan-src/packages/* maofan/
rm -rf maofan-src

full_pkg https://github.com/anothaDev/luci-theme-vantage.git a57525fe9173e34999e7c04005c45a30f5198092 vantage-src
cp -r vantage-src/luci-theme-vantage ./luci-theme-vantage
rm -rf vantage-src
