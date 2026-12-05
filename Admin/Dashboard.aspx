<%@ Page Title="Tổng quan quản trị" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Dashboard.aspx.cs" Inherits="AdminDashboardPage" %>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <ul class="nav nav-pills mb-3">
    <li class="nav-item"><a class="nav-link" href="Dashboard.aspx">Tổng quan</a></li>
    <li class="nav-item"><a class="nav-link" href="Events.aspx">Sự kiện</a></li>
    <li class="nav-item"><a class="nav-link" href="Users.aspx">Người dùng</a></li>
    <li class="nav-item"><a class="nav-link" href="Registrations.aspx">Người tham gia</a></li>
    <li class="nav-item"><a class="nav-link" href="Attendance.aspx">Điểm danh</a></li>
  </ul>
  <h2 class="mb-3">Tổng quan quản trị</h2>
  <div class="row g-3 mb-4 stats">
    <div class="col-12 col-md-4"><div class="card event-card"><div class="card-body"><p class="text-muted mb-1">Sự kiện</p><h2><asp:Literal ID="litEvents" runat="server" /></h2></div></div></div>
    <div class="col-12 col-md-4"><div class="card event-card"><div class="card-body"><p class="text-muted mb-1">Lượt đăng ký</p><h2><asp:Literal ID="litRegistered" runat="server" /></h2></div></div></div>
    <div class="col-12 col-md-4"><div class="card event-card"><div class="card-body"><p class="text-muted mb-1">Chỗ còn trống</p><h2><asp:Literal ID="litRemaining" runat="server" /></h2></div></div></div>
  </div>
  <div class="table-responsive bg-white rounded-3 shadow-sm p-3">
    <table class="table align-middle mb-0 ">
      <thead><tr><th>Sự kiện</th><th>Tỷ lệ lấp đầy</th></tr></thead>
      <tbody>
        <asp:Repeater ID="rptFill" runat="server">
          <ItemTemplate>
            <tr><td><%#: Eval("Title") %></td><td><div class="progress"><div class="progress-bar" style='width:<%# Eval("Percent") %>%'><%# Eval("Percent") %>%</div></div></td></tr>
          </ItemTemplate>
        </asp:Repeater>
      </tbody>
    </table>
  </div>
</asp:Content>
