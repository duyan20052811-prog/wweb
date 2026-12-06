document.addEventListener("DOMContentLoaded", function () {
    const search = document.getElementById("registrationSearch");
    const department = document.getElementById("departmentFilter");
    const sort = document.getElementById("registrationSort");
    const reset = document.getElementById("btnReset");
    const table = document.getElementById("registrationTable");
    const status = document.getElementById("registrationStatus");

    if (!search || !department || !sort ||
        !reset || !table || !status) return;

    const tbody = table.querySelector("tbody");
    const rows = Array.from(tbody.querySelectorAll(".registration-row"));

    function render() {
        const keyword = search.value.trim().toLowerCase();
        const selectedDepartment = department.value;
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

            const matchSearch =
                code.toLowerCase().includes(keyword) ||
                name.toLowerCase().includes(keyword) ||
                email.toLowerCase().includes(keyword);

            const matchDepartment =
                selectedDepartment === "all" ||
                userDepartment === selectedDepartment;

            const visible = matchSearch && matchDepartment;

            row.hidden = !visible;

            if (visible) count++;

            tbody.appendChild(row);
        });

        status.textContent = count > 0
            ? "Hiển thị " + count + "/" + rows.length + " người tham gia."
            : "Không tìm thấy người tham gia phù hợp.";
    }

    search.addEventListener("input", render);
    department.addEventListener("change", render);
    sort.addEventListener("change", render);

    reset.addEventListener("click", function (e) {
        e.preventDefault();

        search.value = "";
        department.selectedIndex = 0;
        sort.selectedIndex = 0;

        render();
    });

    render();
});