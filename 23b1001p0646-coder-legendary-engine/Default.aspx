<%@ Page Title="Sự kiện sắp tới" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="EventPortal.DefaultPage" %>
<asp:Content ID="Title" ContentPlaceHolderID="TitleContent" runat="server">Sự kiện sắp tới</asp:Content>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <header class="mb-4 mb-lg-5">
        <p class="text-uppercase text-secondary small fw-semibold mb-2">Kết nối và tham gia</p>
        <h1 class="page-heading display-5 fw-bold">Sự kiện nội bộ</h1>
        <p class="lead text-secondary mb-0">Khám phá các sự kiện sắp diễn ra và đăng ký tham gia.</p>
    </header>
    <asp:Panel ID="EmptyPanel" runat="server" CssClass="alert alert-light border" Visible="false">
        Hiện chưa có sự kiện nào được công bố.
    </asp:Panel>
    <div class="row g-4">
        <asp:Repeater ID="EventsRepeater" runat="server">
            <ItemTemplate>
                <div class="col-12 col-md-6 col-xl-4">
                    <article class="card event-card">
                        <div class="card-body d-flex flex-column p-4">
                            <p class="event-meta mb-2"><%#: Eval("StartAt", "{0:dd/MM/yyyy HH:mm}") %></p>
                            <h2 class="card-title h4"><%#: Eval("Title") %></h2>
                            <p class="event-meta mb-2"><%#: Eval("Location") %></p>
                            <p class="card-text text-secondary flex-grow-1"><%#: Eval("Description") %></p>
                            <a class="btn btn-primary align-self-start" href='<%# ResolveUrl("~/EventDetails.aspx?id=" + Eval("EventId")) %>'>Xem chi tiết</a>
                        </div>
                    </article>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>
</asp:Content>
