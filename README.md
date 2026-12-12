# Actions-AX3600-NSS

小米 AX3600 大分区 U-Boot 版 NSS 固件云编译。

- 源码：[LiBwrt/LibWrt](https://github.com/LiBwrt/LibWrt) `25.12-nss`
- 设备：`xiaomi_ax3600-stock`（stock / custom U-Boot layout，读 MIBIB 大分区）
- NSS：ECM、PPPoE、VLAN、Bridge、2.4G/5G WiFi offload
- 插件与主题：与 `cewnhai/Actions-RAX3000M-EMMC` 相同一套
  （OpenClash 内置内核、ddnsto、EasyMesh、OAF、OpenList2、TaskPlan、TTYD、
  迅雷、Harbor File、mwan3、wrtbwmon；主题猫点饭默认 + Argon + vantage + bootstrap；
  MTK 专属的 mtwifi-cfg / turboacc-mtk 不适用，已排除）
- 默认 LAN：`192.168.2.1`，root 空密码
- WiFi：SSID `1004`（2.4G + 5G，无密码），IoT 射频默认关闭
- LuCI 会话超时 24 小时

## 刷机

本地网线进大分区 U-Boot 恢复页面，刷 Release 里的
`*-xiaomi_ax3600-stock-*-factory.ubi`。不要远程刷，不要刷 expand 版
（不带 `-stock`）的 sysupgrade。刷前备份配置与 ART/bdata 分区。
之后升级用同系列 `*-sysupgrade.bin` 在 LuCI 里刷（不保留配置更稳）。
