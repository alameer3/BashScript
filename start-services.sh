#!/bin/bash
echo "🔄 بدء خدمات سطح المكتب..."

# التحقق من تشغيل Xvfb
if ! pgrep -x "Xvfb" > /dev/null; then
    echo "🖥️ بدء Xvfb..."
    Xvfb :1 -screen 0 1024x768x16 &
    export DISPLAY=:1
    sleep 2
fi

# التحقق من تشغيل Xfce4
if ! pgrep -x "xfce4-session" > /dev/null; then
    echo "🏠 بدء Xfce4..."
    startxfce4 &
    sleep 3
fi

# التحقق من تشغيل VNC
if ! pgrep -x "x11vnc" > /dev/null; then
    echo "🔗 بدء VNC..."
    x11vnc -display :1 -passwd 123456 -forever -shared -rfbport 5901 &
    sleep 2
fi

# التحقق من تشغيل noVNC
if ! pgrep -f "websockify.*5000" > /dev/null; then
    echo "🌐 بدء noVNC على البورت 5000..."
    websockify --web=/usr/share/novnc/ 5000 localhost:5901 &
    sleep 3
fi

echo "✅ جميع الخدمات تعمل بنجاح!"
echo "🌍 يمكن الوصول إلى سطح المكتب على البورت 5000"

# إبقاء العملية قيد التشغيل
tail -f /dev/null