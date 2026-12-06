document.addEventListener("DOMContentLoaded", function () {
    const search = document.getElementById("attendanceSearch");
    const department = document.getElementById("departmentFilter");
    const filter = document.getElementById("attendanceFilter");
    const table = document.getElementById("attendanceTable");
    const reset = document.getElementById("btnReset");
    const selectAll = document.getElementById("btnSelectAll");
    const unselectAll = document.getElementById("btnUnselectAll");
    const present = document.getElementById("totalPresent");
    const absent = document.getElementById("totalAbsent");
    const total = document.getElementById("totalPeople");
    const progress = document.getElementById("attendanceProgress");
    const status = document.getElementById("attendanceStatus");

    if (!table) return;

    const rows = Array.from(
        table.querySelectorAll(".attendance-row")
    );

    const boxes = Array.from(
        table.querySelectorAll("input[type='checkbox']")
    );

    function updateStatistics() {
        const checked = boxes.filter(box => box.checked).length;
        const unchecked = boxes.length - checked;

        const percent = boxes.length > 0
            ? Math.round(checked / boxes.length * 100)
            : 0;

        present.textContent = checked;
        absent.textContent = unchecked;
        total.textContent = boxes.length;

        progress.style.width = percent + "%";
        progress.textContent = percent + "%";
        progress.setAttribute("aria-valuenow", percent);
    }

    function render() {
        const keyword = search.value.trim().toLowerCase();
        let count = 0;

        rows.forEach(function (row) {
            const code = row.cells[0].textContent.trim();
            const name = row.cells[1].textContent.trim();
            const userDepartment = row.cells[2].textContent.trim();
            const checkbox = row.querySelector("input[type='checkbox']");

            const matchSearch =
                code.toLowerCase().includes(keyword) ||
                name.toLowerCase().includes(keyword);

            const matchDepartment =
                department.value === "all" ||
                userDepartment === department.value;

            let matchStatus = true;

            if (filter.value === "present") {
                matchStatus = checkbox.checked;
            }

            if (filter.value === "absent") {
                matchStatus = !checkbox.checked;
            }

            const visible =
                matchSearch && matchDepartment && matchStatus;

            row.hidden = !visible;

            row.classList.toggle("table-success", checkbox.checked);

            if (visible) count++;
        });

        status.textContent = count > 0
            ? "Hiển thị " + count + "/" + rows.length + " người tham gia."
            : "Không tìm thấy người tham gia phù hợp.";

        updateStatistics();
    }

    search.addEventListener("input", render);
    department.addEventListener("change", render);
    filter.addEventListener("change", render);

    boxes.forEach(function (box) {
        box.addEventListener("change", render);
    });

    selectAll.addEventListener("click", function () {
        boxes.forEach(function (box) {
            box.checked = true;
        });

        render();
    });

    unselectAll.addEventListener("click", function () {
        boxes.forEach(function (box) {
            box.checked = false;
        });

        render();
    });

    reset.addEventListener("click", function () {
        search.value = "";
        department.selectedIndex = 0;
        filter.selectedIndex = 0;

        render();
    });

    render();
});

function confirmAttendance() {
    const table = document.getElementById("attendanceTable");

    const total = table.querySelectorAll(
        "input[type='checkbox']"
    ).length;

    const present = table.querySelectorAll(
        "input[type='checkbox']:checked"
    ).length;

    return confirm(
        "Xác nhận lưu kết quả điểm danh?\n\n" +
        "Tổng số: " + total + " người\n" +
        "Có mặt: " + present + " người\n" +
        "Vắng mặt: " + (total - present) + " người"
    );
}