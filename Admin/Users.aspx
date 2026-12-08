<%@ Page Title="Quản lý người dùng" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Users.aspx.cs" Inherits="AdminUsersPage" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <ul class="nav nav-pills mb-3">

        <li class="nav-item">
            <a class="nav-link" href="Dashboard.aspx">Tổng quan</a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="Events.aspx">Sự kiện</a>
        </li>

        <li class="nav-item">
            <a class="nav-link active" href="Users.aspx">Người dùng</a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="Registrations.aspx">Người tham gia</a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="Attendance.aspx">Điểm danh</a>
        </li>

    </ul>

    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="mb-0">Quản lý người dùng</h2>
        <a class="btn btn-success" href="UserForm.aspx">+ Thêm người dùng</a>
    </div>

    <div class="card shadow-sm mb-4">

        <div class="card-body">

            <div class="row g-3 align-items-end">

                <div class="col-12 col-lg-4">

                    <label class="form-label" for="userSearch">
                        Tìm kiếm
                    </label>

                    <input
                        type="search"
                        id="userSearch"
                        class="form-control"
                        placeholder="Mã nhân viên, họ tên, email..." />

                </div>

                <div class="col-6 col-lg-2">

                    <label class="form-label" for="departmentFilter">
                        Phòng ban
                    </label>

                    <select id="departmentFilter" class="form-select">

                        <option value="all">Tất cả</option>
                        <option value="Kỹ thuật">Kỹ thuật</option>
                        <option value="Nhân sự">Nhân sự</option>
                        <option value="Kinh doanh">Kinh doanh</option>

                    </select>

                </div>

                <div class="col-6 col-lg-2">

                    <label class="form-label" for="roleFilter">
                        Vai trò
                    </label>

                    <select id="roleFilter" class="form-select">

                        <option value="all">Tất cả</option>
                        <option value="Quản trị">Quản trị</option>
                        <option value="Nhân viên">Nhân viên</option>

                    </select>

                </div>

                <div class="col-8 col-lg-2">

                    <label class="form-label" for="userSort">
                        Sắp xếp
                    </label>

                    <select id="userSort" class="form-select">

                        <option value="default">Mặc định</option>
                        <option value="code">Mã nhân viên</option>
                        <option value="name">Họ tên A - Z</option>

                    </select>

                </div>

                <div class="col-4 col-lg-2">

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

    <p id="userStatus"
       class="text-muted mb-3"
       aria-live="polite">
    </p>

    <div class="table-responsive bg-white rounded-3 shadow-sm p-3">

        <table id="userTable" class="table align-middle mb-0">

            <thead>

                <tr>
                    <th>Mã NV</th>
                    <th>Họ tên</th>
                    <th>Phòng ban</th>
                    <th>Email</th>
                    <th>Vai trò</th>
                    <th>Trạng thái</th>
                    <th>Thao tác</th>
                </tr>

            </thead>

            <tbody>

                <asp:Repeater
                    ID="rptUsers"
                    runat="server"
                    OnItemCommand="rptUsers_ItemCommand">

                    <ItemTemplate>

                        <tr class="user-row">

                            <td><%#: Eval("Code") %></td>

                            <td><%#: Eval("Name") %></td>

                            <td><%#: Eval("Department") %></td>

                            <td><%#: Eval("Email") %></td>

                            <td><%#: Eval("RoleDisplay") %></td>

                            <td><%# (bool)Eval("IsActive") ? "Hoạt động" : "Đã khóa" %></td>

                            <td>

                                <a class="btn btn-sm btn-outline-primary"
                                   href='UserForm.aspx?id=<%# Eval("Id") %>'>
                                    Sửa
                                </a>

                                <asp:LinkButton
                                    runat="server"
                                    CommandName="toggle-active"
                                    CommandArgument='<%# Eval("Id") %>'
                                    CssClass="btn btn-sm btn-outline-danger"
                                    OnClientClick="return confirmLockUser(this);">

                                    <%# (bool)Eval("IsActive") ? "Khóa" : "Mở khóa" %>

                                </asp:LinkButton>

                                <asp:LinkButton
                                    runat="server"
                                    CommandName="delete"
                                    CommandArgument='<%# Eval("Id") %>'
                                    CssClass="btn btn-sm btn-outline-secondary"
                                    OnClientClick="return confirm('Xóa người dùng này?');">

                                    Xóa

                                </asp:LinkButton>

                            </td>

                        </tr>

                    </ItemTemplate>

                </asp:Repeater>

            </tbody>

        </table>

    </div>

    <asp:Label
        ID="lblMessage"
        runat="server"
        CssClass="d-block mt-3" />

    <script src='<%= ResolveUrl("~/Scripts/admin/userManagement.js") %>'></script>

</asp:Content>