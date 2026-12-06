<%@ Page Title="Danh sách sự kiện" Language="C#" MasterPageFile="~/Site.master" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <h2 class="mb-4">Danh sách sự kiện</h2>

    <div class="card shadow-sm mb-4">
        <div class="card-body">

            <div class="row g-3 align-items-end">

                <div class="col-12 col-md-5">
                    <label class="form-label" for="eventSearch">
                        Tìm kiếm sự kiện
                    </label>

                    <input
                        type="search"
                        id="eventSearch"
                        class="form-control"
                        placeholder="Tìm theo tên hoặc địa điểm..." />
                </div>

                <div class="col-12 col-md-3">
                    <label class="form-label" for="eventFilter">
                        Trạng thái
                    </label>

                    <select id="eventFilter" class="form-select">
                        <option value="all">Tất cả sự kiện</option>
                        <option value="available">Còn chỗ</option>
                        <option value="full">Hết chỗ</option>
                    </select>
                </div>

                <div class="col-12 col-md-3">
                    <label class="form-label" for="eventSort">
                        Sắp xếp
                    </label>

                    <select id="eventSort" class="form-select">
                        <option value="default">Mặc định</option>
                        <option value="name">Tên A - Z</option>
                        <option value="date">Thời gian gần nhất</option>
                        <option value="remaining">Nhiều chỗ nhất</option>
                    </select>
                </div>

                <div class="col-12 col-md-1">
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

    <p id="eventStatus" class="text-muted mb-3" aria-live="polite">
        Đang tải...
    </p>

    <div
        id="eventList"
        class="row g-4"
        data-api='<%= ResolveUrl("~/Api/Events.ashx") %>'>
    </div>

    <script src='<%= ResolveUrl("~/Scripts/events.js") %>'></script>

</asp:Content>