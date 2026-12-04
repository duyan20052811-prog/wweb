<%@ Page Title="Tạo tài khoản" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="CreateAccount.aspx.cs" Inherits="EventHub.CreateAccountPage" %>
<asp:Content ID="Title" ContentPlaceHolderID="TitleContent" runat="server">Tạo tài khoản người tham gia</asp:Content>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <section class="form-panel mx-auto">
        <div class="card border-0 shadow-sm">
            <div class="card-body p-4 p-md-5">
                <p class="text-secondary mb-2">Tài khoản người tham gia</p>
                <h1 class="page-heading h2 fw-bold mb-3">Tạo tài khoản</h1>
                <p class="text-secondary">Dùng tài khoản để đăng ký sự kiện và xem danh sách sự kiện của bạn.</p>
                <asp:ValidationSummary ID="AccountValidation" runat="server" CssClass="alert alert-danger" ValidationGroup="Account" />
                <asp:Label ID="MessageLabel" runat="server" CssClass="alert alert-danger d-block" Visible="false" />
                <div class="mb-3">
                    <label class="form-label" for="<%= FullName.ClientID %>">Họ và tên</label>
                    <asp:TextBox ID="FullName" runat="server" CssClass="form-control" MaxLength="150" autocomplete="name" />
                    <asp:RequiredFieldValidator ID="FullNameRequired" runat="server" ControlToValidate="FullName" ValidationGroup="Account" CssClass="text-danger small" ErrorMessage="Vui lòng nhập họ tên." Display="Dynamic" />
                </div>
                <div class="mb-3">
                    <label class="form-label" for="<%= Email.ClientID %>">Email</label>
                    <asp:TextBox ID="Email" runat="server" CssClass="form-control" TextMode="Email" MaxLength="254" autocomplete="email" />
                    <asp:RequiredFieldValidator ID="EmailRequired" runat="server" ControlToValidate="Email" ValidationGroup="Account" CssClass="text-danger small" ErrorMessage="Vui lòng nhập email." Display="Dynamic" />
                </div>
                <div class="mb-3">
                    <label class="form-label" for="<%= Password.ClientID %>">Mật khẩu</label>
                    <asp:TextBox ID="Password" runat="server" CssClass="form-control" TextMode="Password" autocomplete="new-password" />
                    <asp:RequiredFieldValidator ID="PasswordRequired" runat="server" ControlToValidate="Password" ValidationGroup="Account" CssClass="text-danger small" ErrorMessage="Vui lòng nhập mật khẩu." Display="Dynamic" />
                    <asp:RegularExpressionValidator ID="PasswordLength" runat="server" ControlToValidate="Password" ValidationGroup="Account" CssClass="text-danger small" ErrorMessage="Mật khẩu cần ít nhất 12 ký tự." ValidationExpression="^.{12,}$" Display="Dynamic" />
                </div>
                <div class="mb-4">
                    <label class="form-label" for="<%= ConfirmPassword.ClientID %>">Nhập lại mật khẩu</label>
                    <asp:TextBox ID="ConfirmPassword" runat="server" CssClass="form-control" TextMode="Password" autocomplete="new-password" />
                    <asp:CompareValidator ID="PasswordMatch" runat="server" ControlToValidate="ConfirmPassword" ControlToCompare="Password" ValidationGroup="Account" CssClass="text-danger small" ErrorMessage="Hai mật khẩu không khớp." Display="Dynamic" />
                </div>
                <asp:Button ID="CreateButton" runat="server" Text="Tạo tài khoản" CssClass="btn btn-primary" ValidationGroup="Account" OnClick="CreateButton_Click" />
                <p class="small text-secondary mt-4 mb-0">Đã có tài khoản? <a href="<%= ResolveUrl("~/Login.aspx") %>">Đăng nhập</a>.</p>
            </div>
        </div>
    </section>
</asp:Content>
