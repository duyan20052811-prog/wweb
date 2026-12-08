document.addEventListener("DOMContentLoaded", function () {
    const txtName = document.getElementById("txtName");
    const txtEmail = document.getElementById("txtEmail");
    const nameError = document.getElementById("nameError");
    const emailError = document.getElementById("emailError");
    const eventTitle = document.getElementById("eventTitle");
    const button = document.getElementById("btnRegister");
    const message = document.getElementById("lblMessage");
    const seats = document.getElementById("remainingSeats");
    const form = button && button.form;

    if (!txtName || !txtEmail || !nameError || !emailError ||
        !eventTitle || !button || !message || !seats || !form) {
        return;
    }

    function showError(input, error, text) {
        error.textContent = text;
        input.classList.toggle("is-invalid", text !== "");
        return text === "";
    }

    function validateName() {
        const text = txtName.value.trim() === ""
            ? "Vui lòng nhập họ tên."
            : "";

        return showError(txtName, nameError, text);
    }

    function validateEmail() {
        const email = txtEmail.value.trim();
        const pattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        let text = "";

        if (email === "") {
            text = "Vui lòng nhập email.";
        } else if (!pattern.test(email)) {
            text = "Email không đúng định dạng.";
        }

        return showError(txtEmail, emailError, text);
    }

    txtName.addEventListener("input", validateName);
    txtEmail.addEventListener("input", validateEmail);
    txtEmail.addEventListener("invalid", validateEmail);

    form.addEventListener("submit", async function (event) {
        if (event.defaultPrevented) return;
        if (event.submitter && event.submitter !== button) return;

        event.preventDefault();

        if (button.disabled) return;

        const validName = validateName();
        const validEmail = validateEmail();

        if (!validName || !validEmail) {
            const invalidInput = !validName ? txtName : txtEmail;
            invalidInput.focus();
            return;
        }

        const title = eventTitle.textContent.trim();

        if (!window.confirm('Bạn có muốn đăng ký sự kiện "' + title + '" không?')) {
            return;
        }

        const fields = new FormData(form);
        fields.set(button.name, button.value);

        button.disabled = true;
        message.textContent = "Đang gửi đăng ký...";

        try {
            const response = await fetch(window.location.href, {
                method: "POST",
                body: new URLSearchParams(fields),
                credentials: "same-origin"
            });

            if (!response.ok) {
                throw new Error("Không nhận được phản hồi hợp lệ.");
            }

            const html = await response.text();
            const page = new DOMParser().parseFromString(html, "text/html");
            const newMessage = page.getElementById("lblMessage");
            const newSeats = page.getElementById("remainingSeats");

            if (!newMessage || !newSeats || !newMessage.textContent.trim()) {
                throw new Error("Phản hồi thiếu kết quả đăng ký.");
            }

            form.querySelectorAll('input[type="hidden"][id]').forEach(function (input) {
                const updatedInput = page.getElementById(input.id);

                if (updatedInput) {
                    input.value = updatedInput.value;
                }
            });

            message.textContent = newMessage.textContent.trim();
            seats.textContent = newSeats.textContent.trim();
        } catch {
            message.textContent =
                "Chưa nhận được kết quả. Hãy kiểm tra mục Sự kiện của tôi trước khi thử lại.";
        } finally {
            button.disabled = false;
        }
    });
});