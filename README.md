# Actions-AX3600-NSS

小米 AX3600 大分区 U-Boot 版 NSS 固件云编译。每周四北京时间 16:00 自动编
（GitHub 定时常延后数小时），也可手动触发。

- 源码：[LiBwrt/LibWrt](https://github.com/LiBwrt/LibWrt) `25.12-nss`，
  锁定 commit（见 workflow 的 `REPO_COMMIT`，插件与 Actions 同样锁定版本，
  升级锁定需手动改 SHA 后重编验证）
- 设备：`xiaomi_ax3600-stock`（stock / custom U-Boot layout，读 MIBIB 大分区）
- NSS：ECM、PPPoE、VLAN、Bridge、2.4G/5G WiFi offload
- 插件：只留 OpenList2、OpenClash（内置内核）、TTYD（免密）、ddnsto、
  任务设置 taskplan；主题猫点饭默认 + Argon + vantage + bootstrap
- 默认 LAN：`192.168.2.1`，root 空密码
- WiFi：SSID `1004`（2.4G + 5G，无密码），IoT 射频（QCA9887）默认关闭
- LuCI 会话超时 24 小时；默认设置只在首次开机套用，之后升级保留用户设置

## 刷机

本地网线进大分区 U-Boot 恢复页面，刷 Release 里的
`*-xiaomi_ax3600-stock-*-factory.ubi`。不要远程刷，不要刷 expand 版
（不带 `-stock`）的 sysupgrade。刷前备份配置与 ART/bdata 分区。
之后升级用同系列 `*-sysupgrade.bin` 在 LuCI 里刷，可保留配置
（OpenClash/OpenList/ddnsto 数据与 root 密码在保留清单内）。
