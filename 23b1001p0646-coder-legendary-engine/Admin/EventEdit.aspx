<%@ Page Title="Thông tin sự kiện" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="EventEdit.aspx.cs" Inherits="EventPortal.Admin.EventEditPage" %>
<asp:Content ID="Title" ContentPlaceHolderID="TitleContent" runat="server">Thông tin sự kiện</asp:Content>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <section class="form-panel mx-auto">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <p class="text-secondary mb-1">Khu vực quản trị</p>
                <h1 class="page-heading h2 fw-bold mb-0"><asp:Literal ID="Heading" runat="server">Tạo sự kiện</asp:Literal></h1>
            </div>
            <asp:HyperLink ID="BackLink" runat="server" NavigateUrl="~/Admin/Events.aspx" CssClass="btn btn-outline-secondary">Quay lại</asp:HyperLink>
        </div>
        <div class="card border-0 shadow-sm">
            <div class="card-body p-4">
                <asp:Label ID="MessageLabel" runat="server" CssClass="alert alert-danger d-block" Visible="false" />
                <div class="mb-3">
                    <label class="form-label" for="<%= TitleText.ClientID %>">Tên sự kiện</label>
                    <asp:TextBox ID="TitleText" runat="server" CssClass="form-control" MaxLength="150" />
                    <asp:RequiredFieldValidator ID="TitleRequired" runat="server" ControlToValidate="TitleText" ValidationGroup="Event" CssClass="text-danger small" ErrorMessage="Vui lòng nhập tên sự kiện." Display="Dynamic" />
                </div>
                <div class="mb-3">
                    <label class="form-label" for="<%= DescriptionText.ClientID %>">Mô tả</label>
                    <asp:TextBox ID="DescriptionText" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5" />
                    <asp:RequiredFieldValidator ID="DescriptionRequired" runat="server" ControlToValidate="DescriptionText" ValidationGroup="Event" CssClass="text-danger small" ErrorMessage="Vui lòng nhập mô tả." Display="Dynamic" />
                </div>
                <div class="mb-3">
                    <label class="form-label" for="<%= LocationText.ClientID %>">Địa điểm</label>
                    <asp:TextBox ID="LocationText" runat="server" CssClass="form-control" MaxLength="200" />
                    <asp:RequiredFieldValidator ID="LocationRequired" runat="server" ControlToValidate="LocationText" ValidationGroup="Event" CssClass="text-danger small" ErrorMessage="Vui lòng nhập địa điểm." Display="Dynamic" />
                </div>
                <div class="row g-3 mb-3">
                    <div class="col-12 col-md-6">
                        <label class="form-label" for="<%= StartAtText.ClientID %>">Thời gian bắt đầu</label>
                        <asp:TextBox ID="StartAtText" runat="server" CssClass="form-control" TextMode="DateTimeLocal" />
                        <asp:RequiredFieldValidator ID="StartRequired" runat="server" ControlToValidate="StartAtText" ValidationGroup="Event" CssClass="text-danger small" ErrorMessage="Vui lòng chọn thời gian bắt đầu." Display="Dynamic" />
                    </div>
                    <div class="col-12 col-md-6">
                        <label class="form-label" for="<%= EndAtText.ClientID %>">Thời gian kết thúc</label>
                        <asp:TextBox ID="EndAtText" runat="server" CssClass="form-control" TextMode="DateTimeLocal" />
                        <asp:RequiredFieldValidator ID="EndRequired" runat="server" ControlToValidate="EndAtText" ValidationGroup="Event" CssClass="text-danger small" ErrorMessage="Vui lòng chọn thời gian kết thúc." Display="Dynamic" />
                    </div>
                </div>
                <div class="form-check mb-4">
                    <asp:CheckBox ID="PublishedCheck" runat="server" CssClass="form-check-input" />
                    <label class="form-check-label" for="<%= PublishedCheck.ClientID %>">Công bố sự kiện cho người dùng</label>
                </div>
                <asp:Button ID="SaveButton" runat="server" Text="Lưu sự kiện" CssClass="btn btn-primary" ValidationGroup="Event" OnClick="SaveButton_Click" />
            </div>
        </div>
    </section>
</asp:Content>
