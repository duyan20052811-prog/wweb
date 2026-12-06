(function () {
  var list = document.getElementById('eventList');
  var box = document.getElementById('eventSearch');
  var status = document.getElementById('eventStatus');
  var timer, latest = 0;

  function add(parent, tag, cls, text) {
    var el = document.createElement(tag);
    el.className = cls;
    if (text) el.textContent = text;
    parent.appendChild(el);
    return el;
  }

  function load() {
    var request = ++latest;
    fetch(list.dataset.api + '?q=' + encodeURIComponent(box.value))
      .then(function (r) { if (!r.ok) throw new Error(r.status); return r.json(); })
      .then(function (events) {
        if (request !== latest) return;
        list.textContent = '';
        status.textContent = events.length ? '' : 'Không có sự kiện phù hợp.';
        events.forEach(function (e) {
          var col = add(list, 'div', 'col-12 col-md-6 col-lg-4');
          var card = add(col, 'div', 'card event-card h-100');
          var img = add(card, 'img', 'event-img');
          img.src = 'Images/event-' + ((e.Id + 2) % 3 + 1) + '.jpg';
          img.alt = '';
          var body = add(card, 'div', 'card-body');
          add(body, 'h5', 'card-title', e.Title);
          add(body, 'p', 'mb-1', e.Time);
          add(body, 'p', 'mb-1', e.Location);
          add(body, 'p', '', 'Còn ' + e.Remaining + ' chỗ');
          add(body, 'a', 'btn btn-primary', 'Xem và đăng ký').href = 'EventDetail.aspx?id=' + e.Id;
        });
      })
      .catch(function () { status.textContent = 'Không tải được danh sách sự kiện.'; });
  }

  box.addEventListener('input', function () { clearTimeout(timer); timer = setTimeout(load, 300); });
  load();
})();
