#!/bin/bash
# 代理 API 服务安装脚本
# 功能：使用 hucsin/FreeAPIProxy 安装代理 API 服务

set -e

echo "========== 开始安装代理 API 服务 =========="

# 在临时目录中执行，避免污染当前工作目录
INSTALL_DIR=$(mktemp -d)
cd "$INSTALL_DIR"

echo "正在下载并执行 FreeAPIProxy 安装脚本..."
wget -N https://raw.githubusercontent.com/hucsin/FreeAPIProxy/refs/heads/main/go/install.sh
chmod +x install.sh
./install.sh

cd -

echo "========== 代理 API 服务安装完成 =========="