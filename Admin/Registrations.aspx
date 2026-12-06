<%@ Page Title="Quản lý người tham gia" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Registrations.aspx.cs" Inherits="AdminRegistrationsPage" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <ul class="nav nav-pills mb-3">

        <li class="nav-item">
            <a class="nav-link" href="Dashboard.aspx">Tổng quan</a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="Events.aspx">Sự kiện</a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="Users.aspx">Người dùng</a>
        </li>

        <li class="nav-item">
            <a class="nav-link active" href="Registrations.aspx">Người tham gia</a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="Attendance.aspx">Điểm danh</a>
        </li>

    </ul>

    <h2 class="mb-3">Quản lý người tham gia</h2>

    <p class="fw-semibold">
        <asp:Literal ID="litEvent" runat="server" Mode="Encode" />
    </p>

    <div class="card shadow-sm mb-4">

        <div class="card-body">

            <div class="row g-3 align-items-end">

                <div class="col-12 col-lg-4">

                    <label class="form-label" for="registrationSearch">
                        Tìm kiếm
                    </label>

                    <input
                        type="search"
                        id="registrationSearch"
                        class="form-control"
                        placeholder="Mã nhân viên, họ tên, email..." />

                </div>

                <div class="col-12 col-lg-3">

                    <label class="form-label" for="departmentFilter">
                        Phòng ban
                    </label>

                    <select id="departmentFilter" class="form-select">

                        <option value="all">Tất cả phòng ban</option>
                        <option value="Kỹ thuật">Kỹ thuật</option>
                        <option value="Nhân sự">Nhân sự</option>
                        <option value="Kinh doanh">Kinh doanh</option>

                    </select>

                </div>

                <div class="col-12 col-lg-3">

                    <label class="form-label" for="registrationSort">
                        Sắp xếp
                    </label>

                    <select id="registrationSort" class="form-select">

                        <option value="default">Mặc định</option>
                        <option value="code">Mã nhân viên</option>
                        <option value="name">Họ tên A - Z</option>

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

    <p id="registrationStatus"
       class="text-muted mb-3"
       aria-live="polite">
    </p>

    <div class="table-responsive bg-white rounded-3 shadow-sm p-3">

        <table id="registrationTable" class="table align-middle mb-0">

            <thead>

                <tr>

                    <th>Mã NV</th>
                    <th>Họ tên</th>
                    <th>Phòng ban</th>
                    <th>Email</th>

                </tr>

            </thead>

            <tbody>

                <asp:Repeater ID="rptPeople" runat="server">

                    <ItemTemplate>

                        <tr class="registration-row">

                            <td><%#: Eval("Code") %></td>

                            <td><%#: Eval("FullName") %></td>

                            <td><%#: Eval("Department") %></td>

                            <td><%#: Eval("Email") %></td>

                        </tr>

                    </ItemTemplate>

                </asp:Repeater>

            </tbody>

        </table>

    </div>

    <a class="btn btn-outline-secondary mt-3" href="Events.aspx">

        ← Về danh sách sự kiện

    </a>

    <asp:Label
        ID="lblMessage"
        runat="server"
        CssClass="d-block mt-3" />

    <script src='<%= ResolveUrl("~/Scripts/admin/registrations.js") %>'></script>

</asp:Content>