<%@ Page Title="Sự kiện nội bộ" Language="C#" MasterPageFile="~/Site.Master" %>
<asp:Content ID="Title" ContentPlaceHolderID="TitleContent" runat="server">Sự kiện nội bộ</asp:Content>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <section class="hero-panel rounded-4 p-4 p-md-5 mb-4">
        <p class="text-uppercase small fw-semibold mb-2">Kết nối · Chia sẻ · Phát triển</p>
        <h1 class="display-5 fw-bold mb-3">Sự kiện nội bộ, gần nhau hơn</h1>
        <p class="lead mb-4">Khám phá hoạt động sắp diễn ra trong tổ chức và đăng ký tham gia chỉ với vài bước.</p>
        <a class="btn btn-light btn-lg" href="<%= ResolveUrl("~/Events.aspx") %>">Khám phá sự kiện</a>
    </section>
    <div class="row g-3">
        <div class="col-12 col-md-4">
            <section class="card border-0 shadow-sm h-100">
                <div class="card-body p-4">
                    <h2 class="h5">Khám phá</h2>
                    <p class="text-secondary mb-0">Xem thời gian, địa điểm và thông tin của các sự kiện đã công bố.</p>
                </div>
            </section>
        </div>
        <div class="col-12 col-md-4">
            <section class="card border-0 shadow-sm h-100">
                <div class="card-body p-4">
                    <h2 class="h5">Tham gia</h2>
                    <p class="text-secondary mb-0">Tạo tài khoản để đăng ký sự kiện bằng thông tin của bạn.</p>
                </div>
            </section>
        </div>
        <div class="col-12 col-md-4">
            <section class="card border-0 shadow-sm h-100">
                <div class="card-body p-4">
                    <h2 class="h5">Theo dõi</h2>
                    <p class="text-secondary mb-0">Đăng nhập để xem các sự kiện bạn đã đăng ký.</p>
                </div>
            </section>
        </div>
    </div>
</asp:Content>
