<%@ Page Title="Tổng quan quản trị" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Dashboard.aspx.cs" Inherits="AdminDashboardPage" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <ul class="nav nav-pills mb-3">

        <li class="nav-item">
            <a class="nav-link active" href="Dashboard.aspx">Tổng quan</a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="Events.aspx">Sự kiện</a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="Users.aspx">Người dùng</a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="Registrations.aspx">Người tham gia</a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="Attendance.aspx">Điểm danh</a>
        </li>

    </ul>

    <h2 class="mb-4">Tổng quan quản trị</h2>

    <div class="row g-3 mb-4 stats">

        <div class="col-12 col-md-4">

            <div class="card event-card shadow-sm">

                <div class="card-body">

                    <p class="text-muted mb-1">Tổng số sự kiện</p>

                    <h2 class="text-primary">
                        <asp:Literal ID="litEvents" runat="server" />
                    </h2>

                </div>

            </div>

        </div>

        <div class="col-12 col-md-4">

            <div class="card event-card shadow-sm">

                <div class="card-body">

                    <p class="text-muted mb-1">Lượt đăng ký</p>

                    <h2 id="totalRegistered" class="text-success">
                        <asp:Literal ID="litRegistered" runat="server" />
                    </h2>

                </div>

            </div>

        </div>

        <div class="col-12 col-md-4">

            <div class="card event-card shadow-sm">

                <div class="card-body">

                    <p class="text-muted mb-1">Chỗ còn trống</p>

                    <h2 id="totalRemaining" class="text-warning">
                        <asp:Literal ID="litRemaining" runat="server" />
                    </h2>

                </div>

            </div>

        </div>

    </div>

    <div class="card shadow-sm mb-4">

        <div class="card-body">

            <div class="d-flex justify-content-between mb-3">

                <h5>Tỷ lệ lấp đầy tổng thể</h5>

                <strong id="overallPercent" class="text-primary">
                    0%
                </strong>

            </div>

            <div class="progress" style="height: 25px;">

                <div
                    id="overallProgress"
                    class="progress-bar bg-primary"
                    role="progressbar"
                    aria-label="Tỷ lệ lấp đầy tổng thể"
                    aria-valuemin="0"
                    aria-valuemax="100"
                    aria-valuenow="0"
                    style="width: 0%;">
                    0%
                </div>

            </div>

        </div>

    </div>

    <h4 class="mb-3">Thống kê từng sự kiện</h4>

    <div class="card shadow-sm mb-4">

        <div class="card-body">

            <div class="row g-3 align-items-end">

                <div class="col-12 col-lg-4">

                    <label class="form-label" for="dashboardSearch">
                        Tìm kiếm
                    </label>

                    <input
                        type="search"
                        id="dashboardSearch"
                        class="form-control"
                        placeholder="Nhập tên sự kiện..." />

                </div>

                <div class="col-12 col-lg-3">

                    <label class="form-label" for="dashboardFilter">
                        Mức độ lấp đầy
                    </label>

                    <select id="dashboardFilter" class="form-select">

                        <option value="all">Tất cả</option>
                        <option value="low">Dưới 70%</option>
                        <option value="high">Từ 70% đến dưới 100%</option>
                        <option value="full">Đã đầy 100%</option>

                    </select>

                </div>

                <div class="col-12 col-lg-3">

                    <label class="form-label" for="dashboardSort">
                        Sắp xếp
                    </label>

                    <select id="dashboardSort" class="form-select">

                        <option value="default">Mặc định</option>
                        <option value="name">Tên A - Z</option>
                        <option value="highest">Tỷ lệ cao nhất</option>
                        <option value="lowest">Tỷ lệ thấp nhất</option>

                    </select>

                </div>

                <div class="col-12 col-lg-2">

                    <button
                        type="button"
                        id="btnReset"
                        class="btn btn-outline-secondary w-100">

                        Xóa lọc

                    </button>

                </div>

            </div>

        </div>

    </div>

    <p id="dashboardStatus"
       class="text-muted mb-3"
       aria-live="polite">
    </p>

    <div class="table-responsive bg-white rounded-3 shadow-sm p-3">

        <table id="dashboardTable" class="table align-middle mb-0">

            <thead>

                <tr>
                    <th>Sự kiện</th>
                    <th>Tỷ lệ lấp đầy</th>
                </tr>

            </thead>

            <tbody>

                <asp:Repeater ID="rptFill" runat="server">

                    <ItemTemplate>

                        <tr class="dashboard-row"
                            data-percent='<%#: Eval("Percent") %>'>

                            <td>
                                <%#: Eval("Title") %>
                            </td>

                            <td>

                                <div class="progress" style="height: 22px;">

                                    <div
                                        class="progress-bar fill-progress"
                                        role="progressbar"
                                        aria-label="Tỷ lệ lấp đầy sự kiện"
                                        aria-valuemin="0"
                                        aria-valuemax="100"
                                        aria-valuenow="0"
                                        style="width: 0%;">

                                        <%#: Eval("Percent") %>%

                                    </div>

                                </div>

                            </td>

                        </tr>

                    </ItemTemplate>

                </asp:Repeater>

            </tbody>

        </table>

    </div>

    <div class="d-flex flex-wrap gap-3 mt-3">

        <span class="text-success">● Dưới 70%</span>

        <span class="text-warning">● Từ 70% đến dưới 100%</span>

        <span class="text-danger">● Đã đầy 100%</span>

    </div>

    <script src='<%= ResolveUrl("~/Scripts/admin/dashboard.js") %>'></script>

</asp:Content>