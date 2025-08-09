#!/usr/bin/env python3
import http.server
import socketserver
import os
import sys

PORT = 5000

class MyHTTPRequestHandler(http.server.SimpleHTTPRequestHandler):
    def end_headers(self):
        self.send_header('Access-Control-Allow-Origin', '*')
        super().end_headers()

def main():
    os.chdir('.')
    Handler = MyHTTPRequestHandler
    
    try:
        with socketserver.TCPServer(("0.0.0.0", PORT), Handler) as httpd:
            print(f"🌐 خادم سطح المكتب يعمل على البورت {PORT}")
            print("✅ تم إعداد سطح المكتب بنجاح!")
            print("🌍 يمكنك الوصول إلى سطح المكتب عبر واجهة Replit")
            httpd.serve_forever()
    except OSError as e:
        if e.errno == 98:
            print(f"❌ البورت {PORT} مستخدم بالفعل")
        else:
            print(f"❌ خطأ في تشغيل الخادم: {e}")
        sys.exit(1)
    except KeyboardInterrupt:
        print("\n🛑 تم إيقاف الخادم")

if __name__ == "__main__":
    main()