document.addEventListener("DOMContentLoaded", function () {
    const txtTitle = document.getElementById("txtTitle");
    const txtLocation = document.getElementById("txtLocation");
    const txtStart = document.getElementById("txtStart");
    const txtCapacity = document.getElementById("txtCapacity");
    const txtDescription = document.getElementById("txtDescription");
    const descriptionCount = document.getElementById("descriptionCount");

    if (!txtTitle || !txtLocation || !txtStart ||
        !txtCapacity || !txtDescription) return;

    const form = txtTitle.closest("form");

    function showError(input, errorId, message) {
        document.getElementById(errorId).textContent = message;
        input.classList.toggle("is-invalid", message !== "");

        return message === "";
    }

    function validateTitle() {
        let message = "";

        if (txtTitle.value.trim() === "") {
            message = "Vui lòng nhập tên sự kiện.";
        } else if (txtTitle.value.length > 200) {
            message = "Tên sự kiện không được vượt quá 200 ký tự.";
        }

        return showError(txtTitle, "titleError", message);
    }

    function validateLocation() {
        let message = "";

        if (txtLocation.value.trim() === "") {
            message = "Vui lòng nhập địa điểm.";
        } else if (txtLocation.value.length > 200) {
            message = "Địa điểm không được vượt quá 200 ký tự.";
        }

        return showError(txtLocation, "locationError", message);
    }

    function validateStart() {
        let message = "";

        if (txtStart.value === "") {
            message = "Vui lòng chọn thời gian tổ chức.";
        } else if (isNaN(new Date(txtStart.value).getTime())) {
            message = "Thời gian không hợp lệ.";
        }

        return showError(txtStart, "startError", message);
    }

    function validateCapacity() {
        const value = Number(txtCapacity.value);
        let message = "";

        if (txtCapacity.value.trim() === "") {
            message = "Vui lòng nhập số chỗ.";
        } else if (!Number.isInteger(value)) {
            message = "Số chỗ phải là số nguyên.";
        } else if (value < 1 || value > 10000) {
            message = "Số chỗ phải từ 1 đến 10000.";
        }

        return showError(txtCapacity, "capacityError", message);
    }

    function updateDescriptionCount() {
        descriptionCount.textContent =
            txtDescription.value.length + " ký tự";
    }

    txtTitle.addEventListener("input", validateTitle);
    txtLocation.addEventListener("input", validateLocation);
    txtStart.addEventListener("change", validateStart);
    txtCapacity.addEventListener("input", validateCapacity);
    txtCapacity.addEventListener("invalid", validateCapacity);
    txtDescription.addEventListener("input", updateDescriptionCount);

    form.addEventListener("submit", function (e) {
        const results = [
            validateTitle(),
            validateLocation(),
            validateStart(),
            validateCapacity()
        ];

        if (results.includes(false)) {
            e.preventDefault();

            const firstInvalid = form.querySelector(".is-invalid");

            if (firstInvalid) {
                firstInvalid.focus();
            }

            return;
        }

        const confirmed = confirm(
            'Bạn có chắc chắn muốn lưu sự kiện "' +
            txtTitle.value.trim() +
            '" không?'
        );

        if (!confirmed) {
            e.preventDefault();
        }
    });

    updateDescriptionCount();
});