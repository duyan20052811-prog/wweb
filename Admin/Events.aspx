<%@ Page Title="Quản lý sự kiện" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Events.aspx.cs" Inherits="AdminEventsPage" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <ul class="nav nav-pills mb-3">

        <li class="nav-item">
            <a class="nav-link" href="Dashboard.aspx">Tổng quan</a>
        </li>

        <li class="nav-item">
            <a class="nav-link active" href="Events.aspx">Sự kiện</a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="Users.aspx">Người dùng</a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="Registrations.aspx">Người tham gia</a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="Attendance.aspx">Điểm danh</a>
        </li>

    </ul>

    <div class="d-flex justify-content-between align-items-center mb-4">

        <h2>Quản lý sự kiện</h2>

        <a class="btn btn-success" href="EventForm.aspx">
            + Thêm sự kiện
        </a>

    </div>

    <div class="card shadow-sm mb-4">

        <div class="card-body">

            <div class="row g-3 align-items-end">

                <div class="col-12 col-md-4">

                    <label class="form-label" for="adminEventSearch">
                        Tìm kiếm
                    </label>

                    <input
                        type="search"
                        id="adminEventSearch"
                        class="form-control"
                        placeholder="Nhập tên sự kiện..." />

                </div>

                <div class="col-12 col-md-3">

                    <label class="form-label" for="adminEventFilter">
                        Trạng thái
                    </label>

                    <select id="adminEventFilter" class="form-select">
                        <option value="all">Tất cả sự kiện</option>
                        <option value="available">Còn chỗ</option>
                        <option value="full">Hết chỗ</option>
                    </select>

                </div>

                <div class="col-12 col-md-3">

                    <label class="form-label" for="adminEventSort">
                        Sắp xếp
                    </label>

                    <select id="adminEventSort" class="form-select">

                        <option value="default">Mặc định</option>
                        <option value="name">Tên A - Z</option>
                        <option value="date">Thời gian tăng dần</option>
                        <option value="registered">Nhiều người đăng ký nhất</option>

                    </select>

                </div>

                <div class="col-12 col-md-2">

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

    <p id="adminEventStatus"
       class="text-muted mb-3"
       aria-live="polite">
    </p>

    <div class="table-responsive bg-white rounded-3 shadow-sm p-3">

        <table id="adminEventTable" class="table align-middle mb-0">

            <thead>

                <tr>
                    <th>Sự kiện</th>
                    <th>Thời gian</th>
                    <th>Đã đăng ký</th>
                    <th>Thao tác</th>
                </tr>

            </thead>

            <tbody>

                <asp:Repeater
                    ID="rptAdmin"
                    runat="server"
                    OnItemCommand="rptAdmin_ItemCommand">

                    <ItemTemplate>

                        <tr class="event-row">

                            <td>
                                <%#: Eval("Title") %>
                            </td>

                            <td>
                                <%#: Eval("StartTime", "{0:dd/MM/yyyy HH:mm}") %>
                            </td>

                            <td>
                                <%#: Eval("Registered") %>/<%#: Eval("Capacity") %>
                            </td>

                            <td>

                                <a class="btn btn-sm btn-outline-primary"
                                   href='EventForm.aspx?id=<%# Eval("Id") %>'>
                                    Sửa
                                </a>

                                <a class="btn btn-sm btn-outline-secondary"
                                   href='Registrations.aspx?id=<%# Eval("Id") %>'>
                                    Người đăng ký
                                </a>

                                <a class="btn btn-sm btn-outline-info"
                                   href='Attendance.aspx?id=<%# Eval("Id") %>'>
                                    Điểm danh
                                </a>

                                <asp:LinkButton
                                    runat="server"
                                    CommandName="delete"
                                    CommandArgument='<%# Eval("Id") %>'
                                    CssClass="btn btn-sm btn-outline-danger"
                                    OnClientClick="return confirmDeleteEvent(this);">

                                    Xóa

                                </asp:LinkButton>

                            </td>

                        </tr>

                    </ItemTemplate>

                </asp:Repeater>

            </tbody>

        </table>

    </div>

    <asp:Label
        ID="lblMessage"
        runat="server"
        CssClass="d-block mt-3" />

    <script src='<%= ResolveUrl("~/Scripts/admin/eventManagement.js") %>'></script>

</asp:Content>