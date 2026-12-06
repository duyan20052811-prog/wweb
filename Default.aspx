<%@ Page Title="Trang chủ" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="hero">

        <div class="row align-items-center g-4">

            <div class="col-lg-7">

                <h1>Kết nối đồng nghiệp qua từng sự kiện</h1>

                <p class="lead">
                    Khám phá, đăng ký và quản lý sự kiện nội bộ tại một nơi.
                </p>

                <a class="btn btn-light btn-lg" href="Events.aspx">
                    Xem tất cả sự kiện
                </a>

            </div>

            <div class="col-lg-5">

                <img src="Images/hero.jpg" alt="Lịch sự kiện" />

            </div>

        </div>

    </div>

    <div class="card shadow-sm mt-4 mb-4">

        <div class="card-body text-center p-4">

            <p class="text-muted mb-2">
                Sự kiện tiếp theo
            </p>

            <h4 id="nextEventTitle" class="mb-3">
                Đang cập nhật...
            </h4>

            <h2 id="eventCountdown" class="text-primary fw-bold">
                --
            </h2>

            <p class="text-muted mb-0">
                Thời gian còn lại
            </p>

        </div>

    </div>

    <h3 class="mb-3">Sự kiện sắp diễn ra</h3>

    <div class="card shadow-sm mb-4">

        <div class="card-body">

            <div class="row g-3 align-items-end">

                <div class="col-12 col-md-9">

                    <label class="form-label" for="homeSearch">
                        Tìm kiếm nhanh
                    </label>

                    <input
                        type="search"
                        id="homeSearch"
                        class="form-control"
                        placeholder="Nhập tên hoặc địa điểm sự kiện..." />

                </div>

                <div class="col-12 col-md-3">

                    <button
                        type="button"
                        id="btnResetHome"
                        class="btn btn-outline-secondary w-100">

                        Xóa tìm kiếm

                    </button>

                </div>

            </div>

        </div>

    </div>

    <p id="homeStatus"
       class="text-muted mb-3"
       aria-live="polite">
    </p>

    <asp:Repeater ID="rptEvents" runat="server">

        <HeaderTemplate>

            <div class="row g-4">

        </HeaderTemplate>

        <ItemTemplate>

            <div class="col-12 col-md-6 col-lg-4 home-event"
                 data-title='<%#: Eval("Title") %>'
                 data-location='<%#: Eval("Location") %>'
                 data-start='<%#: Eval("StartTime", "{0:yyyy-MM-ddTHH:mm:ss}") %>'>

                <div class="card event-card h-100">

                    <img
                        class="event-img"
                        alt='<%#: Eval("Title") %>'
                        loading="lazy"
                        src='Images/event-<%# ((int)Eval("Id") + 2) % 3 + 1 %>.jpg' />

                    <div class="card-body">

                        <h5 class="card-title">
                            <%#: Eval("Title") %>
                        </h5>

                        <p class="mb-1">
                            🕒 <%#: Eval("StartTime", "{0:dd/MM/yyyy HH:mm}") %>
                        </p>

                        <p>
                            📍 <%#: Eval("Location") %>
                        </p>

                        <a class="btn btn-primary"
                           href='EventDetail.aspx?id=<%# Eval("Id") %>'>

                            Xem và đăng ký

                        </a>

                    </div>

                </div>

            </div>

        </ItemTemplate>

        <FooterTemplate>

            </div>

        </FooterTemplate>

    </asp:Repeater>

    <div class="text-center mt-4">

        <a href="Events.aspx" class="btn btn-outline-primary">

            Xem toàn bộ sự kiện

        </a>

    </div>

    <script src='<%= ResolveUrl("~/Scripts/home.js") %>'></script>

</asp:Content>