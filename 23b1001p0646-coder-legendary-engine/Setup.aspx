<%@ Page Title="Khởi tạo quản trị" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Setup.aspx.cs" Inherits="EventPortal.SetupPage" %>
<asp:Content ID="Title" ContentPlaceHolderID="TitleContent" runat="server">Khởi tạo tài khoản quản trị</asp:Content>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <section class="form-panel mx-auto">
        <div class="card border-0 shadow-sm">
            <div class="card-body p-4 p-md-5">
                <p class="text-secondary mb-2">Thiết lập ban đầu</p>
                <h1 class="page-heading h2 fw-bold mb-3">Tạo tài khoản quản trị</h1>
                <asp:Panel ID="SetupPanel" runat="server">
                    <p class="text-secondary">Chỉ có thể tạo tài khoản đầu tiên khi cơ sở dữ liệu chưa có quản trị viên. Mật khẩu phải có ít nhất 12 ký tự.</p>
                    <asp:ValidationSummary ID="SetupValidation" runat="server" CssClass="alert alert-danger" ValidationGroup="Setup" />
                    <asp:Label ID="MessageLabel" runat="server" CssClass="alert alert-danger d-block" Visible="false" />
                    <div class="mb-3">
                        <label class="form-label" for="<%= Username.ClientID %>">Tên đăng nhập</label>
                        <asp:TextBox ID="Username" runat="server" CssClass="form-control" MaxLength="100" autocomplete="username" />
                        <asp:RequiredFieldValidator ID="UsernameRequired" runat="server" ControlToValidate="Username" ValidationGroup="Setup" CssClass="text-danger small" ErrorMessage="Vui lòng nhập tên đăng nhập." Display="Dynamic" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label" for="<%= Password.ClientID %>">Mật khẩu</label>
                        <asp:TextBox ID="Password" runat="server" CssClass="form-control" TextMode="Password" autocomplete="new-password" />
                        <asp:RequiredFieldValidator ID="PasswordRequired" runat="server" ControlToValidate="Password" ValidationGroup="Setup" CssClass="text-danger small" ErrorMessage="Vui lòng nhập mật khẩu." Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="PasswordLength" runat="server" ControlToValidate="Password" ValidationGroup="Setup" CssClass="text-danger small" ErrorMessage="Mật khẩu cần ít nhất 12 ký tự." ValidationExpression="^.{12,}$" Display="Dynamic" />
                    </div>
                    <div class="mb-4">
                        <label class="form-label" for="<%= ConfirmPassword.ClientID %>">Nhập lại mật khẩu</label>
                        <asp:TextBox ID="ConfirmPassword" runat="server" CssClass="form-control" TextMode="Password" autocomplete="new-password" />
                        <asp:CompareValidator ID="PasswordMatch" runat="server" ControlToValidate="ConfirmPassword" ControlToCompare="Password" ValidationGroup="Setup" CssClass="text-danger small" ErrorMessage="Hai mật khẩu không khớp." Display="Dynamic" />
                    </div>
                    <asp:Button ID="CreateButton" runat="server" Text="Tạo tài khoản" CssClass="btn btn-primary" ValidationGroup="Setup" OnClick="CreateButton_Click" />
                </asp:Panel>
                <asp:Panel ID="CompletePanel" runat="server" Visible="false">
                    <div class="alert alert-success">Tài khoản quản trị đã được tạo.</div>
                    <asp:HyperLink ID="LoginLink" runat="server" NavigateUrl="~/Login.aspx" CssClass="btn btn-primary">Đăng nhập</asp:HyperLink>
                </asp:Panel>
                <asp:Panel ID="AlreadyConfiguredPanel" runat="server" Visible="false">
                    <div class="alert alert-info">Tài khoản quản trị đã được khởi tạo. Hãy đăng nhập để tiếp tục.</div>
                    <asp:HyperLink ID="ConfiguredLoginLink" runat="server" NavigateUrl="~/Login.aspx" CssClass="btn btn-primary">Đăng nhập</asp:HyperLink>
                </asp:Panel>
            </div>
        </div>
    </section>
</asp:Content>
