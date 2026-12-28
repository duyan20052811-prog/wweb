document.addEventListener("DOMContentLoaded", function () {
    const txtCode = document.getElementById("txtCode");
    const txtName = document.getElementById("txtName");
    const txtEmail = document.getElementById("txtEmail");
    const txtPassword = document.getElementById("txtPassword");
    const txtAccessCode = document.getElementById("txtAccessCode");
    const txtConfirm = document.getElementById("txtConfirm");

    if (!txtCode || !txtName || !txtEmail || !txtPassword || !txtConfirm || !txtAccessCode) return;

    const form = txtCode.closest("form");

    function showError(input, errorId, message) {
        document.getElementById(errorId).textContent = message;
        input.classList.toggle("is-invalid", message !== "");
        return message === "";
    }

    function validateCode() {
        return showError(
            txtCode,
            "codeError",
            txtCode.value.trim() === ""
                ? "Vui lòng nhập mã nhân viên."
                : ""
        );
    }

    function validateAccessCode() {
        const value = txtAccessCode.value.trim();
        const pattern = /^[A-Za-z]{2}[0-9]{4}$/;
        let message = "";

        if (!value) {
            message = "Vui lòng nhập mã định danh truy cập.";
        } else if (!pattern.test(value)) {
            message = "Mã phải gồm 2 chữ cái đầu và 4 chữ số.";
        }

        return showError(txtAccessCode, "accessCodeError", message);
    }

    function validateName() {
        return showError(
            txtName,
            "nameError",
            txtName.value.trim() === ""
                ? "Vui lòng nhập họ tên."
                : ""
        );
    }

    function validateEmail() {
        const email = txtEmail.value.trim();
        const pattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

        let message = "";

        if (!email) {
            message = "Vui lòng nhập email.";
        } else if (!pattern.test(email)) {
            message = "Email không đúng định dạng.";
        }

        return showError(txtEmail, "emailError", message);
    }

    function validatePassword() {
        let message = "";

        if (txtPassword.value.length === 0) {
            message = "Vui lòng nhập mật khẩu.";
        } else if (txtPassword.value.length < 6) {
            message = "Mật khẩu phải có ít nhất 6 ký tự.";
        }

        return showError(txtPassword, "passwordError", message);
    }

    function validateConfirm() {
        let message = "";

        if (txtConfirm.value.length === 0) {
            message = "Vui lòng nhập lại mật khẩu.";
        } else if (txtConfirm.value !== txtPassword.value) {
            message = "Mật khẩu xác nhận không khớp.";
        }

        return showError(txtConfirm, "confirmError", message);
    }

    txtCode.addEventListener("input", validateCode);
    txtAccessCode.addEventListener("input", validateAccessCode);
    txtName.addEventListener("input", validateName);
    txtEmail.addEventListener("input", validateEmail);

    txtPassword.addEventListener("input", function () {
        validatePassword();

        if (txtConfirm.value !== "") {
            validateConfirm();
        }
    });

    txtConfirm.addEventListener("input", validateConfirm);

    form.addEventListener("submit", function (e) {
        const results = [
            validateCode(),
            validateAccessCode(),
            validateName(),
            validateEmail(),
            validatePassword(),
            validateConfirm()
        ];

        if (results.includes(false)) {
            e.preventDefault();

            const firstInvalid = form.querySelector(".is-invalid");

            if (firstInvalid) {
                firstInvalid.focus();
            }
        }
    });
});