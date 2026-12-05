<%@ Page Title="Sự kiện" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <div class="hero">
    <div class="row align-items-center g-4">
      <div class="col-lg-7">
        <h1>Kết nối đồng nghiệp qua từng sự kiện</h1>
        <p class="lead">Khám phá, đăng ký và quản lý sự kiện nội bộ tại một nơi.</p>
        <a class="btn btn-light btn-lg" href="Events.aspx">Xem tất cả sự kiện</a>
      </div>
      <div class="col-lg-5"><img src="Images/hero.jpg" alt="Lịch sự kiện" /></div>
    </div>
  </div>
  <h3 class="mb-3">Sự kiện sắp diễn ra</h3>
  <asp:Repeater ID="rptEvents" runat="server">
    <HeaderTemplate><div class="row g-4"></HeaderTemplate>
    <ItemTemplate>
      <div class="col-12 col-md-6 col-lg-4">
        <div class="card event-card h-100">
          <img class="event-img" alt="" src='Images/event-<%# ((int)Eval("Id") + 2) % 3 + 1 %>.jpg' />
          <div class="card-body">
            <h5 class="card-title"><%#: Eval("Title") %></h5>
            <p class="mb-1">🕒 <%#: Eval("StartTime", "{0:dd/MM/yyyy HH:mm}") %></p>
            <p>📍 <%#: Eval("Location") %></p>
            <a class="btn btn-primary" href='EventDetail.aspx?id=<%# Eval("Id") %>'>Xem và đăng ký</a>
          </div>
        </div>
      </div>
    </ItemTemplate>
    <FooterTemplate></div></FooterTemplate>
  </asp:Repeater>
</asp:Content>
