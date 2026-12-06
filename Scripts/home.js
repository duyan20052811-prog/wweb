document.addEventListener("DOMContentLoaded", function () {
    const search = document.getElementById("homeSearch");
    const reset = document.getElementById("btnResetHome");
    const status = document.getElementById("homeStatus");
    const countdown = document.getElementById("eventCountdown");
    const nextTitle = document.getElementById("nextEventTitle");

    const cards = Array.from(
        document.querySelectorAll(".home-event")
    );

    if (!search || !reset || !status || !countdown || !nextTitle) return;

    function render() {
        const keyword = search.value.trim().toLowerCase();

        let count = 0;

        cards.forEach(function (card) {
            const title = card.dataset.title.toLowerCase();
            const location = card.dataset.location.toLowerCase();

            const visible =
                title.includes(keyword) ||
                location.includes(keyword);

            card.hidden = !visible;

            if (visible) count++;
        });

        status.textContent = count > 0
            ? "Hiển thị " + count + "/" + cards.length + " sự kiện."
            : "Không tìm thấy sự kiện phù hợp.";
    }

    function updateCountdown() {
        const now = Date.now();

        const upcoming = cards
            .map(function (card) {
                return {
                    title: card.dataset.title,
                    time: new Date(card.dataset.start).getTime()
                };
            })
            .filter(event => event.time > now)
            .sort((a, b) => a.time - b.time);

        if (upcoming.length === 0) {
            nextTitle.textContent = "Chưa có sự kiện sắp diễn ra";
            countdown.textContent = "--";
            return;
        }

        const nearest = upcoming[0];
        const remaining = nearest.time - now;

        const days = Math.floor(remaining / 86400000);
        const hours = Math.floor(remaining / 3600000) % 24;
        const minutes = Math.floor(remaining / 60000) % 60;
        const seconds = Math.floor(remaining / 1000) % 60;

        nextTitle.textContent = nearest.title;

        countdown.textContent =
            days + " ngày " +
            String(hours).padStart(2, "0") + ":" +
            String(minutes).padStart(2, "0") + ":" +
            String(seconds).padStart(2, "0");
    }

    search.addEventListener("input", render);

    reset.addEventListener("click", function () {
        search.value = "";
        render();
    });

    render();
    updateCountdown();

    setInterval(updateCountdown, 1000);
});