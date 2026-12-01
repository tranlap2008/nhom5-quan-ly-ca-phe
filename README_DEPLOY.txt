NHÓM 5 COFFEE — GÓI ĐƯA WEB LÊN MẠNG (đã vá chuẩn production)
════════════════════════════════════════════════════════════════
File trong gói:
  web_cafe.py      ứng dụng Flask (đã vá: đọc cổng PORT, khóa SECRET_KEY,
                   tự tạo DB + giải nén ảnh khi host IMPORT file)
  cafe.db          CSDL demo: 28 món, 26 bàn, 4 tài khoản, 73 hóa đơn 7 ngày
  uploads/         15 ảnh món (host nào thiếu sẽ tự giải nén từ ảnh nhúng)
  requirements.txt thư viện cần cài (flask, qrcode, pillow, waitress)
  Procfile         lệnh khởi động cho Render/Railway
  render.yaml      khai báo dịch vụ Render (Blueprint, 1 click)
  .python-version  Render dùng Python 3.11.9
  chay_online.bat  (tùy chọn) chạy từ máy quán, có domain tạm tức thì

ĐĂNG NHẬP: admin / admin123  |  nhanvien / 123456   → ĐỔI NGAY KHI ONLINE!

LIÊN HỆ TRANG ĐẶT BÀN (/datban) — sửa đầu file web_cafe.py, mục "THÔNG TIN QUÁN":
  CAFE_PHONE  SĐT gọi chủ quán (nút 📞 Gọi chủ quán)
  ZALO_PHONE  SĐT đăng ký tài khoản Zalo của bạn — nút 💬 Nhắn Zalo mở link
              https://zalo.me/<số này>. Khách bấm trên điện thoại có Zalo sẽ chat
              thẳng với bạn. LƯU Ý: trong app Zalo → Cài đặt → Quyền riêng tư,
              bật "cho phép người không có trong danh bạ tìm thấy mình qua SĐT"
              nếu không khách nhắn sẽ không tới được bạn.

CHỌN 1 TRONG 4 CÁCH (chi tiết từng nút bấm trong file hướng dẫn docx kèm theo):

A) PYTHONANYWHERE — miễn phí vĩnh viễn, domain riêng cho bạn, KHÔNG mất dữ liệu
   1. Đăng ký tài khoản tại pythonanywhere.com (username sẽ thành tên miền:
      <username>.pythonanywhere.com)
   2. Files → upload zip này → mở Bash console:
        mkdir ~/nhom5coffee && cd ~/nhom5coffee
        unzip ~/web_cafe_online.zip
        mkvirtualenv cafe --python=python3.10
        pip install -r ~/nhom5coffee/requirements.txt
   3. Web → Add new web app → Manual config → Python 3.10
      - Source code: /home/<username>/nhom5coffee
      - Virtualenv: /home/<username>/.virtualenvs/cafe
      - WSGI file: xóa nội dung, thay bằng 3 dòng:
          import sys; sys.path.insert(0, "/home/<username>/nhom5coffee")
          from web_cafe import app as application
   4. Reload → mở https://<username>.pythonanywhere.com — XONG (dữ liệu giữ vĩnh viễn)

B) RENDER — miễn phí 24/7, domain <tên>.onrender.com (cần tài khoản GitHub)
   1. Tạo repo GitHub, upload toàn bộ file trong gói này, push
   2. render.com → New + → Web Service → chọn repo → Render tự đọc render.yaml
   3. Deploy → xong: https://<tên>.onrender.com
   LƯU Ý: gói miễn phí Reset đĩa khi redeploy/restart → dữ liệu đơn hàng
   quay về bản demo. Phù hợp DEMO/QUẢNG CÁO, không phù hợp ghi đơn thật.

C) MIỀN RIÊNG (quanbanphanmem.vn...) trỏ về A hoặc B:
   - PythonAnywhere: Web → Add custom domain (gói trả phí từ ~5$/tháng mới nhận domain riêng)
   - Render: Settings → Custom Domains → thêm domain → tạo bản ghi
       CNAME  @     <tên>.onrender.com        (hoặc A record 75.2.60.5)
   - Mua domain: Pavietnam/Tenten (~200-350k VND/năm .vn/.com)

D) CHẠY THỬ NGAY KHÔNG CẦN TÀI KHOẢN — cloudflared trên máy quán
   Double-click chay_online.bat → có ngay domain https://xxx.trycloudflare.com
   (domain tạm, sống chừng nào cửa sổ còn mở; máy quán phải bật máy)

KHÔNG CHỌN GÌ — chạyLocal như cũ: python web_cafe.py (hoặc chay_web.bat)
