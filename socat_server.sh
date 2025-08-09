#!/bin/bash
PORT=5000

echo "🚀 تشغيل خادم HTTP باستخدام socat على البورت $PORT..."

# إنشاء الاستجابة HTTP
http_response() {
    echo "HTTP/1.1 200 OK"
    echo "Content-Type: text/html; charset=UTF-8"
    echo "Access-Control-Allow-Origin: *"
    echo "Connection: close"
    echo ""
    cat index.html
}

echo "✅ تم إعداد سطح المكتب الافتراضي بنجاح!"
echo "🌍 يعمل على البورت $PORT"

# استخدام socat لإنشاء خادم HTTP
socat TCP-LISTEN:$PORT,fork,reuseaddr EXEC:"bash -c 'http_response'"