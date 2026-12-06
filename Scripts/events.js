(function () {
    const list = document.getElementById("eventList");
    const box = document.getElementById("eventSearch");
    const status = document.getElementById("eventStatus");
    const filter = document.getElementById("eventFilter");
    const sort = document.getElementById("eventSort");
    const reset = document.getElementById("btnReset");

    if (!list || !box || !status) return;

    let timer;
    let latest = 0;
    let events = [];

    function add(parent, tag, cls, text) {
        const el = document.createElement(tag);
        el.className = cls;

        if (text !== undefined) {
            el.textContent = text;
        }

        parent.appendChild(el);
        return el;
    }

    function parseDate(value) {
        const parts = value.split(/[/ :]/);

        return new Date(
            Number(parts[2]),
            Number(parts[1]) - 1,
            Number(parts[0]),
            Number(parts[3]),
            Number(parts[4])
        ).getTime();
    }

    function render() {
        let result = [...events];

        if (filter.value === "available") {
            result = result.filter(e => e.Remaining > 0);
        }

        if (filter.value === "full") {
            result = result.filter(e => e.Remaining <= 0);
        }

        switch (sort.value) {
            case "name":
                result.sort((a, b) =>
                    a.Title.localeCompare(b.Title, "vi")
                );
                break;

            case "date":
                result.sort((a, b) =>
                    parseDate(a.Time) - parseDate(b.Time)
                );
                break;

            case "remaining":
                result.sort((a, b) =>
                    b.Remaining - a.Remaining
                );
                break;
        }

        list.textContent = "";

        status.textContent = result.length
            ? "Tìm thấy " + result.length + " sự kiện."
            : "Không có sự kiện phù hợp.";

        result.forEach(function (e) {
            const col = add(
                list,
                "div",
                "col-12 col-md-6 col-lg-4"
            );

            const card = add(
                col,
                "div",
                "card event-card h-100"
            );

            const img = add(card, "img", "event-img");

            img.src =
                "Images/event-" +
                ((Number(e.Id) + 2) % 3 + 1) +
                ".jpg";

            img.alt = e.Title;
            img.loading = "lazy";

            const body = add(card, "div", "card-body");

            add(body, "h5", "card-title", e.Title);
            add(body, "p", "mb-1", "Thời gian: " + e.Time);
            add(body, "p", "mb-1", "Địa điểm: " + e.Location);

            if (e.Remaining > 0) {
                add(
                    body,
                    "p",
                    "text-success fw-bold",
                    "Còn " + e.Remaining + " chỗ"
                );
            } else {
                add(
                    body,
                    "p",
                    "text-danger fw-bold",
                    "Đã hết chỗ"
                );
            }

            const link = add(
                body,
                "a",
                "btn btn-primary",
                e.Remaining > 0
                    ? "Xem và đăng ký"
                    : "Xem chi tiết"
            );

            link.href =
                "EventDetail.aspx?id=" +
                encodeURIComponent(e.Id);
        });
    }

    function load() {
        const request = ++latest;

        status.textContent = "Đang tải sự kiện...";
        list.textContent = "";

        fetch(
            list.dataset.api +
            "?q=" +
            encodeURIComponent(box.value.trim())
        )
            .then(function (response) {
                if (!response.ok) {
                    throw new Error(response.status);
                }

                return response.json();
            })
            .then(function (data) {
                if (request !== latest) return;

                if (!Array.isArray(data)) {
                    throw new Error("Dữ liệu không hợp lệ");
                }

                events = data;
                render();
            })
            .catch(function () {
                if (request !== latest) return;

                events = [];
                list.textContent = "";
                status.textContent =
                    "Không tải được danh sách sự kiện. Vui lòng thử lại.";
            });
    }

    box.addEventListener("input", function () {
        clearTimeout(timer);
        latest++;

        status.textContent = "Đang tìm kiếm...";
        timer = setTimeout(load, 300);
    });

    filter.addEventListener("change", render);

    sort.addEventListener("change", render);

    reset.addEventListener("click", function (e) {
    e.preventDefault();

    clearTimeout(timer);

    box.value = "";
    filter.selectedIndex = 0;
    sort.selectedIndex = 0;

    load();
});

    load();
})();