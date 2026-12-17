(function () {
  "use strict";
  var root = document.documentElement;

  // ===== الوضع الداكن =====
  var themeBtn = document.querySelector(".theme-btn");
  if (themeBtn) {
    themeBtn.addEventListener("click", function () {
      var next = root.dataset.theme === "dark" ? "light" : "dark";
      root.dataset.theme = next;
    });
  }

  // ===== زر النسخ =====
  function copyText(text) {
    if (navigator.clipboard && window.isSecureContext) {
      return navigator.clipboard.writeText(text).catch(function () { return fallbackCopy(text); });
    }
    return Promise.resolve(fallbackCopy(text));
  }
  function fallbackCopy(text) {
    var ta = document.createElement("textarea");
    ta.value = text;
    ta.setAttribute("readonly", "");
    ta.style.position = "fixed";
    ta.style.opacity = "0";
    document.body.appendChild(ta);
    ta.select();
    try { document.execCommand("copy"); } catch (e) { /* تجاهل */ }
    document.body.removeChild(ta);
  }
  document.querySelectorAll(".copy-btn").forEach(function (btn) {
    btn.addEventListener("click", function () {
      var code = btn.closest(".code-block").querySelector("pre").innerText;
      copyText(code).then(function () {
        var label = btn.querySelector("span");
        btn.classList.add("done");
        label.textContent = "تم النسخ";
        setTimeout(function () { btn.classList.remove("done"); label.textContent = "نسخ"; }, 1600);
      });
    });
  });

  // ===== التحديات =====
  document.querySelectorAll(".challenges").forEach(function (box) {
    var tabs = box.querySelectorAll(".ch-tab");
    var panels = box.querySelectorAll(".ch-panel");
    function show(i) {
      tabs.forEach(function (t, j) { t.classList.toggle("active", i === j); t.setAttribute("aria-selected", i === j); });
      panels.forEach(function (p, j) { p.hidden = i !== j; });
    }
    tabs.forEach(function (t, i) { t.addEventListener("click", function () { show(i); }); });
    panels.forEach(function (p, i) {
      var sol = p.querySelector(".ch-solution");
      var btn = p.querySelector(".btn-sol");
      btn.setAttribute("aria-expanded", "false");
      btn.addEventListener("click", function () {
        var open = sol.hidden;
        sol.hidden = !open;
        btn.setAttribute("aria-expanded", open);
        btn.textContent = open ? "إخفاء الحل" : "إظهار الحل";
      });
      var next = p.querySelector(".btn-next");
      if (next) next.addEventListener("click", function () { show(i + 1); tabs[i + 1].focus(); });
    });
  });

  // ===== فهرس «في هذه الصفحة» =====
  var tocLinks = document.querySelectorAll(".toc a");
  if (tocLinks.length && "IntersectionObserver" in window) {
    var map = {};
    tocLinks.forEach(function (a) { map[decodeURIComponent(a.getAttribute("href").slice(1))] = a; });
    var heads = Array.prototype.filter.call(document.querySelectorAll(".content h2[id], .content h3[id]"), function (h) { return map[h.id]; });
    var setActive = function () {
      var current = heads[0];
      for (var i = 0; i < heads.length; i++) {
        if (heads[i].getBoundingClientRect().top < 140) current = heads[i];
      }
      tocLinks.forEach(function (a) { a.classList.remove("on"); });
      if (current) map[current.id].classList.add("on");
    };
    var ticking = false;
    window.addEventListener("scroll", function () {
      if (!ticking) { requestAnimationFrame(function () { setActive(); ticking = false; }); ticking = true; }
    }, { passive: true });
    setActive();
  }

  // ===== قائمة الهاتف =====
  var menuBtn = document.querySelector(".menu-btn");
  var sidebar = document.querySelector(".sidebar");
  var scrim = document.querySelector(".scrim");
  function setMenu(open) {
    if (!sidebar) return;
    sidebar.classList.toggle("open", open);
    if (scrim) scrim.hidden = !open;
    menuBtn.setAttribute("aria-expanded", open);
  }
  if (menuBtn) {
    if (!sidebar) {
      menuBtn.addEventListener("click", function () { location.href = "lesson-1.html"; });
      menuBtn.setAttribute("aria-label", "الدروس");
    } else {
      menuBtn.addEventListener("click", function () { setMenu(!sidebar.classList.contains("open")); });
      if (scrim) scrim.addEventListener("click", function () { setMenu(false); });
      sidebar.querySelectorAll("a").forEach(function (a) { a.addEventListener("click", function () { setMenu(false); }); });
    }
  }

  // ===== البحث =====
  var modal = document.querySelector(".search-modal");
  var input = modal && modal.querySelector("input");
  var list = modal && modal.querySelector(".search-results");
  var index = window.SEARCH_INDEX || [];
  var sel = 0;
  var norm = function (s) { return s.replace(/[\u2066-\u2069]/g, "").toLowerCase().replace(/[\u064B-\u0652\u0640]/g, "").replace(/[أإآ]/g, "ا").replace(/ة/g, "ه").replace(/ى/g, "ي"); };
  var escHtml = function (s) { return s.replace(/[&<>"]/g, function (c) { return { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" }[c]; }); };

  function render() {
    var q = norm(input.value.trim());
    var words = q.split(/\s+/).filter(Boolean);
    var hits = index.filter(function (it) {
      var hay = norm(it.t + " " + it.l);
      return words.every(function (w) { return hay.indexOf(w) !== -1; });
    }).slice(0, 12);
    if (!q) hits = index.filter(function (it) { return it.u.indexOf("#") === -1 || it.u.indexOf("index") === 0; }).slice(0, 8);
    sel = 0;
    if (!hits.length) { list.innerHTML = '<li class="empty">لا توجد نتائج</li>'; return; }
    list.innerHTML = hits.map(function (it, i) {
      return '<li><a href="' + it.u + '" role="option"' + (i === 0 ? ' class="sel"' : "") + "><b>" + escHtml(it.t) + "</b><small>" + escHtml(it.l) + "</small></a></li>";
    }).join("");
  }
  function openSearch() {
    if (!modal) return;
    modal.hidden = false;
    input.value = "";
    render();
    setTimeout(function () { input.focus(); }, 0);
  }
  function closeSearch() { if (modal) modal.hidden = true; }
  function move(d) {
    var items = list.querySelectorAll("a");
    if (!items.length) return;
    items[sel].classList.remove("sel");
    sel = (sel + d + items.length) % items.length;
    items[sel].classList.add("sel");
    items[sel].scrollIntoView({ block: "nearest" });
  }
  var sBtn = document.querySelector(".search-btn");
  if (sBtn) sBtn.addEventListener("click", openSearch);
  if (modal) {
    input.addEventListener("input", render);
    modal.addEventListener("click", function (e) { if (e.target === modal) closeSearch(); });
    list.addEventListener("click", function (e) { if (e.target.closest("a")) closeSearch(); });
    input.addEventListener("keydown", function (e) {
      if (e.key === "ArrowDown") { e.preventDefault(); move(1); }
      else if (e.key === "ArrowUp") { e.preventDefault(); move(-1); }
      else if (e.key === "Enter") {
        var a = list.querySelectorAll("a")[sel];
        if (a) { closeSearch(); location.href = a.getAttribute("href"); }
      }
    });
  }
  document.addEventListener("keydown", function (e) {
    if ((e.ctrlKey || e.metaKey) && (e.key === "k" || e.key === "K" || e.code === "KeyK")) { e.preventDefault(); openSearch(); }
    else if (e.key === "/" && !/INPUT|TEXTAREA/.test(document.activeElement.tagName)) { e.preventDefault(); openSearch(); }
    else if (e.key === "Escape") { closeSearch(); setMenu(false); }
  });
})();
