<%@ Page Title="Danh sách sự kiện" Language="C#" MasterPageFile="~/Site.master" %>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <h2 class="mb-3">Danh sách sự kiện</h2>
  <input type="search" id="eventSearch" class="form-control mb-3" placeholder="Tìm theo tên hoặc địa điểm..." />
  <p id="eventStatus">Đang tải...</p>
  <div id="eventList" class="row g-4" data-api='<%= ResolveUrl("~/Api/Events.ashx") %>'></div>
  <script src='<%= ResolveUrl("~/Scripts/events.js") %>'></script>
</asp:Content>
