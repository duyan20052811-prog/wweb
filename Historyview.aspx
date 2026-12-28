<%@ Page Title="Lịch sử truy cập" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Historyview.aspx.cs" Inherits="HistoryViewPage" %>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <div class="form-box shadow-sm">
    <h2>Lịch sử truy cập trong phiên</h2>
    <asp:Label ID="lblAccessCode" runat="server" CssClass="d-block mb-3 fw-semibold" />
    <asp:Repeater ID="rptHistory" runat="server">
      <HeaderTemplate><ol class="mb-0"></HeaderTemplate>
      <ItemTemplate>
        <li><%# Container.ItemIndex + 1 %>. <%# System.Web.HttpUtility.HtmlEncode(Convert.ToString(Container.DataItem)) %></li>
      </ItemTemplate>
      <FooterTemplate></ol></FooterTemplate>
    </asp:Repeater>
  </div>
</asp:Content>
