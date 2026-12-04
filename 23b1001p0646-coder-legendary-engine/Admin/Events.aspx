<%@ Page Title="Quản lý sự kiện" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Events.aspx.cs" Inherits="EventPortal.Admin.EventsPage" %>
<asp:Content ID="Title" ContentPlaceHolderID="TitleContent" runat="server">Quản lý sự kiện</asp:Content>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-4">
        <div>
            <p class="text-secondary mb-1">Khu vực quản trị</p>
            <h1 class="page-heading h2 fw-bold mb-0">Quản lý sự kiện</h1>
        </div>
        <asp:HyperLink ID="CreateLink" runat="server" NavigateUrl="~/Admin/EventEdit.aspx" CssClass="btn btn-primary">Tạo sự kiện</asp:HyperLink>
    </div>
    <asp:Label ID="MessageLabel" runat="server" CssClass="alert alert-info d-block" Visible="false" />
    <div class="table-responsive bg-white rounded shadow-sm">
        <asp:GridView ID="EventsGrid" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle mb-0 admin-table" GridLines="None" EmptyDataText="Chưa có sự kiện nào.">
            <Columns>
                <asp:BoundField DataField="Title" HeaderText="Sự kiện" />
                <asp:BoundField DataField="StartAt" HeaderText="Bắt đầu" DataFormatString="{0:dd/MM/yyyy HH:mm}" />
                <asp:BoundField DataField="Location" HeaderText="Địa điểm" />
                <asp:TemplateField HeaderText="Trạng thái">
                    <ItemTemplate>
                        <span class='<%# (bool)Eval("IsPublished") ? "badge text-bg-success" : "badge text-bg-secondary" %>'>
                            <%# (bool)Eval("IsPublished") ? "Đã công bố" : "Bản nháp" %>
                        </span>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Thao tác">
                    <ItemTemplate>
                        <div class="d-flex flex-wrap gap-2">
                            <asp:HyperLink runat="server" CssClass="btn btn-sm btn-outline-primary" NavigateUrl='<%# "EventEdit.aspx?id=" + Eval("EventId") %>'>Sửa</asp:HyperLink>
                            <asp:HyperLink runat="server" CssClass="btn btn-sm btn-outline-secondary" NavigateUrl='<%# "Registrations.aspx?eventId=" + Eval("EventId") %>'>Đăng ký</asp:HyperLink>
                        </div>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
