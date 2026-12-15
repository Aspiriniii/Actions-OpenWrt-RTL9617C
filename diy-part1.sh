#!/bin/bash
#
# 基于 P3TERX/Actions-OpenWrt 模板改造
# File name: diy-part1.sh
# Description: RTL9617C OpenWrt DIY script part 1（在 feeds update 之前运行，cwd = openwrt 根目录）
#
# 验证构建只使用主树声明的 feeds，不拉取额外插件。

set -euo pipefail

echo "=========================================="
echo "准备 RTL9617C 验证构建 (diy-part1.sh)"
echo "=========================================="

# net/conntrack-tools 只产出 conntrack / conntrackd，没有 conntrack-tools 包。
# PER_DEVICE_ROOTFS=y 时，这个旧拼写会让 apk 组装 rootfs 失败。
IMG_MK="target/linux/rtl9617c/image/Makefile"
if [ -f "$IMG_MK" ] && grep -qw 'conntrack-tools' "$IMG_MK"; then
  sed -i 's/\bconntrack-tools\b/conntrack/g' "$IMG_MK"
  echo "✅ 已修正 $IMG_MK 中的 conntrack-tools -> conntrack"
fi
