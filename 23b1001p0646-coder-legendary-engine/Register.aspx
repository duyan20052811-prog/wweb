<%@ Page Title="Đăng ký sự kiện" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="EventPortal.RegisterPage" %>
<asp:Content ID="Title" ContentPlaceHolderID="TitleContent" runat="server">Đăng ký sự kiện</asp:Content>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <section class="form-panel mx-auto">
        <asp:Panel ID="UnavailablePanel" runat="server" CssClass="alert alert-warning" Visible="false">
            Sự kiện không tồn tại hoặc không còn nhận đăng ký.
            <a href="<%= ResolveUrl("~/Default.aspx") %>" class="alert-link">Xem các sự kiện khác</a>
        </asp:Panel>
        <asp:Panel ID="SuccessPanel" runat="server" CssClass="alert alert-success" Visible="false">
            Đăng ký đã được ghi nhận. Cảm ơn bạn!
            <a href="<%= ResolveUrl("~/Default.aspx") %>" class="alert-link">Về danh sách sự kiện</a>
        </asp:Panel>
        <asp:Panel ID="FormPanel" runat="server" CssClass="card border-0 shadow-sm">
            <div class="card-body p-4 p-md-5">
                <p class="text-secondary mb-2">Đăng ký tham gia</p>
                <h1 class="page-heading h2 fw-bold mb-1"><asp:Literal ID="EventTitle" runat="server" /></h1>
                <p class="text-secondary mb-4"><asp:Literal ID="EventTime" runat="server" /></p>
                <asp:HiddenField ID="EventIdHidden" runat="server" />
                <asp:ValidationSummary ID="ValidationSummary" runat="server" CssClass="alert alert-danger" ValidationGroup="Registration" />
                <asp:Label ID="MessageLabel" runat="server" CssClass="alert alert-danger d-block" Visible="false" />
                <div class="mb-3">
                    <label class="form-label" for="<%= FullName.ClientID %>">Họ và tên</label>
                    <asp:TextBox ID="FullName" runat="server" CssClass="form-control" MaxLength="150" autocomplete="name" />
                    <asp:RequiredFieldValidator ID="FullNameRequired" runat="server" ControlToValidate="FullName" ValidationGroup="Registration" CssClass="text-danger small" ErrorMessage="Vui lòng nhập họ và tên." Display="Dynamic" />
                </div>
                <div class="mb-4">
                    <label class="form-label" for="<%= Email.ClientID %>">Email</label>
                    <asp:TextBox ID="Email" runat="server" CssClass="form-control" TextMode="Email" MaxLength="254" autocomplete="email" />
                    <asp:RequiredFieldValidator ID="EmailRequired" runat="server" ControlToValidate="Email" ValidationGroup="Registration" CssClass="text-danger small" ErrorMessage="Vui lòng nhập email." Display="Dynamic" />
                    <asp:RegularExpressionValidator ID="EmailFormat" runat="server" ControlToValidate="Email" ValidationGroup="Registration" CssClass="text-danger small" ErrorMessage="Email chưa đúng định dạng." ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" Display="Dynamic" />
                </div>
                <div class="d-flex flex-column flex-sm-row gap-2">
                    <asp:Button ID="SubmitButton" runat="server" Text="Gửi đăng ký" CssClass="btn btn-primary" ValidationGroup="Registration" OnClick="SubmitButton_Click" />
                    <asp:HyperLink ID="BackLink" runat="server" CssClass="btn btn-outline-secondary">Quay lại sự kiện</asp:HyperLink>
                </div>
            </div>
        </asp:Panel>
    </section>
</asp:Content>
