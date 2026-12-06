document.addEventListener("DOMContentLoaded", function () {
    const search = document.getElementById("myEventSearch");
    const sort = document.getElementById("myEventSort");
    const reset = document.getElementById("btnReset");
    const table = document.getElementById("myEventTable");
    const status = document.getElementById("myEventStatus");

    if (!search || !sort || !reset || !table || !status) return;

    const tbody = table.querySelector("tbody");
    const rows = Array.from(tbody.querySelectorAll(".event-row"));

    function parseDate(value) {
        const parts = value.trim().split(/[/ :]/);

        return new Date(
            Number(parts[2]),
            Number(parts[1]) - 1,
            Number(parts[0]),
            Number(parts[3]),
            Number(parts[4])
        ).getTime();
    }

    function render() {
        const keyword = search.value.toLowerCase().trim();
        const result = [...rows];

        switch (sort.value) {
            case "name":
                result.sort((a, b) =>
                    a.cells[0].textContent.trim().localeCompare(
                        b.cells[0].textContent.trim(), "vi"
                    )
                );
                break;

            case "dateAsc":
                result.sort((a, b) =>
                    parseDate(a.cells[1].textContent) -
                    parseDate(b.cells[1].textContent)
                );
                break;

            case "dateDesc":
                result.sort((a, b) =>
                    parseDate(b.cells[1].textContent) -
                    parseDate(a.cells[1].textContent)
                );
                break;
        }

        let count = 0;

        result.forEach(function (row) {
            const name = row.cells[0].textContent.toLowerCase();
            const location = row.cells[2].textContent.toLowerCase();

            const matched =
                name.includes(keyword) ||
                location.includes(keyword);

            row.hidden = !matched;

            if (matched) count++;

            tbody.appendChild(row);
        });

        status.textContent = count > 0
            ? "Hiển thị " + count + "/" + rows.length + " sự kiện."
            : "Không tìm thấy sự kiện phù hợp.";
    }

    search.addEventListener("input", render);

    sort.addEventListener("change", render);

    reset.addEventListener("click", function (e) {
        e.preventDefault();

        search.value = "";
        sort.selectedIndex = 0;

        render();
    });

    render();
});

function confirmCancel(button) {
    const row = button.closest("tr");
    const title = row.cells[0].textContent.trim();

    return confirm(
        'Bạn có chắc chắn muốn hủy đăng ký sự kiện "' +
        title +
        '" không?'
    );
}