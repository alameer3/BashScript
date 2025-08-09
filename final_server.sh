#!/bin/bash

PORT=5000
echo "🚀 تشغيل خادم سطح المكتب على البورت $PORT"

echo "✅ خادم سطح المكتب جاهز!"

# تشغيل خادم مستمر باستخدام socat
socat TCP-LISTEN:$PORT,reuseaddr,fork EXEC:"./http_response.sh"