#!/bin/bash
# Run after loading .config from the OpenWrt source root.

set -euo pipefail

echo "=========================================="
echo "默认值定制：时区 (diy-part2.sh)"
echo "=========================================="

CFG="package/base-files/files/bin/config_generate"
if [ -f "$CFG" ]; then
  sed -i "s/option timezone.*/option timezone 'CST-8'/" "$CFG"
  sed -i "s/option zonename.*/option zonename 'Asia\/Shanghai'/" "$CFG"
  echo "config_generate 默认时区 -> CST-8 / Asia/Shanghai"
else
  echo "::warning::未找到 $CFG，跳过默认值修改"
fi

# Avoid downloading prebuilt LLVM from an outdated Rust CI URL.
RUST_MK="feeds/packages/lang/rust/Makefile"
if [ -f "$RUST_MK" ] && grep -q 'llvm\.download-ci-llvm=true' "$RUST_MK"; then
  sed -i 's/llvm\.download-ci-llvm=true/llvm.download-ci-llvm=false/g' "$RUST_MK"
  echo "已修正 $RUST_MK: llvm.download-ci-llvm=false"
fi

echo "=========================================="
echo "diy-part2.sh 完成"
echo "=========================================="
