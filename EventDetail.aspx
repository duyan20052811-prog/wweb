<%@ Page Title="Chi tiết sự kiện" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="EventDetail.aspx.cs" Inherits="EventDetailPage" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <asp:Panel ID="pnlEvent" runat="server">

        <div class="card event-card mb-4">
            <asp:Image
                ID="imgEvent"
                runat="server"
                CssClass="detail-img"
                AlternateText="Hình ảnh sự kiện" />

            <div class="card-body p-4">
                <h2 id="eventTitle">
                    <asp:Literal ID="litTitle" runat="server" Mode="Encode" />
                </h2>

                <p>
                    🕒 <asp:Literal ID="litTime" runat="server" Mode="Encode" />
                </p>

                <p>
                    📍 <asp:Literal ID="litLocation" runat="server" Mode="Encode" />
                </p>

                <p>
                    <asp:Literal ID="litDescription" runat="server" Mode="Encode" />
                </p>

                <p id="remainingSeats" class="fw-semibold" aria-live="polite">
                    <asp:Literal ID="litRemaining" runat="server" Mode="Encode" />
                </p>
            </div>
        </div>

        <div class="form-box shadow-sm">
            <h4>Đăng ký tham gia</h4>

            <label class="form-label mt-2" for="txtName">Họ tên</label>

            <asp:TextBox
                ID="txtName"
                runat="server"
                ClientIDMode="Static"
                CssClass="form-control"
                MaxLength="100" />

            <span id="nameError" class="text-danger small" aria-live="polite"></span>

            <asp:RequiredFieldValidator
                runat="server"
                ControlToValidate="txtName"
                ErrorMessage="Nhập họ tên"
                EnableClientScript="false"
                CssClass="text-danger"
                Display="Dynamic" />

            <label class="form-label mt-2" for="txtEmail">Email</label>

            <asp:TextBox
                ID="txtEmail"
                runat="server"
                ClientIDMode="Static"
                CssClass="form-control"
                TextMode="Email"
                MaxLength="150" />

            <span id="emailError" class="text-danger small" aria-live="polite"></span>

            <asp:RequiredFieldValidator
                runat="server"
                ControlToValidate="txtEmail"
                ErrorMessage="Nhập email"
                EnableClientScript="false"
                CssClass="text-danger"
                Display="Dynamic" />

            <asp:RegularExpressionValidator
                runat="server"
                ControlToValidate="txtEmail"
                ValidationExpression="^[^\s@]+@[^\s@]+\.[^\s@]+$"
                ErrorMessage="Email không hợp lệ"
                EnableClientScript="false"
                CssClass="text-danger"
                Display="Dynamic" />

            <asp:Button
                ID="btnRegister"
                runat="server"
                ClientIDMode="Static"
                UseSubmitBehavior="true"
                Text="Đăng ký"
                CssClass="btn btn-success w-100 mt-3"
                OnClick="btnRegister_Click" />

            <asp:Label
                ID="lblMessage"
                runat="server"
                ClientIDMode="Static"
                CssClass="d-block mt-3"
                aria-live="polite" />
        </div>

    </asp:Panel>

    <asp:Label
        ID="lblNotFound"
        runat="server"
        CssClass="alert alert-warning d-block"
        Visible="false">
        Không tìm thấy sự kiện.
    </asp:Label>

    <script src='<%= ResolveUrl("~/Scripts/eventDetail.js") %>'></script>

</asp:Content>