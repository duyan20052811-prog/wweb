<%@ Page Title="Quản lý điểm danh" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Attendance.aspx.cs" Inherits="AdminAttendancePage" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <ul class="nav nav-pills mb-3">

        <li class="nav-item">
            <a class="nav-link" href="Dashboard.aspx">Tổng quan</a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="Events.aspx">Sự kiện</a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="Users.aspx">Người dùng</a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="Registrations.aspx">Người tham gia</a>
        </li>

        <li class="nav-item">
            <a class="nav-link active" href="Attendance.aspx">Điểm danh</a>
        </li>

    </ul>

    <h2 class="mb-4">Quản lý điểm danh</h2>

    <label class="form-label" for="ddlEvent">Sự kiện</label>

    <asp:DropDownList
        ID="ddlEvent"
        runat="server"
        ClientIDMode="Static"
        CssClass="form-select mb-3"
        AutoPostBack="true"
        OnSelectedIndexChanged="ddlEvent_SelectedIndexChanged" />

    <div class="row g-3 mb-4">

        <div class="col-4">

            <div class="card shadow-sm text-center p-3">

                <div class="text-muted">Tổng số</div>

                <h3 id="totalPeople" class="text-primary mb-0">
                    0
                </h3>

            </div>

        </div>

        <div class="col-4">

            <div class="card shadow-sm text-center p-3">

                <div class="text-muted">Có mặt</div>

                <h3 id="totalPresent" class="text-success mb-0">
                    0
                </h3>

            </div>

        </div>

        <div class="col-4">

            <div class="card shadow-sm text-center p-3">

                <div class="text-muted">Vắng mặt</div>

                <h3 id="totalAbsent" class="text-danger mb-0">
                    0
                </h3>

            </div>

        </div>

    </div>

    <div class="card shadow-sm mb-4">

        <div class="card-body">

            <label class="form-label fw-semibold">
                Tỷ lệ điểm danh
            </label>

            <div class="progress" style="height: 24px;">

                <div
                    id="attendanceProgress"
                    class="progress-bar bg-success"
                    role="progressbar"
                    aria-label="Tỷ lệ điểm danh"
                    aria-valuemin="0"
                    aria-valuemax="100"
                    aria-valuenow="0"
                    style="width: 0%;">

                    0%

                </div>

            </div>

        </div>

    </div>

    <div class="card shadow-sm mb-4">

        <div class="card-body">

            <div class="row g-3 align-items-end">

                <div class="col-12 col-lg-4">

                    <label class="form-label" for="attendanceSearch">
                        Tìm kiếm
                    </label>

                    <input
                        type="search"
                        id="attendanceSearch"
                        class="form-control"
                        placeholder="Mã nhân viên hoặc họ tên..." />

                </div>

                <div class="col-12 col-lg-3">

                    <label class="form-label" for="departmentFilter">
                        Phòng ban
                    </label>

                    <select id="departmentFilter" class="form-select">

                        <option value="all">Tất cả phòng ban</option>
                        <option value="Kỹ thuật">Kỹ thuật</option>
                        <option value="Nhân sự">Nhân sự</option>
                        <option value="Kinh doanh">Kinh doanh</option>

                    </select>

                </div>

                <div class="col-12 col-lg-3">

                    <label class="form-label" for="attendanceFilter">
                        Trạng thái
                    </label>

                    <select id="attendanceFilter" class="form-select">

                        <option value="all">Tất cả</option>
                        <option value="present">Có mặt</option>
                        <option value="absent">Vắng mặt</option>

                    </select>

                </div>

                <div class="col-12 col-lg-2">

                    <button
                        type="button"
                        id="btnReset"
                        class="btn btn-outline-secondary w-100">

                        Xóa lọc

                    </button>

                </div>

            </div>

        </div>

    </div>

    <div class="d-flex flex-wrap gap-2 mb-3">

        <button
            type="button"
            id="btnSelectAll"
            class="btn btn-outline-primary">

            Chọn tất cả

        </button>

        <button
            type="button"
            id="btnUnselectAll"
            class="btn btn-outline-secondary">

            Bỏ chọn tất cả

        </button>

    </div>

    <p id="attendanceStatus"
       class="text-muted mb-3"
       aria-live="polite">
    </p>

    <div class="table-responsive bg-white rounded-3 shadow-sm p-3">

        <table id="attendanceTable" class="table align-middle mb-0">

            <thead>

                <tr>

                    <th>Mã NV</th>
                    <th>Họ tên</th>
                    <th>Phòng ban</th>
                    <th class="text-center">Có mặt</th>

                </tr>

            </thead>

            <tbody>

                <asp:Repeater ID="rptAttend" runat="server">

                    <ItemTemplate>

                        <tr class="attendance-row">

                            <td><%#: Eval("Code") %></td>

                            <td><%#: Eval("FullName") %></td>

                            <td><%#: Eval("Department") %></td>

                            <td class="text-center">

                                <asp:CheckBox
                                    ID="chkPresent"
                                    runat="server"
                                    CssClass="attendance-checkbox attend"
                                    Checked='<%# Eval("IsPresent") %>' />
                                <asp:HiddenField
                                    ID="hidRegistrationId"
                                    runat="server"
                                    Value='<%# Eval("Id") %>' />

                            </td>

                        </tr>

                    </ItemTemplate>

                </asp:Repeater>

            </tbody>

        </table>

    </div>

    <asp:Button
        ID="btnSave"
        runat="server"
        Text="Lưu điểm danh"
        CssClass="btn btn-success mt-3"
        OnClientClick="if (!confirmAttendance()) return false;"
        OnClick="btnSave_Click" />

    <asp:Label
        ID="lblMessage"
        runat="server"
        CssClass="d-block mt-3" />

    <script src='<%= ResolveUrl("~/Scripts/admin/attendance.js") %>'></script>

</asp:Content>