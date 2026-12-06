document.addEventListener("DOMContentLoaded", function () {
    const search = document.getElementById("dashboardSearch");
    const filter = document.getElementById("dashboardFilter");
    const sort = document.getElementById("dashboardSort");
    const reset = document.getElementById("btnReset");
    const table = document.getElementById("dashboardTable");
    const status = document.getElementById("dashboardStatus");
    const registered = document.getElementById("totalRegistered");
    const remaining = document.getElementById("totalRemaining");
    const overallProgress = document.getElementById("overallProgress");
    const overallPercent = document.getElementById("overallPercent");

    if (!table || !search || !filter || !sort || !reset || !status) return;

    const tbody = table.querySelector("tbody");
    const rows = Array.from(tbody.querySelectorAll(".dashboard-row"));

    function getPercent(row) {
        const value = Number(row.dataset.percent);

        return Number.isFinite(value)
            ? Math.max(0, Math.min(100, value))
            : 0;
    }

    function updateProgress() {
        rows.forEach(function (row) {
            const percent = getPercent(row);
            const bar = row.querySelector(".fill-progress");

            bar.style.width = percent + "%";
            bar.textContent = percent + "%";
            bar.setAttribute("aria-valuenow", percent);

            bar.classList.remove(
                "bg-success",
                "bg-warning",
                "bg-danger"
            );

            if (percent >= 100) {
                bar.classList.add("bg-danger");
            } else if (percent >= 70) {
                bar.classList.add("bg-warning");
            } else {
                bar.classList.add("bg-success");
            }
        });
    }

    function updateOverall() {
        const totalRegistered = Number(registered.textContent.trim());
        const totalRemaining = Number(remaining.textContent.trim());

        const total = totalRegistered + totalRemaining;

        const percent = total > 0
            ? Math.max(0, Math.min(
                100,
                Math.round(totalRegistered / total * 100)
            ))
            : 0;

        overallPercent.textContent = percent + "%";
        overallProgress.style.width = percent + "%";
        overallProgress.textContent = percent + "%";
        overallProgress.setAttribute("aria-valuenow", percent);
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

            case "highest":
                result.sort((a, b) =>
                    getPercent(b) - getPercent(a)
                );
                break;

            case "lowest":
                result.sort((a, b) =>
                    getPercent(a) - getPercent(b)
                );
                break;
        }

        let count = 0;

        result.forEach(function (row) {
            const title = row.cells[0].textContent.toLowerCase();
            const percent = getPercent(row);

            const matchSearch = title.includes(keyword);

            let matchFilter = true;

            if (filter.value === "low") {
                matchFilter = percent < 70;
            }

            if (filter.value === "high") {
                matchFilter = percent >= 70 && percent < 100;
            }

            if (filter.value === "full") {
                matchFilter = percent >= 100;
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

    reset.addEventListener("click", function () {
        search.value = "";
        filter.selectedIndex = 0;
        sort.selectedIndex = 0;

        render();
    });

    updateProgress();
    updateOverall();
    render();
});