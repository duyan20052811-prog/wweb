<%@ Page Title="Đăng nhập" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="LoginPage" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="form-box shadow-sm">

        <img class="auth-img" src="Images/hero.jpg" alt="EventHub" />

        <h2 class="mb-3">Đăng nhập</h2>

        <label class="form-label" for="txtUser">Mã nhân viên</label>

        <asp:TextBox
            ID="txtUser"
            runat="server"
            ClientIDMode="Static"
            CssClass="form-control"
            MaxLength="50" />

        <span id="userError" class="text-danger small"></span>

        <asp:RequiredFieldValidator
            runat="server"
            ControlToValidate="txtUser"
            ErrorMessage="Nhập mã nhân viên"
            EnableClientScript="false"
            CssClass="text-danger"
            Display="Dynamic" />

        <label class="form-label mt-3" for="txtPassword">
            Mật khẩu
        </label>

        <asp:TextBox
            ID="txtPassword"
            runat="server"
            ClientIDMode="Static"
            CssClass="form-control"
            TextMode="Password" />

        <span id="passwordError" class="text-danger small"></span>

        <asp:RequiredFieldValidator
            runat="server"
            ControlToValidate="txtPassword"
            ErrorMessage="Nhập mật khẩu"
            EnableClientScript="false"
            CssClass="text-danger"
            Display="Dynamic" />

        <div class="form-check mt-3">

            <input
                type="checkbox"
                class="form-check-input show-password"
                id="showPassword" />

            <label class="form-check-label" for="showPassword">
                Hiện mật khẩu
            </label>

        </div>

        <asp:Button
            ID="btnLogin"
            runat="server"
            ClientIDMode="Static"
            Text="Đăng nhập"
            CssClass="btn btn-primary w-100 mt-3"
            OnClick="btnLogin_Click" />

        <asp:Label
            ID="lblMessage"
            runat="server"
            CssClass="d-block mt-3" />

    </div>

    <script src="Scripts/login.js"></script>

</asp:Content>