<%@ Page Title="Quản lý người dùng" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Users.aspx.cs" Inherits="AdminUsersPage" %>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <ul class="nav nav-pills mb-3">
    <li class="nav-item"><a class="nav-link" href="Dashboard.aspx">Tổng quan</a></li>
    <li class="nav-item"><a class="nav-link" href="Events.aspx">Sự kiện</a></li>
    <li class="nav-item"><a class="nav-link" href="Users.aspx">Người dùng</a></li>
    <li class="nav-item"><a class="nav-link" href="Registrations.aspx">Người tham gia</a></li>
    <li class="nav-item"><a class="nav-link" href="Attendance.aspx">Điểm danh</a></li>
  </ul>
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h2>Quản lý người dùng</h2>
    <a class="btn btn-success" href="UserForm.aspx">+ Thêm người dùng</a>
  </div>
  <input type="search" class="form-control mb-3 table-search" placeholder="Tìm trong bảng..." />
  <div class="table-responsive bg-white rounded-3 shadow-sm p-3">
    <table class="table align-middle mb-0 data-table">
      <thead><tr><th>Mã NV</th><th>Họ tên</th><th>Phòng ban</th><th>Email</th><th>Vai trò</th><th>Trạng thái</th><th></th></tr></thead>
      <tbody>
        <asp:Repeater ID="rptUsers" runat="server" OnItemCommand="rptUsers_ItemCommand">
          <ItemTemplate>
            <tr>
              <td><%#: Eval("Code") %></td><td><%#: Eval("Name") %></td>
              <td><%#: Eval("Department") %></td><td><%#: Eval("Email") %></td>
              <td><%#: Eval("Role") %></td><td><%# (bool)Eval("IsActive") ? "Hoạt động" : "Đã khóa" %></td>
              <td>
                <a class="btn btn-sm btn-outline-primary" href='UserForm.aspx?id=<%# Eval("Id") %>'>Sửa</a>
                <asp:LinkButton runat="server" CommandName="delete" CommandArgument='<%# Eval("Id") %>'
                  CssClass="btn btn-sm btn-outline-danger" OnClientClick="return confirm('Xóa người dùng này?');">Xóa</asp:LinkButton>
              </td>
            </tr>
          </ItemTemplate>
        </asp:Repeater>
      </tbody>
    </table>
  </div>
  <asp:Label ID="lblMessage" runat="server" CssClass="d-block mt-3" />
</asp:Content>
