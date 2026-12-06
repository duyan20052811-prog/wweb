<%@ Page Title="Quản lý sự kiện" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Events.aspx.cs" Inherits="AdminEventsPage" %>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <ul class="nav nav-pills mb-3">
    <li class="nav-item"><a class="nav-link" href="Dashboard.aspx">Tổng quan</a></li>
    <li class="nav-item"><a class="nav-link" href="Events.aspx">Sự kiện</a></li>
    <li class="nav-item"><a class="nav-link" href="Users.aspx">Người dùng</a></li>
    <li class="nav-item"><a class="nav-link" href="Registrations.aspx">Người tham gia</a></li>
    <li class="nav-item"><a class="nav-link" href="Attendance.aspx">Điểm danh</a></li>
  </ul>
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h2>Quản lý sự kiện</h2>
    <a class="btn btn-success" href="EventForm.aspx">+ Thêm sự kiện</a>
  </div>
  <div class="table-responsive bg-white rounded-3 shadow-sm p-3">
    <table class="table align-middle mb-0">
      <thead><tr><th>Sự kiện</th><th>Thời gian</th><th>Đã đăng ký</th><th>Thao tác</th></tr></thead>
      <tbody>
        <asp:Repeater ID="rptAdmin" runat="server" OnItemCommand="rptAdmin_ItemCommand">
          <ItemTemplate>
            <tr>
              <td><%#: Eval("Title") %></td>
              <td><%#: Eval("StartTime", "{0:dd/MM/yyyy HH:mm}") %></td>
              <td><%#: Eval("Registered") %>/<%#: Eval("Capacity") %></td>
              <td>
                <a class="btn btn-sm btn-outline-primary" href='EventForm.aspx?id=<%# Eval("Id") %>'>Sửa</a>
                <a class="btn btn-sm btn-outline-secondary" href='Registrations.aspx?id=<%# Eval("Id") %>'>Người đăng ký</a>
                <a class="btn btn-sm btn-outline-info" href='Attendance.aspx?id=<%# Eval("Id") %>'>Điểm danh</a>
                <asp:LinkButton runat="server" CommandName="delete" CommandArgument='<%# Eval("Id") %>' CssClass="btn btn-sm btn-outline-danger" OnClientClick="return confirm('Xóa sự kiện này?');">Xóa</asp:LinkButton>
              </td>
            </tr>
          </ItemTemplate>
        </asp:Repeater>
      </tbody>
    </table>
  </div>
  <asp:Label ID="lblMessage" runat="server" CssClass="d-block mt-3" />
</asp:Content>
