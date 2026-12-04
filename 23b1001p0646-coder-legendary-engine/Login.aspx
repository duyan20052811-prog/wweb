<%@ Page Title="Đăng nhập" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="EventHub.LoginPage" %>
<asp:Content ID="Title" ContentPlaceHolderID="TitleContent" runat="server">Đăng nhập</asp:Content>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <section class="form-panel mx-auto">
        <div class="card border-0 shadow-sm">
            <div class="card-body p-4 p-md-5">
                <p class="text-secondary mb-2">Tài khoản người tham gia hoặc quản trị</p>
                <h1 class="page-heading h2 fw-bold mb-4">Đăng nhập</h1>
                <asp:Label ID="MessageLabel" runat="server" CssClass="alert alert-danger d-block" Visible="false" />
                <asp:Panel ID="LoginPanel" runat="server" DefaultButton="LoginButton">
                    <div class="mb-3">
                        <label class="form-label" for="<%= Username.ClientID %>">Email hoặc tên đăng nhập quản trị</label>
                        <asp:TextBox ID="Username" runat="server" CssClass="form-control" MaxLength="254" autocomplete="username" />
                        <asp:RequiredFieldValidator ID="UsernameRequired" runat="server" ControlToValidate="Username" ValidationGroup="Login" CssClass="text-danger small" ErrorMessage="Vui lòng nhập tên đăng nhập." Display="Dynamic" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label" for="<%= Password.ClientID %>">Mật khẩu</label>
                        <asp:TextBox ID="Password" runat="server" CssClass="form-control" TextMode="Password" autocomplete="current-password" />
                        <asp:RequiredFieldValidator ID="PasswordRequired" runat="server" ControlToValidate="Password" ValidationGroup="Login" CssClass="text-danger small" ErrorMessage="Vui lòng nhập mật khẩu." Display="Dynamic" />
                    </div>
                    <div class="form-check mb-4">
                        <asp:CheckBox ID="RememberMe" runat="server" CssClass="form-check-input" />
                        <label class="form-check-label" for="<%= RememberMe.ClientID %>">Ghi nhớ đăng nhập</label>
                    </div>
                    <asp:Button ID="LoginButton" runat="server" Text="Đăng nhập" CssClass="btn btn-primary" ValidationGroup="Login" OnClick="LoginButton_Click" />
                </asp:Panel>
                <p class="small text-secondary mt-4 mb-0">
                    <asp:HyperLink ID="SetupLink" runat="server" NavigateUrl="~/Setup.aspx" Visible="false">Tạo tài khoản quản trị đầu tiên</asp:HyperLink>
                    <a href="<%= ResolveUrl("~/CreateAccount.aspx") %>">Tạo tài khoản người tham gia</a>
                </p>
            </div>
        </div>
    </section>
</asp:Content>
