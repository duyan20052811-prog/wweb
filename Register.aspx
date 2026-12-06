<%@ Page Title="Đăng ký tài khoản" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Register.aspx.cs" Inherits="RegisterPage" %>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <div class="form-box shadow-sm">
    <img class="auth-img" src="Images/event-3.jpg" alt="" />
    <h2>Đăng ký tài khoản</h2>
    <label class="form-label mt-2">Mã nhân viên</label>
    <asp:TextBox ID="txtCode" runat="server" CssClass="form-control" MaxLength="20" />
    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtCode" ErrorMessage="Nhập mã nhân viên" CssClass="text-danger" Display="Dynamic" />
    <label class="form-label mt-2">Họ tên</label>
    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" MaxLength="100" />
    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtName" ErrorMessage="Nhập họ tên" CssClass="text-danger" Display="Dynamic" />
    <label class="form-label mt-2">Email</label>
    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" MaxLength="150" />
    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail" ErrorMessage="Nhập email" CssClass="text-danger" Display="Dynamic" />
    <label class="form-label mt-2">Phòng ban</label>
    <asp:DropDownList ID="ddlDepartment" runat="server" CssClass="form-select">
      <asp:ListItem>Kỹ thuật</asp:ListItem>
      <asp:ListItem>Nhân sự</asp:ListItem>
      <asp:ListItem>Kinh doanh</asp:ListItem>
    </asp:DropDownList>
    <label class="form-label mt-2">Mật khẩu</label>
    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" />
    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPassword" ErrorMessage="Nhập mật khẩu" CssClass="text-danger" Display="Dynamic" />
    <asp:RegularExpressionValidator runat="server" ControlToValidate="txtPassword" ValidationExpression=".{6,}" ErrorMessage="Mật khẩu tối thiểu 6 ký tự" CssClass="text-danger" Display="Dynamic" />
    <label class="form-label mt-2">Nhập lại mật khẩu</label>
    <asp:TextBox ID="txtConfirm" runat="server" CssClass="form-control" TextMode="Password" />
    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtConfirm" ErrorMessage="Nhập lại mật khẩu" CssClass="text-danger" Display="Dynamic" />
    <asp:CompareValidator runat="server" ControlToValidate="txtConfirm" ControlToCompare="txtPassword" ErrorMessage="Mật khẩu không khớp" CssClass="text-danger" Display="Dynamic" />
    <div class="form-check mt-2"><input type="checkbox" class="form-check-input show-password" id="showPw" /><label class="form-check-label" for="showPw">Hiện mật khẩu</label></div>
    <asp:Button ID="btnCreate" runat="server" Text="Tạo tài khoản" CssClass="btn btn-success w-100 mt-3" OnClick="btnCreate_Click" />
  <asp:Label ID="lblMessage" runat="server" CssClass="d-block mt-3" />
  </div>
</asp:Content>
