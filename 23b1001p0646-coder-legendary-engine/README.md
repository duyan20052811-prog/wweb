# BTL — Website đăng ký và quản lý sự kiện nội bộ

## Giới thiệu

Website hỗ trợ người dùng tra cứu và đăng ký sự kiện nội bộ; quản trị viên có thể tạo, cập nhật, công bố sự kiện và quản lý danh sách đăng ký. Dự án được xây dựng theo ASP.NET Web Forms để mở bằng Visual Studio và sử dụng SQL Server làm cơ sở dữ liệu.

Đây là nền tảng để nhóm tiếp tục xem xét và bổ sung giao diện, xử lý phía client và nghiệp vụ. Các luồng chính có thể chạy thử trên máy cá nhân sau khi cấu hình SQL Server.

## Công nghệ

| Thành phần | Công nghệ |
| --- | --- |
| Giao diện | ASP.NET Web Forms (ASPX), HTML, CSS, Bootstrap 5, JavaScript |
| Back-end | C# trên .NET Framework 4.8 |
| Truy cập dữ liệu | ADO.NET và Repository Pattern |
| Cơ sở dữ liệu | Microsoft SQL Server |
| Quản lý mã nguồn | GitHub |

Trang Web Forms gửi dữ liệu bằng controls/postback; code-behind kiểm tra dữ liệu, ánh xạ sang Models và gọi Services/Repositories. Truy vấn dùng tham số SQL. Website dùng Bootstrap từ CDN nên cần kết nối Internet để tải thư viện giao diện.

## Chức năng hiện có

### Người dùng

- Xem các sự kiện đã công bố và chưa kết thúc.
- Xem chi tiết thời gian, địa điểm và mô tả.
- Đăng ký bằng họ tên và email; mỗi email chỉ đăng ký một lần cho cùng một sự kiện.

### Quản trị viên

- Khởi tạo tài khoản quản trị đầu tiên tại `/Setup.aspx`; mật khẩu cần ít nhất 12 ký tự.
- Đăng nhập và đăng xuất.
- Tạo, cập nhật, công bố hoặc lưu nháp sự kiện.
- Xem danh sách người đăng ký và xóa một lượt đăng ký.

## Chạy dự án bằng Visual Studio

1. Cài Visual Studio với workload **ASP.NET and web development** và **.NET Framework 4.8 Developer Pack**; cài SQL Server Express/Developer nếu máy chưa có SQL Server.
2. Mở `EventPortal.sln` trong Visual Studio.
3. Trong SQL Server Management Studio, mở và chạy `Database/Schema.sql`. Script tạo database `InternalEvents` cùng các bảng cần thiết.
4. Kiểm tra connection string `EventPortal` trong `Web.config`. Mặc định dự án dùng SQL Server Express tại `.\SQLEXPRESS` và Windows Authentication. Nếu SQL Server của bạn dùng instance khác, sửa `Data Source` cho đúng.
5. Chọn cấu hình **Debug**, build solution và chạy bằng **IIS Express**.
6. Truy cập `/Setup.aspx` để tạo tài khoản quản trị đầu tiên. Sau đó đăng nhập, tạo và công bố sự kiện; trang chủ sẽ hiển thị các sự kiện đó.

Nếu không dùng SQL Server Express, thay connection string bằng instance và phương thức xác thực phù hợp. Không đưa mật khẩu hoặc connection string chứa thông tin bí mật lên GitHub.

## Cấu trúc dự án

```text
/
├── Admin/                    # Trang quản lý sự kiện và đăng ký
├── Content/                  # CSS tùy chỉnh
├── Database/                 # Script khởi tạo SQL Server
├── Infrastructure/           # Tạo kết nối cơ sở dữ liệu
├── Models/                   # Event và Registration
├── Repositories/             # Truy vấn dữ liệu bằng ADO.NET
├── Services/                 # Kiểm tra đầu vào và xử lý nghiệp vụ
├── *.aspx                    # Trang công khai và trang xác thực
├── Site.Master               # Bố cục giao diện dùng chung
├── EventPortal.csproj        # ASP.NET Web Application (.NET Framework)
├── EventPortal.sln            # Solution để mở trong Visual Studio
└── Web.config                # Cấu hình ứng dụng và connection string
```

SQL Server lưu sự kiện, lượt đăng ký và thông tin xác thực quản trị. Mật khẩu quản trị được băm bằng PBKDF2; website không dùng text file hoặc `Application` để lưu dữ liệu nghiệp vụ.

## Đóng góp và review

- Tạo nhánh riêng và giữ pull request tập trung vào thay đổi liên quan.
- Với góp ý giao diện hoặc JavaScript, nêu trang/khu vực, kích thước màn hình và hành vi mong đợi.
- Khi review, kiểm tra responsive, nội dung và tiêu đề trang, xác thực dữ liệu phía server, quyền truy cập trang quản trị và việc dùng truy vấn có tham số.
- Chạy solution và kiểm tra luồng bị ảnh hưởng trước khi gửi pull request.
- Không commit thông tin xác thực, dữ liệu cá nhân hoặc cấu hình môi trường thật.

Các quy tắc chi tiết về đăng ký, thiết kế giao diện và mở rộng phạm vi nên được nhóm thống nhất trong pull request trước khi triển khai.
