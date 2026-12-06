<%@ Page Title="Đăng ký tài khoản" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Register.aspx.cs" Inherits="RegisterPage" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="form-box shadow-sm">

        <img class="auth-img" src="Images/event-3.jpg" alt="EventHub" />

        <h2>Đăng ký tài khoản</h2>

        <label class="form-label mt-2" for="txtCode">
            Mã nhân viên
        </label>

        <asp:TextBox
            ID="txtCode"
            runat="server"
            ClientIDMode="Static"
            CssClass="form-control"
            MaxLength="20" />

        <span id="codeError" class="text-danger small"></span>

        <asp:RequiredFieldValidator
            runat="server"
            ControlToValidate="txtCode"
            ErrorMessage="Nhập mã nhân viên"
            EnableClientScript="false"
            CssClass="text-danger"
            Display="Dynamic" />

        <label class="form-label mt-2" for="txtName">
            Họ tên
        </label>

        <asp:TextBox
            ID="txtName"
            runat="server"
            ClientIDMode="Static"
            CssClass="form-control"
            MaxLength="100" />

        <span id="nameError" class="text-danger small"></span>

        <asp:RequiredFieldValidator
            runat="server"
            ControlToValidate="txtName"
            ErrorMessage="Nhập họ tên"
            EnableClientScript="false"
            CssClass="text-danger"
            Display="Dynamic" />

        <label class="form-label mt-2" for="txtEmail">
            Email
        </label>

        <asp:TextBox
            ID="txtEmail"
            runat="server"
            ClientIDMode="Static"
            CssClass="form-control"
            TextMode="Email"
            MaxLength="150" />

        <span id="emailError" class="text-danger small"></span>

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
            ErrorMessage="Email không đúng định dạng"
            EnableClientScript="false"
            CssClass="text-danger"
            Display="Dynamic" />

        <label class="form-label mt-2" for="ddlDepartment">
            Phòng ban
        </label>

        <asp:DropDownList
            ID="ddlDepartment"
            runat="server"
            ClientIDMode="Static"
            CssClass="form-select">

            <asp:ListItem>Kỹ thuật</asp:ListItem>
            <asp:ListItem>Nhân sự</asp:ListItem>
            <asp:ListItem>Kinh doanh</asp:ListItem>

        </asp:DropDownList>

        <label class="form-label mt-2" for="txtPassword">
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

        <asp:RegularExpressionValidator
            runat="server"
            ControlToValidate="txtPassword"
            ValidationExpression=".{6,}"
            ErrorMessage="Mật khẩu tối thiểu 6 ký tự"
            EnableClientScript="false"
            CssClass="text-danger"
            Display="Dynamic" />

        <label class="form-label mt-2" for="txtConfirm">
            Nhập lại mật khẩu
        </label>

        <asp:TextBox
            ID="txtConfirm"
            runat="server"
            ClientIDMode="Static"
            CssClass="form-control"
            TextMode="Password" />

        <span id="confirmError" class="text-danger small"></span>

        <asp:RequiredFieldValidator
            runat="server"
            ControlToValidate="txtConfirm"
            ErrorMessage="Nhập lại mật khẩu"
            EnableClientScript="false"
            CssClass="text-danger"
            Display="Dynamic" />

        <asp:CompareValidator
            runat="server"
            ControlToValidate="txtConfirm"
            ControlToCompare="txtPassword"
            ErrorMessage="Mật khẩu không khớp"
            EnableClientScript="false"
            CssClass="text-danger"
            Display="Dynamic" />

        <div class="form-check mt-2">

            <input
                type="checkbox"
                class="form-check-input show-password"
                id="showPw" />

            <label class="form-check-label" for="showPw">
                Hiện mật khẩu
            </label>

        </div>

        <asp:Button
            ID="btnCreate"
            runat="server"
            ClientIDMode="Static"
            Text="Tạo tài khoản"
            CssClass="btn btn-success w-100 mt-3"
            OnClick="btnCreate_Click" />

        <asp:Label
            ID="lblMessage"
            runat="server"
            CssClass="d-block mt-3" />

    </div>

    <script src="Scripts/register.js"></script>

</asp:Content>