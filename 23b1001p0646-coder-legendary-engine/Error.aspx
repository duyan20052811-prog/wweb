<%@ Page Title="Đã xảy ra lỗi" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Error.aspx.cs" Inherits="EventPortal.ErrorPage" %>
<asp:Content ID="Title" ContentPlaceHolderID="TitleContent" runat="server">Đã xảy ra lỗi</asp:Content>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <div class="alert alert-warning">
        <h1 class="h4">Không thể hoàn tất yêu cầu</h1>
        <p class="mb-0">Vui lòng thử lại. Nếu vừa cài đặt dự án, hãy kiểm tra kết nối SQL Server và chạy script <code>Database/Schema.sql</code>.</p>
    </div>
</asp:Content>
