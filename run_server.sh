#!/bin/bash

echo "🚀 بدء تشغيل خادم سطح المكتب..."

# البحث عن Python 3
PYTHON_PATH=$(find /nix/store -name "python3*" -type f -executable 2>/dev/null | grep -E "python3(\.[0-9]+)?$" | head -1)

if [ -n "$PYTHON_PATH" ]; then
    echo "✅ تم العثور على Python في: $PYTHON_PATH"
    echo "🌐 تشغيل الخادم على البورت 5000..."
    $PYTHON_PATH -m http.server 5000 --bind 0.0.0.0
else
    echo "❌ لم يتم العثور على Python، استخدام بديل..."
    # استخدام socat كبديل
    echo "🌐 تشغيل خادم بديل..."
    while true; do
        { 
            echo -e "HTTP/1.1 200 OK\r\nContent-Type: text/html; charset=UTF-8\r\nAccess-Control-Allow-Origin: *\r\nConnection: close\r\n\r\n"
            cat index.html
        } | socat TCP-LISTEN:5000,reuseaddr,fork STDIO
    done
fi