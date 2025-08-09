#!/bin/bash
echo "🚀 بدء التشغيل على Replit..."

# تثبيت الحزم الأساسية
echo "📦 تثبيت Xfce و noVNC ..."
apt update && apt install -y \
    xfce4 xfce4-terminal x11vnc xvfb \
    git python3 python3-pip curl wget net-tools

# كلمة مرور VNC
mkdir -p /root/.vnc
x11vnc -storepasswd 123456 /root/.vnc/passwd

# تثبيت noVNC
if [ ! -d "/opt/noVNC" ]; then
    git clone https://github.com/novnc/noVNC.git /opt/noVNC
    git clone https://github.com/novnc/websockify /opt/noVNC/utils/websockify
    chmod +x /opt/noVNC/utils/launch.sh
fi

# تحميل Cloudflared
if [ ! -f "/usr/local/bin/cloudflared" ]; then
    wget -q https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64 -O /usr/local/bin/cloudflared
    chmod +x /usr/local/bin/cloudflared
fi

# تشغيل شاشة افتراضية
Xvfb :1 -screen 0 1024x768x16 &
export DISPLAY=:1
sleep 2

# تشغيل Xfce
startxfce4 &
sleep 3

# تشغيل VNC
x11vnc -display :1 -passwd 123456 -forever -shared &
sleep 2

# تشغيل noVNC
/opt/noVNC/utils/launch.sh --vnc localhost:5900 --listen 6080 &
sleep 2

# تشغيل Cloudflared
cloudflared tunnel --url http://localhost:6080 --no-autoupdate --metrics localhost:0 > /tmp/cloudflared.log 2>&1 &
sleep 8

# استخراج الرابط
CLOUDFLARE_URL=$(grep -o 'https://[-a-z0-9]*\.trycloudflare\.com' /tmp/cloudflared.log | head -n 1)
echo "🌍 رابط سطح المكتب:"
echo "$CLOUDFLARE_URL/vnc.html?host=$(echo $CLOUDFLARE_URL | sed 's|https://||')&port=443&encrypt=1"

# إبقاء الريبل شغال
tail -f /dev/null