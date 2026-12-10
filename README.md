# DACS2 — Website bán laptop

Dự án PHP/MySQL gồm trang sản phẩm, tìm kiếm, giỏ hàng, đặt hàng, quản trị và chatbot tư vấn laptop.

## Chạy với Laragon

1. Sao chép dự án vào `D:\laragon\www\DACS2`.
2. Bật Apache và MySQL trong Laragon. PHP cần các extension `mysqli` và `mbstring`.
3. Tạo database `doan_web`, rồi import `database/doan_web.sql` bằng phpMyAdmin hoặc HeidiSQL.
4. Kiểm tra `html_backend/config.php`, `chatbot.php` và `search_product.php`: mặc định MySQL dùng `localhost`, tài khoản `root`, mật khẩu trống, cổng `3307`. Điều chỉnh theo máy của bạn.
5. Mở `http://dacs2.test/trangchu.php` hoặc `http://localhost/DACS2/trangchu.php`.

## Email

PHPMailer đã có trong thư mục `vendor`. Cấu hình biến môi trường `SMTP_USERNAME`, `SMTP_PASSWORD` và `CONTACT_EMAIL` cho tiến trình PHP/Apache để gửi email. Không đưa mật khẩu thật vào Git.

## Dữ liệu

File SQL giữ cấu trúc database và dữ liệu danh mục/sản phẩm. Dữ liệu tài khoản, khách hàng, giỏ hàng và đơn hàng đã được loại khỏi bản đăng GitHub. Có thể tạo tài khoản mới qua chức năng đăng ký; tài khoản quản trị cần được cấu hình riêng trong database.

Đây là mã đồ án hiện có. Việc đăng GitHub chưa bao gồm kiểm thử toàn bộ chức năng hoặc gia cố bảo mật để triển khai công khai. Một số phần đăng nhập đang lưu/so sánh mật khẩu dạng rõ; cần cải thiện trước khi dùng thực tế.
