(function () {
    "use strict";

    var startInput = document.querySelector("[id$='_StartAtText']");
    var endInput = document.querySelector("[id$='_EndAtText']");

    if (!startInput || !endInput || !startInput.form || startInput.form !== endInput.form) {
        return;
    }

    function validateDateRange() {
        var invalidRange = startInput.value && endInput.value
            && new Date(endInput.value) <= new Date(startInput.value);
        endInput.setCustomValidity(invalidRange ? "Thời gian kết thúc phải sau thời gian bắt đầu." : "");
    }

    startInput.addEventListener("change", validateDateRange);
    endInput.addEventListener("change", validateDateRange);
    startInput.form.addEventListener("submit", function (event) {
        validateDateRange();
        if (!endInput.checkValidity()) {
            event.preventDefault();
            endInput.reportValidity();
        }
    });
}());
