<%@ Page Title="Danh sách đăng ký" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Registrations.aspx.cs" Inherits="EventPortal.Admin.RegistrationsPage" %>
<asp:Content ID="Title" ContentPlaceHolderID="TitleContent" runat="server">Danh sách đăng ký</asp:Content>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-4">
        <div>
            <p class="text-secondary mb-1">Quản lý người tham gia</p>
            <h1 class="page-heading h2 fw-bold mb-1">Danh sách đăng ký</h1>
            <p class="mb-0"><asp:Literal ID="EventTitle" runat="server" /></p>
        </div>
        <asp:HyperLink ID="BackLink" runat="server" NavigateUrl="~/Admin/Events.aspx" CssClass="btn btn-outline-secondary">Quay lại sự kiện</asp:HyperLink>
    </div>
    <asp:Label ID="MessageLabel" runat="server" CssClass="alert alert-info d-block" Visible="false" />
    <div class="table-responsive bg-white rounded shadow-sm">
        <asp:GridView ID="RegistrationsGrid" runat="server" AutoGenerateColumns="false" DataKeyNames="RegistrationId" CssClass="table table-hover align-middle mb-0 admin-table" GridLines="None" EmptyDataText="Chưa có lượt đăng ký." OnRowDeleting="RegistrationsGrid_RowDeleting">
            <Columns>
                <asp:BoundField DataField="FullName" HeaderText="Họ và tên" />
                <asp:BoundField DataField="Email" HeaderText="Email" />
                <asp:BoundField DataField="CreatedAt" HeaderText="Thời gian đăng ký" DataFormatString="{0:dd/MM/yyyy HH:mm}" />
                <asp:TemplateField HeaderText="Thao tác">
                    <ItemTemplate>
                        <asp:LinkButton ID="DeleteButton" runat="server" CommandName="Delete" CausesValidation="false" CssClass="btn btn-sm btn-outline-danger" OnClientClick="return confirm('Bạn có chắc muốn xóa đăng ký này?');">Xóa</asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
