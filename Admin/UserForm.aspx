<%@ Page Title="Thông tin người dùng" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="UserForm.aspx.cs" Inherits="AdminUserFormPage" %>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <div class="form-box shadow-sm">
    <h2>Thông tin người dùng</h2>
    <label class="form-label mt-2">Mã nhân viên</label>
    <asp:TextBox ID="txtCode" runat="server" CssClass="form-control" MaxLength="20" />
    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtCode" ErrorMessage="Nhập mã nhân viên" CssClass="text-danger" Display="Dynamic" />
    <label class="form-label mt-2">Họ tên</label>
    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" MaxLength="100" />
    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtName" ErrorMessage="Nhập họ tên" CssClass="text-danger" Display="Dynamic" />
    <label class="form-label mt-2">Phòng ban</label>
    <asp:TextBox ID="txtDepartment" runat="server" CssClass="form-control" MaxLength="100" />
    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtDepartment" ErrorMessage="Nhập phòng ban" CssClass="text-danger" Display="Dynamic" />
    <label class="form-label mt-2">Email</label>
    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" MaxLength="150" />
    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail" ErrorMessage="Nhập email" CssClass="text-danger" Display="Dynamic" />
    <label class="form-label mt-2">Vai trò</label>
    <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-select">
      <asp:ListItem Value="Member">Nhân viên</asp:ListItem>
      <asp:ListItem Value="Admin">Quản trị</asp:ListItem>
    </asp:DropDownList>
    <label class="form-label mt-2">Mật khẩu</label>
    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" />
    <small class="text-muted">Bắt buộc khi tạo mới; để trống khi sửa nếu không đổi mật khẩu.</small>
    <asp:RegularExpressionValidator runat="server" ControlToValidate="txtPassword" ValidationExpression=".{6,}" ErrorMessage="Mật khẩu tối thiểu 6 ký tự" CssClass="text-danger" Display="Dynamic" />
    <label class="form-label mt-2">Nhập lại mật khẩu</label>
    <asp:TextBox ID="txtConfirm" runat="server" CssClass="form-control" TextMode="Password" />
    <asp:CompareValidator runat="server" ControlToValidate="txtConfirm" ControlToCompare="txtPassword" ErrorMessage="Mật khẩu không khớp" CssClass="text-danger" Display="Dynamic" />
    <asp:Button ID="btnSave" runat="server" Text="Lưu" CssClass="btn btn-success w-100 mt-3" OnClick="btnSave_Click" />
    <asp:Label ID="lblMessage" runat="server" CssClass="d-block mt-3" />
    <a class="d-block mt-2" href="Users.aspx">← Về danh sách</a>
  </div>
</asp:Content>
