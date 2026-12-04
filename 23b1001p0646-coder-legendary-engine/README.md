# EventHub — Sự kiện nội bộ

Website Web Forms giúp thành viên xem sự kiện, tạo tài khoản để đăng ký và theo dõi các sự kiện của mình; quản trị viên có thể tạo, công bố sự kiện và quản lý danh sách đăng ký.

## Công nghệ

- ASP.NET Web Forms, C#, .NET Framework 4.8
- Bootstrap 5, HTML, CSS và JavaScript
- SQL Server, ADO.NET và Repository Pattern
- Visual Studio và GitHub

Bootstrap được tải từ CDN nên cần kết nối Internet để hiển thị giao diện đầy đủ.

## Chức năng

**Người tham gia:** xem sự kiện đã công bố, tạo tài khoản, đăng nhập, đăng ký sự kiện và xem danh sách đăng ký của tài khoản tại **Sự kiện của tôi**.

**Quản trị viên:** khởi tạo tài khoản quản trị đầu tiên, đăng nhập, tạo/cập nhật/công bố sự kiện và xem hoặc xóa lượt đăng ký.

Mật khẩu được lưu dưới dạng PBKDF2 hash. Tài khoản người tham gia cần mật khẩu tối thiểu 12 ký tự. Hiện chưa có xác minh quyền sở hữu email; vì vậy nên xem đây là project nội bộ/đồ án, và bổ sung xác minh email trước khi dùng cho người dùng ngoài nhóm.

## Cấu trúc thư mục

```text
EventHub/
├── App_Code/
│   ├── Models/
│   ├── Repositories/
│   ├── Services/
│   └── Infrastructure/
├── Admin/                    # Trang quản trị
├── Content/
│   └── css/
├── Scripts/
├── Default.aspx              # Trang giới thiệu
├── Events.aspx               # Danh sách sự kiện
├── EventDetail.aspx          # Chi tiết sự kiện
├── Login.aspx                # Đăng nhập người tham gia/quản trị
├── CreateAccount.aspx        # Tạo tài khoản người tham gia
├── Register.aspx             # Đăng ký sự kiện
├── MyEvents.aspx             # Sự kiện đã đăng ký
├── Web.config
├── EventHub.sln
└── README.md
```

Trang quản trị dùng Web Forms riêng trong `Admin/`; script tạo cơ sở dữ liệu nằm ở `Database/Schema.sql`.

## Mở và chạy bằng Visual Studio

1. Cài Visual Studio workload **ASP.NET and web development**, **.NET Framework 4.8 Developer Pack**, và SQL Server Express hoặc Developer.
2. Mở `EventHub.sln` bằng Visual Studio. Đây là project dạng **ASP.NET Web Site**, dùng `App_Code` để tổ chức các lớp ứng dụng.
3. Mở `Database/Schema.sql` trong SQL Server Management Studio và chạy script. Script tạo database `InternalEvents`, các bảng sự kiện, tài khoản và đăng ký; khi chạy lại, script bổ sung các cột/bảng còn thiếu.
4. Kiểm tra connection string `EventHub` trong `Web.config`. Mặc định là `.\SQLEXPRESS` và Windows Authentication. Nếu SQL Server dùng instance khác, sửa `Data Source`.
5. Chọn `Default.aspx` làm trang bắt đầu nếu Visual Studio yêu cầu, sau đó chạy bằng IIS Express.
6. Vào **Tạo tài khoản** để tạo tài khoản người tham gia. Đăng nhập quản trị lần đầu, mở **Tạo tài khoản quản trị đầu tiên** và khởi tạo tài khoản quản trị riêng. Tạo sự kiện, bật **Công bố**, rồi kiểm tra luồng đăng ký và trang **Sự kiện của tôi**.

Không commit mật khẩu, connection string chứa bí mật hoặc dữ liệu cá nhân lên GitHub. Việc khởi tạo database cần quyền tạo cơ sở dữ liệu trên SQL Server.

## Thứ tự xử lý và review

Luồng ứng dụng: **ASPX → code-behind → Service → Repository → SQL Server**. Khi review giao diện/JavaScript, kiểm tra responsive, điều hướng, thông báo xác thực và cách trang hoạt động ở màn hình điện thoại. Kiểm tra nghiệp vụ và quyền truy cập vẫn được xác nhận ở phía server; JavaScript chỉ hỗ trợ trải nghiệm người dùng.

Tạo nhánh riêng cho thay đổi, giữ pull request tập trung và mô tả trang hoặc hành vi cần review. Chạy website cùng các luồng bị ảnh hưởng trước khi gửi pull request.
