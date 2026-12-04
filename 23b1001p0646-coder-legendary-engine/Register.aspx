<%@ Page Title="Đăng ký sự kiện" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Register.aspx.cs" Inherits="EventHub.RegisterPage" %>
<asp:Content ID="Title" ContentPlaceHolderID="TitleContent" runat="server">Đăng ký sự kiện</asp:Content>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <section class="form-panel mx-auto">
        <asp:Panel ID="UnavailablePanel" runat="server" CssClass="alert alert-warning" Visible="false">
            Sự kiện không tồn tại hoặc không còn nhận đăng ký.
            <a href="<%= ResolveUrl("~/Events.aspx") %>" class="alert-link">Xem các sự kiện khác</a>
        </asp:Panel>
        <asp:Panel ID="SuccessPanel" runat="server" CssClass="alert alert-success" Visible="false">
            Đăng ký đã được ghi nhận. Cảm ơn bạn!
            <a href="<%= ResolveUrl("~/MyEvents.aspx") %>" class="alert-link">Xem sự kiện của tôi</a>
        </asp:Panel>
        <asp:Panel ID="FormPanel" runat="server" CssClass="card border-0 shadow-sm">
            <div class="card-body p-4 p-md-5">
                <p class="text-secondary mb-2">Đăng ký tham gia</p>
                <h1 class="page-heading h2 fw-bold mb-1"><asp:Literal ID="EventTitle" runat="server" /></h1>
                <p class="text-secondary mb-4"><asp:Literal ID="EventTime" runat="server" /></p>
                <asp:Label ID="MessageLabel" runat="server" CssClass="alert alert-danger d-block" Visible="false" />
                <div class="mb-3 p-3 bg-light rounded">
                    <p class="mb-1"><strong>Người đăng ký:</strong> <asp:Literal ID="AttendeeName" runat="server" /></p>
                    <p class="mb-0"><strong>Email:</strong> <asp:Literal ID="AttendeeEmail" runat="server" /></p>
                </div>
                <p class="text-secondary">Thông tin lấy từ tài khoản đang đăng nhập.</p>
                <div class="d-flex flex-column flex-sm-row gap-2">
                    <asp:Button ID="SubmitButton" runat="server" Text="Gửi đăng ký" CssClass="btn btn-primary" OnClick="SubmitButton_Click" />
                    <asp:HyperLink ID="BackLink" runat="server" CssClass="btn btn-outline-secondary">Quay lại sự kiện</asp:HyperLink>
                </div>
            </div>
        </asp:Panel>
    </section>
</asp:Content>
