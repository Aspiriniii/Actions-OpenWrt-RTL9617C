# Actions-OpenWrt-RTL9617C — SPI-NAND 验证分支

此分支用于验证 `Aspiriniii/rtl9617c-openwrt` 的 Dosilicon 与 FMSH SPI-NAND 支持，默认源码分支为：

```text
test/spinand-dosilicon-fmsh-support
```

## 运行构建

1. 在本分支打开 **Actions → RTL9617C OpenWrt Builder → Run workflow**。
2. 保持以下默认值：
   - **source**：`Aspiriniii/rtl9617c-openwrt`
   - **branch**：`test/spinand-dosilicon-fmsh-support`
   - **soc**：`rtl9617c`
   - **profile**：`tianyi_tyfca1_2p5g`
   - **upload_release**：`false`
3. 构建完成后从 Artifacts 下载固件。

## 验证镜像内容

保留：

- `rtl9617c-pon-control`、PON LuCI 与中文语言包
- PE offload、QoS v2 及对应 LuCI
- PON IPTV v2
- 基础 LuCI 和 Bootstrap 主题
- 硬件流卸载、DNS/DHCP 与基础网络组件
- `nand-utils`、`ubi-utils`，用于检查 NAND 和 UBI

移除：

- Argon 主题
- frpc、ZeroTier、HomeProxy、集客 AC、UPnP
- 文件管理器、IPK/APK 安装器、小游戏
- FXS、Docker 及其他与本次验证无关的附加插件

设备专属的 Wi-Fi、WFO 和硬件驱动仍由源码 `target/linux/rtl9617c/image/Makefile` 的 `DEVICE_PACKAGES` 自动加入。

## 上板检查

建议核对：

- 内核日志正确识别 Dosilicon 或 FMSH SPI-NAND，容量为 256 MiB
- MTD 分区与 UBI attach 正常，无 ECC 或 plane-select 错误
- PON 控制与 LuCI 页面可用
- 读取、写入及 sysupgrade 正常

本分支仅用于验证，不改变主分支的完整插件组合。
