/* The citation formats from cite-formats.lua: put them under Quarto's formatted
   reference in the appendix, open one format at a time (pressing the open one
   again closes it), and copy or download its text. */
document.addEventListener("DOMContentLoaded", function () {
  var box = document.querySelector(".cite-formats");
  var citeas = document.querySelector("#quarto-citation .quarto-appendix-citeas");
  if (!box || !citeas) return;
  citeas.after(box);
  box.hidden = false;

  var toggles = box.querySelectorAll(".cite-formats-toggle");
  toggles.forEach(function (t) {
    t.addEventListener("click", function () {
      var open = t.getAttribute("aria-expanded") !== "true";
      toggles.forEach(function (o) {
        var on = open && o === t;
        o.setAttribute("aria-expanded", on ? "true" : "false");
        document.getElementById(o.getAttribute("aria-controls")).hidden = !on;
      });
    });
  });

  box.querySelectorAll(".cite-formats-panel").forEach(function (panel) {
    var text = panel.querySelector("code").textContent + "\n";
    var file = panel.querySelector(".cite-formats-file");
    file.href = "data:" + file.dataset.mime + ";charset=utf-8," + encodeURIComponent(text);

    var copy = panel.querySelector(".cite-formats-copy");
    var status = panel.querySelector(".cite-formats-status");
    var timer;
    function done(ok) {
      copy.textContent = ok ? "Copied" : "Press Ctrl+C";
      copy.classList.toggle("is-copied", ok);
      status.textContent = ok ? "Copied to clipboard" : "";
      clearTimeout(timer);
      timer = setTimeout(function () {
        copy.textContent = "Copy";
        copy.classList.remove("is-copied");
        status.textContent = "";
      }, 1600);
    }
    copy.addEventListener("click", function () {
      if (navigator.clipboard && window.isSecureContext) {
        navigator.clipboard.writeText(text).then(function () { done(true); }, fallback);
      } else {
        fallback();
      }
    });
    // Without the clipboard API, select the text so the reader can copy it.
    function fallback() {
      var range = document.createRange();
      range.selectNodeContents(panel.querySelector("code"));
      var sel = window.getSelection();
      sel.removeAllRanges();
      sel.addRange(range);
      var ok = false;
      try { ok = document.execCommand("copy"); } catch (e) {}
      done(ok);
    }
  });
});
