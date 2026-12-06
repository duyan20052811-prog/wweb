<%@ Page Title="Sự kiện của tôi" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="MyEvents.aspx.cs" Inherits="MyEventsPage" %>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <h2 class="mb-3">Sự kiện của tôi</h2>
  <div class="table-responsive bg-white rounded-3 shadow-sm p-3">
    <table class="table align-middle mb-0">
      <thead><tr><th>Sự kiện</th><th>Thời gian</th><th>Địa điểm</th><th></th></tr></thead>
      <tbody>
        <asp:Repeater ID="rptMine" runat="server" OnItemCommand="rptMine_ItemCommand">
          <ItemTemplate>
            <tr>
              <td><%#: Eval("Title") %></td>
              <td><%#: Eval("StartTime", "{0:dd/MM/yyyy HH:mm}") %></td>
              <td><%#: Eval("Location") %></td>
              <td><asp:LinkButton runat="server" CommandName="cancel" CommandArgument='<%# Eval("RegistrationId") %>' CssClass="btn btn-sm btn-outline-danger" OnClientClick="return confirm('Hủy đăng ký?');">Hủy đăng ký</asp:LinkButton></td>
            </tr>
          </ItemTemplate>
        </asp:Repeater>
      </tbody>
    </table>
  </div>
  <asp:Label ID="lblMessage" runat="server" CssClass="d-block mt-3" />
</asp:Content>
