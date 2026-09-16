#!/bin/bash
# VPN 服务安装脚本
# 功能：下载并执行 xray-v2ray 安装脚本

set -e

echo "========== 开始安装 VPN 服务 =========="

# 在临时目录中执行，避免污染当前工作目录
INSTALL_DIR=$(mktemp -d)
cd "$INSTALL_DIR"

echo "正在下载并执行 xray 安装脚本..."
wget -N https://raw.githubusercontent.com/linuxhobby/xray-v2ray-install/main/install.sh
chmod +x install.sh
./install.sh

cd -

echo "========== VPN 服务安装完成 =========="
echo "请查看上面的输出获取连接信息"