<%@ Page Title="Sự kiện của tôi" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="MyEvents.aspx.cs" Inherits="EventHub.MyEventsPage" %>
<asp:Content ID="Title" ContentPlaceHolderID="TitleContent" runat="server">Sự kiện của tôi</asp:Content>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <header class="mb-4">
        <p class="text-secondary mb-1">Tài khoản người tham gia</p>
        <h1 class="page-heading h2 fw-bold">Sự kiện của tôi</h1>
        <p class="text-secondary mb-0">Các sự kiện bạn đã đăng ký.</p>
    </header>
    <asp:Panel ID="EmptyPanel" runat="server" CssClass="alert alert-light border" Visible="false">
        Bạn chưa đăng ký sự kiện nào. <a href="<%= ResolveUrl("~/Events.aspx") %>" class="alert-link">Khám phá sự kiện</a>.
    </asp:Panel>
    <div class="row g-4">
        <asp:Repeater ID="RegistrationsRepeater" runat="server">
            <ItemTemplate>
                <div class="col-12 col-md-6 col-xl-4">
                    <article class="card event-card">
                        <div class="card-body d-flex flex-column p-4">
                            <p class="event-meta mb-2"><%#: Eval("EventStartAt", "{0:dd/MM/yyyy HH:mm}") %></p>
                            <h2 class="card-title h4"><%#: Eval("EventTitle") %></h2>
                            <p class="event-meta mb-2"><%#: Eval("EventLocation") %></p>
                            <p class="small text-secondary mt-auto mb-0">Đã đăng ký: <%#: Eval("CreatedAt", "{0:dd/MM/yyyy HH:mm}") %></p>
                        </div>
                    </article>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>
</asp:Content>
