#!/bin/bash
# Run before feeds update from the OpenWrt source root.

set -euo pipefail

echo "=========================================="
echo "准备精简 SPI-NAND 验证构建"
echo "=========================================="

# conntrack-tools is not a package produced by net/conntrack-tools.
IMG_MK="target/linux/rtl9617c/image/Makefile"
if [ -f "$IMG_MK" ] && grep -qw 'conntrack-tools' "$IMG_MK"; then
  sed -i 's/\bconntrack-tools\b/conntrack/g' "$IMG_MK"
  echo "已修正 $IMG_MK 中的 conntrack-tools -> conntrack"
fi

echo "不拉取附加插件，保留源码与 feeds 中的 PON 组件"
