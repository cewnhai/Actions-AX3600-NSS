#!/bin/bash
# Run inside the LibWrt tree before feeds update.
# Third-party packages: same sources as the RAX3000M build.
set -e
cd package

sparse_pkg() {
  # $1 repo, $2 branch, $3 subdir in repo, $4 dest dir
  git clone --depth 1 -b "$2" --single-branch --filter=blob:none --sparse "$1" "$4.tmp"
  (cd "$4.tmp" && git sparse-checkout set "$3")
  mv "$4.tmp/$3" "$4"
  rm -rf "$4.tmp"
}

sparse_pkg https://github.com/linkease/nas-packages-luci main luci/luci-app-ddnsto luci-app-ddnsto
sparse_pkg https://github.com/linkease/nas-packages master network/services/ddnsto ddnsto
sparse_pkg https://github.com/vernesong/OpenClash master luci-app-openclash luci-app-openclash

git clone --depth 1 https://github.com/ntlf9t/luci-app-easymesh.git
git clone --depth 1 https://github.com/destan19/OpenAppFilter.git
git clone --depth 1 https://github.com/sbwml/luci-app-openlist2.git openlist
git clone --depth 1 https://github.com/sirpdboy/luci-app-taskplan.git
git clone --depth 1 https://github.com/sbwml/luci-app-xunlei.git
# nas-xunlei PKG_VERSION 3.7.1-1 makes an invalid apk version (3.7.1-1-r6);
# rename to 3.7.1.1 but keep the upstream release tag in download URLs.
sed -i 's/^PKG_VERSION:=3\.7\.1-1$/PKG_VERSION:=3.7.1.1/; s|v$(PKG_VERSION)|v3.7.1-1|g' \
  luci-app-xunlei/nas-xunlei/Makefile
grep -E '^PKG_VERSION|releases/download' luci-app-xunlei/nas-xunlei/Makefile
git clone --depth 1 https://github.com/destan19/luci-app-harbor-file.git

# MaoFan theme + app: upstream packages/* go under package/maofan/
git clone --depth 1 https://github.com/huladabang/luci-theme-maofan.git maofan-src
mkdir -p maofan
cp -r maofan-src/packages/* maofan/
rm -rf maofan-src

git clone --depth 1 https://github.com/anothaDev/luci-theme-vantage.git vantage-src
cp -r vantage-src/luci-theme-vantage ./luci-theme-vantage
rm -rf vantage-src
