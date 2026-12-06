<%@ Page Title="Quản lý người tham gia" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Registrations.aspx.cs" Inherits="AdminRegistrationsPage" %>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <ul class="nav nav-pills mb-3">
    <li class="nav-item"><a class="nav-link" href="Dashboard.aspx">Tổng quan</a></li>
    <li class="nav-item"><a class="nav-link" href="Events.aspx">Sự kiện</a></li>
    <li class="nav-item"><a class="nav-link" href="Users.aspx">Người dùng</a></li>
    <li class="nav-item"><a class="nav-link" href="Registrations.aspx">Người tham gia</a></li>
    <li class="nav-item"><a class="nav-link" href="Attendance.aspx">Điểm danh</a></li>
  </ul>
  <h2 class="mb-3">Quản lý người tham gia</h2>
  <p class="fw-semibold"><asp:Literal ID="litEvent" runat="server" Mode="Encode" /></p>
  <input type="search" class="form-control mb-3 table-search" placeholder="Tìm trong bảng..." />
  <div class="table-responsive bg-white rounded-3 shadow-sm p-3">
    <table class="table align-middle mb-0 data-table">
      <thead><tr><th>Mã NV</th><th>Họ tên</th><th>Phòng ban</th><th>Email</th></tr></thead>
      <tbody>
        <asp:Repeater ID="rptPeople" runat="server">
          <ItemTemplate>
            <tr><td><%#: Eval("Code") %></td><td><%#: Eval("FullName") %></td><td><%#: Eval("Department") %></td><td><%#: Eval("Email") %></td></tr>
          </ItemTemplate>
        </asp:Repeater>
      </tbody>
    </table>
  </div>
  <asp:Label ID="lblMessage" runat="server" CssClass="d-block mt-3" />
</asp:Content>
