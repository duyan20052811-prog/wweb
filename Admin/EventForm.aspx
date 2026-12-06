<%@ Page Title="Thông tin sự kiện" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="EventForm.aspx.cs" Inherits="AdminEventFormPage" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="form-box shadow-sm">

        <h2 class="mb-3">Thông tin sự kiện</h2>

        <label class="form-label mt-2" for="txtTitle">
            Tên sự kiện
        </label>

        <asp:TextBox
            ID="txtTitle"
            runat="server"
            ClientIDMode="Static"
            CssClass="form-control"
            MaxLength="200" />

        <span id="titleError" class="text-danger small"></span>

        <asp:RequiredFieldValidator
            runat="server"
            ControlToValidate="txtTitle"
            ErrorMessage="Nhập tên sự kiện"
            EnableClientScript="false"
            CssClass="text-danger"
            Display="Dynamic" />

        <label class="form-label mt-2" for="txtLocation">
            Địa điểm
        </label>

        <asp:TextBox
            ID="txtLocation"
            runat="server"
            ClientIDMode="Static"
            CssClass="form-control"
            MaxLength="200" />

        <span id="locationError" class="text-danger small"></span>

        <asp:RequiredFieldValidator
            runat="server"
            ControlToValidate="txtLocation"
            ErrorMessage="Nhập địa điểm"
            EnableClientScript="false"
            CssClass="text-danger"
            Display="Dynamic" />

        <label class="form-label mt-2" for="txtStart">
            Thời gian tổ chức
        </label>

        <asp:TextBox
            ID="txtStart"
            runat="server"
            ClientIDMode="Static"
            CssClass="form-control"
            TextMode="DateTimeLocal" />

        <span id="startError" class="text-danger small"></span>

        <asp:RequiredFieldValidator
            runat="server"
            ControlToValidate="txtStart"
            ErrorMessage="Chọn thời gian"
            EnableClientScript="false"
            CssClass="text-danger"
            Display="Dynamic" />

        <label class="form-label mt-2" for="txtCapacity">
            Số lượng người tham gia tối đa
        </label>

        <asp:TextBox
            ID="txtCapacity"
            runat="server"
            ClientIDMode="Static"
            CssClass="form-control"
            TextMode="Number"
            min="1"
            max="10000"
            step="1" />

        <span id="capacityError" class="text-danger small"></span>

        <asp:RequiredFieldValidator
            runat="server"
            ControlToValidate="txtCapacity"
            ErrorMessage="Nhập số chỗ"
            EnableClientScript="false"
            CssClass="text-danger"
            Display="Dynamic" />

        <asp:RangeValidator
            runat="server"
            ControlToValidate="txtCapacity"
            Type="Integer"
            MinimumValue="1"
            MaximumValue="10000"
            ErrorMessage="Số chỗ từ 1 đến 10000"
            EnableClientScript="false"
            CssClass="text-danger"
            Display="Dynamic" />

        <label class="form-label mt-2" for="txtDescription">
            Mô tả sự kiện
        </label>

        <asp:TextBox
            ID="txtDescription"
            runat="server"
            ClientIDMode="Static"
            CssClass="form-control"
            TextMode="MultiLine"
            Rows="4" />

        <div id="descriptionCount"
             class="text-muted small text-end mt-1">
            0 ký tự
        </div>

        <asp:Button
            ID="btnSave"
            runat="server"
            ClientIDMode="Static"
            Text="Lưu sự kiện"
            CssClass="btn btn-success w-100 mt-3"
            OnClick="btnSave_Click" />

        <asp:Label
            ID="lblMessage"
            runat="server"
            CssClass="d-block mt-3" />

        <a class="d-block mt-3" href="Events.aspx">
            ← Về danh sách
        </a>

    </div>

    <script src='<%= ResolveUrl("~/Scripts/admin/eventForm.js") %>'></script>

</asp:Content>