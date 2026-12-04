<%@ Page Title="Chi tiết sự kiện" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="EventDetails.aspx.cs" Inherits="EventPortal.EventDetailsPage" %>
<asp:Content ID="Title" ContentPlaceHolderID="TitleContent" runat="server">Chi tiết sự kiện</asp:Content>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Panel ID="NotFoundPanel" runat="server" CssClass="alert alert-warning" Visible="false">
        Sự kiện không tồn tại hoặc không còn được công bố.
        <a href="<%= ResolveUrl("~/Default.aspx") %>" class="alert-link">Quay lại danh sách sự kiện</a>
    </asp:Panel>
    <asp:Panel ID="EventPanel" runat="server" Visible="false">
        <p class="text-secondary mb-2">Chi tiết sự kiện</p>
        <h1 class="page-heading display-6 fw-bold mb-4"><asp:Literal ID="EventTitle" runat="server" /></h1>
        <div class="row g-4">
            <div class="col-12 col-lg-8">
                <section class="card border-0 shadow-sm">
                    <div class="card-body p-4">
                        <h2 class="h5">Nội dung</h2>
                        <p class="mb-0"><asp:Literal ID="EventDescription" runat="server" /></p>
                    </div>
                </section>
            </div>
            <aside class="col-12 col-lg-4">
                <section class="card border-0 shadow-sm">
                    <div class="card-body p-4">
                        <h2 class="h5">Thông tin</h2>
                        <p class="mb-2"><strong>Thời gian:</strong><br /><asp:Literal ID="EventTime" runat="server" /></p>
                        <p class="mb-4"><strong>Địa điểm:</strong><br /><asp:Literal ID="EventLocation" runat="server" /></p>
                        <asp:HyperLink ID="RegisterLink" runat="server" CssClass="btn btn-primary w-100">Đăng ký tham gia</asp:HyperLink>
                    </div>
                </section>
            </aside>
        </div>
    </asp:Panel>
</asp:Content>
