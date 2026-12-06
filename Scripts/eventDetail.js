document.addEventListener("DOMContentLoaded", function () {
    const txtName = document.getElementById("txtName");
    const txtEmail = document.getElementById("txtEmail");
    const nameError = document.getElementById("nameError");
    const emailError = document.getElementById("emailError");
    const eventTitle = document.getElementById("eventTitle");

    if (!txtName || !txtEmail) return;

    const form = txtName.closest("form");

    function showError(input, error, message) {
        error.textContent = message;
        input.classList.toggle("is-invalid", message !== "");
        return message === "";
    }

    function validateName() {
        return showError(
            txtName,
            nameError,
            txtName.value.trim() === ""
                ? "Vui lòng nhập họ tên."
                : ""
        );
    }

    function validateEmail() {
        const email = txtEmail.value.trim();
        const pattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

        let message = "";

        if (email === "") {
            message = "Vui lòng nhập email.";
        } else if (!pattern.test(email)) {
            message = "Email không đúng định dạng.";
        }

        return showError(txtEmail, emailError, message);
    }

    txtName.addEventListener("input", validateName);
    txtEmail.addEventListener("input", validateEmail);
    txtEmail.addEventListener("invalid", validateEmail);

    form.addEventListener("submit", function (e) {
        const validName = validateName();
        const validEmail = validateEmail();

        if (!validName || !validEmail) {
            e.preventDefault();

            if (!validName) {
                txtName.focus();
            } else {
                txtEmail.focus();
            }

            return;
        }

        const title = eventTitle.textContent.trim();

        const confirmed = confirm(
            "Bạn có chắc chắn muốn đăng ký tham gia sự kiện " +
            title + " không?"
        );

        if (!confirmed) {
            e.preventDefault();
        }
    });
});