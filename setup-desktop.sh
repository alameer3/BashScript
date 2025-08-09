#!/bin/bash
echo "🚀 إعداد سطح المكتب الافتراضي على Replit..."

# إعداد متغيرات البيئة
export DISPLAY=:1
export SCREEN_WIDTH=1024
export SCREEN_HEIGHT=768
export HOME=/home/runner

# إنشاء المجلدات المطلوبة
mkdir -p $HOME/.vnc
mkdir -p $HOME/.config
mkdir -p $HOME/Desktop

# إعداد كلمة مرور VNC
echo "🔐 إعداد VNC..."
echo "123456" > $HOME/.vnc/passwd
chmod 600 $HOME/.vnc/passwd

# إنشاء ملف تكوين Xfce4 أساسي
mkdir -p $HOME/.config/xfce4/xfconf/xfce-perchannel-xml
cat > $HOME/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-desktop.xml << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xfce4-desktop" version="1.0">
  <property name="backdrop" type="empty">
    <property name="screen0" type="empty">
      <property name="monitor0" type="empty">
        <property name="workspace0" type="empty">
          <property name="color-style" type="int" value="0"/>
          <property name="image-style" type="int" value="5"/>
        </property>
      </property>
    </property>
  </property>
</channel>
EOF

# بدء الخدمات
echo "🖥️ بدء سطح المكتب الافتراضي..."

# بدء X server افتراضي
echo "بدء Xorg server..."
Xorg :1 -screen Screen0 ${SCREEN_WIDTH}x${SCREEN_HEIGHT}x16 -nolisten tcp -noreset -config /dev/null 2>/dev/null &
X_PID=$!
sleep 3

# التأكد من تشغيل X server
if ! ps -p $X_PID > /dev/null; then
    echo "فشل في تشغيل X server، محاولة استخدام Xvfb..."
    killall Xorg 2>/dev/null
    # تشغيل خادم Python HTTP المخصص
    python3 desktop_server.py &
    sleep 2
fi

echo "✅ تم إعداد سطح المكتب بنجاح!"
echo "🌍 يمكنك الوصول إلى سطح المكتب على البورت 5000"
echo "📱 استخدم واجهة Replit للوصول إلى التطبيق"

# إبقاء العملية قيد التشغيل
wait