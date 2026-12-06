document.addEventListener("DOMContentLoaded", function () {
    const search = document.getElementById("userSearch");
    const department = document.getElementById("departmentFilter");
    const role = document.getElementById("roleFilter");
    const sort = document.getElementById("userSort");
    const reset = document.getElementById("btnReset");
    const table = document.getElementById("userTable");
    const status = document.getElementById("userStatus");

    if (!search || !department || !role || !sort ||
        !reset || !table || !status) return;

    const tbody = table.querySelector("tbody");
    const rows = Array.from(tbody.querySelectorAll(".user-row"));

    function render() {
        const keyword = search.value.trim().toLowerCase();
        const selectedDepartment = department.value;
        const selectedRole = role.value;

        const result = [...rows];

        switch (sort.value) {
            case "code":
                result.sort((a, b) =>
                    a.cells[0].textContent.trim().localeCompare(
                        b.cells[0].textContent.trim()
                    )
                );
                break;

            case "name":
                result.sort((a, b) =>
                    a.cells[1].textContent.trim().localeCompare(
                        b.cells[1].textContent.trim(), "vi"
                    )
                );
                break;
        }

        let count = 0;

        result.forEach(function (row) {
            const code = row.cells[0].textContent.trim();
            const name = row.cells[1].textContent.trim();
            const userDepartment = row.cells[2].textContent.trim();
            const email = row.cells[3].textContent.trim();
            const userRole = row.cells[4].textContent.trim();

            const matchSearch =
                code.toLowerCase().includes(keyword) ||
                name.toLowerCase().includes(keyword) ||
                email.toLowerCase().includes(keyword);

            const matchDepartment =
                selectedDepartment === "all" ||
                userDepartment === selectedDepartment;

            const matchRole =
                selectedRole === "all" ||
                userRole === selectedRole;

            const visible =
                matchSearch && matchDepartment && matchRole;

            row.hidden = !visible;

            if (visible) count++;

            tbody.appendChild(row);
        });

        status.textContent = count > 0
            ? "Hiển thị " + count + "/" + rows.length + " người dùng."
            : "Không tìm thấy người dùng phù hợp.";
    }

    search.addEventListener("input", render);
    department.addEventListener("change", render);
    role.addEventListener("change", render);
    sort.addEventListener("change", render);

    reset.addEventListener("click", function (e) {
        e.preventDefault();

        search.value = "";
        department.selectedIndex = 0;
        role.selectedIndex = 0;
        sort.selectedIndex = 0;

        render();
    });

    render();
});

function confirmLockUser(button) {
    const row = button.closest("tr");
    const code = row.cells[0].textContent.trim();
    const name = row.cells[1].textContent.trim();
    const action = button.textContent.trim().toLowerCase();

    return confirm(
        'Bạn có chắc chắn muốn ' + action + ' tài khoản "' +
        name + '" (' + code + ') không?'
    );
}