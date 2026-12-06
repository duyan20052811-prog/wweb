<%@ Page Title="Thông tin sự kiện" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="EventForm.aspx.cs" Inherits="AdminEventFormPage" %>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <div class="form-box shadow-sm">
    <h2>Thông tin sự kiện</h2>
    <label class="form-label mt-2">Tên sự kiện</label>
    <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" MaxLength="200" />
    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtTitle" ErrorMessage="Nhập tên sự kiện" CssClass="text-danger" Display="Dynamic" />
    <label class="form-label mt-2">Địa điểm</label>
    <asp:TextBox ID="txtLocation" runat="server" CssClass="form-control" MaxLength="200" />
    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtLocation" ErrorMessage="Nhập địa điểm" CssClass="text-danger" Display="Dynamic" />
    <label class="form-label mt-2">Thời gian</label>
    <asp:TextBox ID="txtStart" runat="server" CssClass="form-control" TextMode="DateTimeLocal" />
    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtStart" ErrorMessage="Chọn thời gian" CssClass="text-danger" Display="Dynamic" />
    <label class="form-label mt-2">Số chỗ</label>
    <asp:TextBox ID="txtCapacity" runat="server" CssClass="form-control" TextMode="Number" />
    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtCapacity" ErrorMessage="Nhập số chỗ" CssClass="text-danger" Display="Dynamic" />
    <asp:RangeValidator runat="server" ControlToValidate="txtCapacity" Type="Integer" MinimumValue="1" MaximumValue="10000" ErrorMessage="Số chỗ từ 1 đến 10000" CssClass="text-danger" Display="Dynamic" />
    <label class="form-label mt-2">Mô tả</label>
    <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" />
    <asp:Button ID="btnSave" runat="server" Text="Lưu" CssClass="btn btn-success w-100 mt-3" OnClick="btnSave_Click" />
    <asp:Label ID="lblMessage" runat="server" CssClass="d-block mt-3" />
    <a class="d-block mt-2" href="Events.aspx">← Về danh sách</a>
  </div>
</asp:Content>
