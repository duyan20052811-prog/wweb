<%@ Page Title="Đăng nhập" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="LoginPage" %>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <div class="form-box shadow-sm">
    <img class="auth-img" src="Images/hero.jpg" alt="" />
    <h2 class="mb-3">Đăng nhập</h2>
    <label class="form-label">Mã nhân viên</label>
    <asp:TextBox ID="txtUser" runat="server" CssClass="form-control" MaxLength="50" />
    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtUser" ErrorMessage="Nhập mã nhân viên" CssClass="text-danger" Display="Dynamic" />
    <label class="form-label mt-3">Mật khẩu</label>
    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" />
    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPassword" ErrorMessage="Nhập mật khẩu" CssClass="text-danger" Display="Dynamic" />
    <asp:Button ID="btnLogin" runat="server" Text="Đăng nhập" CssClass="btn btn-primary w-100 mt-3" OnClick="btnLogin_Click" />
    <asp:Label ID="lblMessage" runat="server" CssClass="d-block mt-3" />
  </div>
</asp:Content>
