(function () {
    const list = document.getElementById("eventList");
    const search = document.getElementById("eventSearch");
    const status = document.getElementById("eventStatus");
    const filter = document.getElementById("eventFilter");
    const sort = document.getElementById("eventSort");
    const reset = document.getElementById("btnReset");

    if (!list || !search || !status || !filter || !sort || !reset) return;

    let timer;
    let latestRequest = 0;
    let loading = false;
    let events = [];

    function add(parent, tag, className, text) {
        const element = document.createElement(tag);
        element.className = className;

        if (text !== undefined) {
            element.textContent = text;
        }

        parent.appendChild(element);
        return element;
    }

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
        if (loading) return;

        let result = [...events];

        if (filter.value === "available") {
            result = result.filter(event => event.Remaining > 0);
        } else if (filter.value === "full") {
            result = result.filter(event => event.Remaining <= 0);
        }

        switch (sort.value) {
            case "name":
                result.sort((a, b) => a.Title.localeCompare(b.Title, "vi"));
                break;
            case "date":
                result.sort((a, b) => parseDate(a.Time) - parseDate(b.Time));
                break;
            case "remaining":
                result.sort((a, b) => b.Remaining - a.Remaining);
                break;
        }

        list.textContent = "";
        status.textContent = result.length
            ? "Tìm thấy " + result.length + " sự kiện."
            : "Không có sự kiện phù hợp.";

        result.forEach(function (event) {
            const column = add(list, "div", "col-12 col-md-6 col-lg-4");
            const card = add(column, "div", "card event-card h-100");
            const image = add(card, "img", "event-img");
            const imageNumber = ((Number(event.Id) + 2) % 3) + 1;

            image.src = "Images/event-" + imageNumber + ".jpg";
            image.alt = event.Title;
            image.loading = "lazy";

            const body = add(card, "div", "card-body");

            add(body, "h5", "card-title", event.Title);
            add(body, "p", "mb-1", "Thời gian: " + event.Time);
            add(body, "p", "mb-1", "Địa điểm: " + event.Location);

            const hasSeats = event.Remaining > 0;

            add(
                body,
                "p",
                hasSeats ? "text-success fw-bold" : "text-danger fw-bold",
                hasSeats ? "Còn " + event.Remaining + " chỗ" : "Đã hết chỗ"
            );

            const link = add(
                body,
                "a",
                "btn btn-primary",
                hasSeats ? "Xem và đăng ký" : "Xem chi tiết"
            );

            link.href = "EventDetail.aspx?id=" + encodeURIComponent(event.Id);
        });
    }

    async function load() {
        const request = ++latestRequest;
        const url = new URL(list.dataset.api, window.location.href);

        url.searchParams.set("q", search.value.trim());
        loading = true;
        status.textContent = "Đang tải sự kiện...";

        try {
            const response = await fetch(url, { cache: "no-store" });

            if (!response.ok) {
                throw new Error("Không tải được danh sách sự kiện.");
            }

            const data = await response.json();

            if (request !== latestRequest) return;

            if (!Array.isArray(data)) {
                throw new Error("Dữ liệu sự kiện không hợp lệ.");
            }

            events = data;
            loading = false;
            render();
        } catch {
            if (request !== latestRequest) return;

            events = [];
            loading = false;
            list.textContent = "";
            status.textContent = "Không tải được danh sách sự kiện. Vui lòng thử lại.";
        }
    }

    search.addEventListener("input", function () {
        clearTimeout(timer);
        latestRequest++;
        loading = true;
        status.textContent = "Đang tìm kiếm...";
        timer = setTimeout(load, 300);
    });

    filter.addEventListener("change", render);
    sort.addEventListener("change", render);

    reset.addEventListener("click", function (event) {
        event.preventDefault();
        clearTimeout(timer);
        search.value = "";
        filter.selectedIndex = 0;
        sort.selectedIndex = 0;
        load();
    });

    window.addEventListener("pageshow", function (event) {
        if (event.persisted) {
            clearTimeout(timer);
            load();
        }
    });

    load();
})();