<%@ Page Title="Sự kiện của tôi" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="MyEvents.aspx.cs" Inherits="MyEventsPage" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <h2 class="mb-4">Sự kiện của tôi</h2>

    <div class="card shadow-sm mb-4">

        <div class="card-body">

            <div class="row g-3 align-items-end">

                <div class="col-12 col-md-6">

                    <label class="form-label" for="myEventSearch">
                        Tìm kiếm sự kiện
                    </label>

                    <input
                        type="search"
                        id="myEventSearch"
                        class="form-control"
                        placeholder="Nhập tên hoặc địa điểm sự kiện..." />

                </div>

                <div class="col-12 col-md-4">

                    <label class="form-label" for="myEventSort">
                        Sắp xếp
                    </label>

                    <select id="myEventSort" class="form-select">

                        <option value="default">Mặc định</option>
                        <option value="name">Tên A - Z</option>
                        <option value="dateAsc">Thời gian tăng dần</option>
                        <option value="dateDesc">Thời gian giảm dần</option>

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

    <p id="myEventStatus"
       class="text-muted mb-3"
       aria-live="polite">
    </p>

    <div class="table-responsive bg-white rounded-3 shadow-sm p-3">

        <table id="myEventTable" class="table align-middle mb-0">

            <thead>

                <tr>

                    <th>Sự kiện</th>
                    <th>Thời gian</th>
                    <th>Địa điểm</th>
                    <th>Thao tác</th>

                </tr>

            </thead>

            <tbody>

                <asp:Repeater
                    ID="rptMine"
                    runat="server"
                    OnItemCommand="rptMine_ItemCommand">

                    <ItemTemplate>

                        <tr class="event-row">

                            <td>
                                <%#: Eval("Title") %>
                            </td>

                            <td>
                                <%#: Eval("StartTime", "{0:dd/MM/yyyy HH:mm}") %>
                            </td>

                            <td>
                                <%#: Eval("Location") %>
                            </td>

                            <td>

                                <asp:LinkButton
                                    runat="server"
                                    CommandName="cancel"
                                    CommandArgument='<%# Eval("RegistrationId") %>'
                                    CssClass="btn btn-sm btn-outline-danger"
                                    OnClientClick="return confirmCancel(this);">

                                    Hủy đăng ký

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

    <script src='<%= ResolveUrl("~/Scripts/myEvents.js") %>'></script>

</asp:Content>