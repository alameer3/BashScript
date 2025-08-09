#!/bin/bash
PORT=5000

echo "🚀 تشغيل خادم بسيط على البورت $PORT..."

# إنشاء ملف الاستجابة HTTP
create_response() {
    local content_length=$(wc -c < index.html)
    echo "HTTP/1.1 200 OK"
    echo "Content-Type: text/html; charset=UTF-8"
    echo "Content-Length: $content_length"
    echo "Access-Control-Allow-Origin: *"
    echo "Connection: close"
    echo ""
    cat index.html
    echo ""
}

echo "✅ تم إعداد سطح المكتب الافتراضي بنجاح!"
echo "🌍 يعمل على البورت $PORT"

# استخدام netcat لإنشاء خادم HTTP بسيط - مع معالجة دائمة للطلبات
while true; do
    { echo -ne "HTTP/1.1 200 OK\r\nContent-Type: text/html; charset=UTF-8\r\nConnection: close\r\n\r\n"; cat index.html; } | nc -l $PORT
    sleep 0.1
done