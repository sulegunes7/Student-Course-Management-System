$(function () {
    // Client-side validation for the Add Student form.
    $("#studentForm").on("submit", function (event) {
        let valid = true;

        $(this).find("[required]").each(function () {
            const field = $(this);
            const value = String(field.val() ?? "").trim();
            const type = field.attr("type");

            let fieldIsValid = value !== "";

            if (fieldIsValid && type === "email") {
                fieldIsValid = /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(value);
            }

            if (fieldIsValid && type === "number") {
                fieldIsValid = Number(value) >= Number(field.attr("min") || 0);
            }

            field.toggleClass("is-invalid", !fieldIsValid);
            if (!fieldIsValid) valid = false;
        });

        if (!valid) {
            event.preventDefault();
        }
    });
});
