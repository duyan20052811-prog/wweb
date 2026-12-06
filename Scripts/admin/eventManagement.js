document.addEventListener("DOMContentLoaded", function () {
    const search = document.getElementById("adminEventSearch");
    const filter = document.getElementById("adminEventFilter");
    const sort = document.getElementById("adminEventSort");
    const reset = document.getElementById("btnReset");
    const table = document.getElementById("adminEventTable");
    const status = document.getElementById("adminEventStatus");

    if (!search || !filter || !sort || !reset || !table || !status) return;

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

    function getSeats(row) {
        const parts = row.cells[2].textContent.trim().split("/");

        return {
            registered: Number(parts[0]),
            capacity: Number(parts[1])
        };
    }

    function render() {
        const keyword = search.value.trim().toLowerCase();
        const result = [...rows];

        switch (sort.value) {
            case "name":
                result.sort((a, b) =>
                    a.cells[0].textContent.trim().localeCompare(
                        b.cells[0].textContent.trim(), "vi"
                    )
                );
                break;

            case "date":
                result.sort((a, b) =>
                    parseDate(a.cells[1].textContent) -
                    parseDate(b.cells[1].textContent)
                );
                break;

            case "registered":
                result.sort((a, b) =>
                    getSeats(b).registered -
                    getSeats(a).registered
                );
                break;
        }

        let count = 0;

        result.forEach(function (row) {
            const title = row.cells[0].textContent.toLowerCase();
            const seats = getSeats(row);

            const matchSearch = title.includes(keyword);

            let matchFilter = true;

            if (filter.value === "available") {
                matchFilter = seats.registered < seats.capacity;
            }

            if (filter.value === "full") {
                matchFilter = seats.registered >= seats.capacity;
            }

            const visible = matchSearch && matchFilter;

            row.hidden = !visible;

            if (visible) count++;

            tbody.appendChild(row);
        });

        status.textContent = count > 0
            ? "Hiển thị " + count + "/" + rows.length + " sự kiện."
            : "Không tìm thấy sự kiện phù hợp.";
    }

    search.addEventListener("input", render);
    filter.addEventListener("change", render);
    sort.addEventListener("change", render);

    reset.addEventListener("click", function (e) {
        e.preventDefault();

        search.value = "";
        filter.selectedIndex = 0;
        sort.selectedIndex = 0;

        render();
    });

    render();
});

function confirmDeleteEvent(button) {
    const row = button.closest("tr");
    const title = row.cells[0].textContent.trim();

    return confirm(
        'Bạn có chắc chắn muốn xóa sự kiện "' +
        title +
        '" không?'
    );
}