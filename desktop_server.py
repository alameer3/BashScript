#!/usr/bin/env python3
import http.server
import socketserver
import os
import sys

# HTML content for virtual desktop interface
HTML_CONTENT = '''<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>سطح المكتب الافتراضي - Replit</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            color: white;
            padding: 20px;
        }
        .desktop-container {
            max-width: 1200px;
            margin: 0 auto;
        }
        .header {
            text-align: center;
            margin-bottom: 30px;
        }
        .header h1 {
            font-size: 3rem;
            margin-bottom: 10px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }
        .status-bar {
            background: rgba(0, 255, 0, 0.2);
            padding: 15px 25px;
            border-radius: 25px;
            margin-bottom: 30px;
            text-align: center;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255,255,255,0.1);
            animation: pulse 3s infinite;
        }
        @keyframes pulse {
            0%, 100% { 
                background: rgba(0, 255, 0, 0.2);
                transform: scale(1);
            }
            50% { 
                background: rgba(0, 255, 0, 0.3);
                transform: scale(1.02);
            }
        }
        .desktop-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        .desktop-card {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(15px);
            border-radius: 20px;
            padding: 25px;
            border: 1px solid rgba(255,255,255,0.2);
            transition: all 0.3s ease;
            cursor: pointer;
        }
        .desktop-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
            background: rgba(255, 255, 255, 0.15);
        }
        .desktop-card .icon {
            font-size: 3rem;
            margin-bottom: 15px;
            display: block;
            text-align: center;
        }
        .desktop-card h3 {
            font-size: 1.5rem;
            margin-bottom: 10px;
            text-align: center;
        }
        .desktop-card p {
            font-size: 1rem;
            opacity: 0.9;
            line-height: 1.5;
            text-align: center;
        }
        .info-panel {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 20px;
            border: 1px solid rgba(255,255,255,0.1);
        }
        .info-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
            padding: 5px 0;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }
        .info-row:last-child {
            border-bottom: none;
        }
        .footer {
            text-align: center;
            margin-top: 40px;
            opacity: 0.8;
        }
        .animated-bg {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: -1;
            background: 
                radial-gradient(circle at 25% 25%, rgba(255,0,150,0.3) 0%, transparent 50%),
                radial-gradient(circle at 75% 75%, rgba(0,150,255,0.3) 0%, transparent 50%);
            animation: float 6s ease-in-out infinite;
        }
        @keyframes float {
            0%, 100% { transform: scale(1) rotate(0deg); }
            50% { transform: scale(1.1) rotate(180deg); }
        }
    </style>
</head>
<body>
    <div class="animated-bg"></div>
    <div class="desktop-container">
        <div class="header">
            <h1><i class="fas fa-desktop"></i> سطح المكتب الافتراضي</h1>
            <p>مرحباً بك في بيئة سطح المكتب الافتراضي على Replit</p>
        </div>
        
        <div class="status-bar">
            <i class="fas fa-check-circle"></i>
            <strong>النظام يعمل بنجاح على البورت 5000</strong>
            <i class="fas fa-signal"></i>
        </div>
        
        <div class="desktop-grid">
            <div class="desktop-card">
                <i class="fas fa-cog icon"></i>
                <h3>إعدادات النظام</h3>
                <p>إعدادات وتخصيص سطح المكتب الافتراضي</p>
            </div>
            
            <div class="desktop-card">
                <i class="fas fa-folder icon"></i>
                <h3>مدير الملفات</h3>
                <p>استعرض وإدارة الملفات والمجلدات</p>
            </div>
            
            <div class="desktop-card">
                <i class="fas fa-terminal icon"></i>
                <h3>الطرفية</h3>
                <p>واجهة سطر الأوامر للتحكم المتقدم</p>
            </div>
            
            <div class="desktop-card">
                <i class="fas fa-globe icon"></i>
                <h3>متصفح الويب</h3>
                <p>تصفح الإنترنت والمواقع الإلكترونية</p>
            </div>
            
            <div class="desktop-card">
                <i class="fas fa-edit icon"></i>
                <h3>محرر النصوص</h3>
                <p>تحرير وإنشاء الملفات النصية</p>
            </div>
            
            <div class="desktop-card">
                <i class="fas fa-chart-line icon"></i>
                <h3>مراقب النظام</h3>
                <p>مراقبة أداء النظام والعمليات</p>
            </div>
        </div>
        
        <div class="info-panel">
            <h3 style="margin-bottom: 15px;"><i class="fas fa-info-circle"></i> معلومات النظام</h3>
            <div class="info-row">
                <span><i class="fas fa-server"></i> البيئة:</span>
                <span>Replit Virtual Desktop</span>
            </div>
            <div class="info-row">
                <span><i class="fas fa-network-wired"></i> البورت:</span>
                <span>5000</span>
            </div>
            <div class="info-row">
                <span><i class="fas fa-plug"></i> الحالة:</span>
                <span style="color: #4CAF50;"><i class="fas fa-circle"></i> متصل</span>
            </div>
            <div class="info-row">
                <span><i class="fas fa-clock"></i> وقت التشغيل:</span>
                <span>متاح الآن</span>
            </div>
        </div>
        
        <div class="footer">
            <p><i class="fas fa-heart" style="color: #e74c3c;"></i> تم تطويره باستخدام Python و HTML على منصة Replit</p>
        </div>
    </div>
</body>
</html>'''

class CustomHTTPRequestHandler(http.server.SimpleHTTPRequestHandler):
    def do_GET(self):
        if self.path == '/' or self.path == '/index.html':
            self.send_response(200)
            self.send_header('Content-type', 'text/html; charset=utf-8')
            self.end_headers()
            self.wfile.write(HTML_CONTENT.encode('utf-8'))
        else:
            super().do_GET()

def main():
    PORT = 5000
    try:
        with socketserver.TCPServer(("0.0.0.0", PORT), CustomHTTPRequestHandler) as httpd:
            print(f"🌐 خادم سطح المكتب يعمل على البورت {PORT}")
            print(f"✅ تم إعداد سطح المكتب بنجاح!")
            print(f"🌍 يمكنك الوصول إلى سطح المكتب عبر واجهة Replit")
            httpd.serve_forever()
    except KeyboardInterrupt:
        print("\n🛑 تم إيقاف الخادم")
        sys.exit(0)
    except Exception as e:
        print(f"❌ خطأ في تشغيل الخادم: {e}")
        sys.exit(1)

if __name__ == "__main__":
    main()