#!/bin/bash
# ============================================================
#  女娲工作室 · 国内云服务器一键部署脚本
#  适用：腾讯云/阿里云轻量应用服务器（Ubuntu 20.04/22.04）
#  用法：把项目传到服务器后，在项目目录执行  bash deploy-cn.sh
# ============================================================
set -e

echo "🦞 女娲工作室 一键部署开始…"
echo ""

# ---- 1. 安装 Node.js 20（如未安装）----
if ! command -v node >/dev/null 2>&1 || [ "$(node -v | cut -d. -f1 | tr -d v)" -lt 18 ]; then
  echo "▶ 安装 Node.js 20…"
  curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
  sudo apt-get install -y nodejs
else
  echo "✓ Node.js 已安装：$(node -v)"
fi

# ---- 2. 安装依赖 ----
echo "▶ 安装项目依赖…"
npm install --production

# ---- 3. 准备数据持久化目录 ----
mkdir -p data
echo "✓ 数据目录 ./data 已就绪（人格保存在这里，不会丢）"

# ---- 4. 安装 pm2（让服务后台常驻、开机自启、崩溃自动重启）----
if ! command -v pm2 >/dev/null 2>&1; then
  echo "▶ 安装 pm2 进程守护…"
  sudo npm install -g pm2
fi

# ---- 5. 用 pm2 启动 ----
echo "▶ 启动服务…"
DATA_DIR="$(pwd)/data" PORT=80 pm2 delete nuwa-studio 2>/dev/null || true
DATA_DIR="$(pwd)/data" PORT=80 pm2 start server/index.js --name nuwa-studio
pm2 save
pm2 startup systemd -u "$USER" --hp "$HOME" 2>/dev/null | grep "sudo" | bash || true

echo ""
echo "╔════════════════════════════════════════════════════╗"
echo "   ✅ 部署完成！"
echo ""
echo "   用浏览器打开： http://你的服务器公网IP"
echo "   （IP 在云服务商控制台能看到）"
echo ""
echo "   常用命令："
echo "     pm2 logs nuwa-studio    查看运行日志"
echo "     pm2 restart nuwa-studio 重启服务"
echo "     pm2 stop nuwa-studio    停止服务"
echo "╚════════════════════════════════════════════════════╝"
echo ""
echo "⚠ 别忘了在云服务商控制台的【防火墙/安全组】放行 80 端口！"
