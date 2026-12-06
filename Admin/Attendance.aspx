<%@ Page Title="Quản lý điểm danh" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Attendance.aspx.cs" Inherits="AdminAttendancePage" %>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <ul class="nav nav-pills mb-3">
    <li class="nav-item"><a class="nav-link" href="Dashboard.aspx">Tổng quan</a></li>
    <li class="nav-item"><a class="nav-link" href="Events.aspx">Sự kiện</a></li>
    <li class="nav-item"><a class="nav-link" href="Users.aspx">Người dùng</a></li>
    <li class="nav-item"><a class="nav-link" href="Registrations.aspx">Người tham gia</a></li>
    <li class="nav-item"><a class="nav-link" href="Attendance.aspx">Điểm danh</a></li>
  </ul>
  <h2 class="mb-3">Quản lý điểm danh</h2>
  <label class="form-label" for="ddlEvent">Sự kiện</label>
  <asp:DropDownList ID="ddlEvent" runat="server" CssClass="form-select mb-3"
    AutoPostBack="true" OnSelectedIndexChanged="ddlEvent_SelectedIndexChanged" />
  <p>Có mặt: <strong id="presentCount"></strong>
    <button type="button" id="checkAll" class="btn btn-sm btn-outline-primary ms-3">Chọn tất cả</button></p>
  <div class="table-responsive bg-white rounded-3 shadow-sm p-3">
    <table class="table align-middle mb-0 ">
      <thead><tr><th>Mã NV</th><th>Họ tên</th><th>Phòng ban</th><th>Có mặt</th></tr></thead>
      <tbody>
        <asp:Repeater ID="rptAttend" runat="server">
          <ItemTemplate>
            <tr>
              <td><%#: Eval("Code") %></td><td><%#: Eval("FullName") %></td>
              <td><%#: Eval("Department") %></td>
              <td>
                <asp:HiddenField ID="hidRegistrationId" runat="server" Value='<%# Eval("Id") %>' />
                <asp:CheckBox ID="chkPresent" runat="server" CssClass="attend" Checked='<%# Eval("IsPresent") %>' />
              </td>
            </tr>
          </ItemTemplate>
        </asp:Repeater>
      </tbody>
    </table>
  </div>
  <asp:Button ID="btnSave" runat="server" Text="Lưu điểm danh" CssClass="btn btn-success mt-3" OnClick="btnSave_Click" />
  <asp:Label ID="lblMessage" runat="server" CssClass="d-block mt-3" />
</asp:Content>
