document.addEventListener("DOMContentLoaded", function () {
    const txtUser = document.getElementById("txtUser");
    const txtPassword = document.getElementById("txtPassword");
    const userError = document.getElementById("userError");
    const passwordError = document.getElementById("passwordError");

    if (!txtUser || !txtPassword) return;

    const form = txtUser.closest("form");

    function validateUser() {
        if (txtUser.value.trim() === "") {
            userError.textContent = "Vui lòng nhập mã nhân viên.";
            txtUser.classList.add("is-invalid");
            return false;
        }

        userError.textContent = "";
        txtUser.classList.remove("is-invalid");
        return true;
    }

    function validatePassword() {
        if (txtPassword.value.length === 0) {
            passwordError.textContent = "Vui lòng nhập mật khẩu.";
            txtPassword.classList.add("is-invalid");
            return false;
        }

        passwordError.textContent = "";
        txtPassword.classList.remove("is-invalid");
        return true;
    }

    txtUser.addEventListener("input", validateUser);
    txtPassword.addEventListener("input", validatePassword);

    form.addEventListener("submit", function (e) {
        const validUser = validateUser();
        const validPassword = validatePassword();

        if (!validUser || !validPassword) {
            e.preventDefault();

            if (!validUser) {
                txtUser.focus();
            } else {
                txtPassword.focus();
            }
        }
    });
});