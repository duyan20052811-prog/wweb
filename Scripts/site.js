document.querySelectorAll('input[type=search]').forEach(function (box) {
  box.addEventListener('keydown', function (e) { if (e.key === 'Enter') e.preventDefault(); });
});

document.querySelectorAll('.table-search').forEach(function (box) {
  box.addEventListener('input', function () {
    var q = box.value.toLowerCase();
    document.querySelectorAll('.data-table tbody tr').forEach(function (row) {
      row.hidden = row.textContent.toLowerCase().indexOf(q) < 0;
    });
  });
});

document.querySelectorAll('.show-password').forEach(function (check) {
  check.addEventListener('change', function () {
    check.closest('.form-box').querySelectorAll('input[id*=txtPassword], input[id*=txtConfirm]').forEach(function (input) {
      input.type = check.checked ? 'text' : 'password';
    });
  });
});

(function () {
  var output = document.getElementById('presentCount');
  if (!output) return;
  var boxes = document.querySelectorAll('.attend input[type=checkbox]');
  function count() {
    output.textContent = document.querySelectorAll('.attend input:checked').length + '/' + boxes.length;
  }
  boxes.forEach(function (b) { b.addEventListener('change', count); });
  document.getElementById('checkAll').addEventListener('click', function () {
    boxes.forEach(function (b) { b.checked = true; });
    count();
  });
  count();
})();
(function () {
    const path = window.location.pathname.toLowerCase();

    document.querySelectorAll(".site-nav .nav-link").forEach(function (link) {
        const target = new URL(link.href).pathname.toLowerCase();

        const active =
            target === path ||
            (target.endsWith("/default.aspx") && path === "/") ||
            (target.endsWith("/admin/dashboard.aspx") &&
                path.includes("/admin/")) ||
            (target.endsWith("/events.aspx") &&
                path.endsWith("/eventdetail.aspx"));

        link.classList.toggle("fw-bold", active);
        link.classList.toggle("text-decoration-underline", active);

        if (active) {
            link.setAttribute("aria-current", "page");
        } else {
            link.removeAttribute("aria-current");
        }
    });
})();
