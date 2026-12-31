// Optional extras. Every page works without this file.
(function () {
  "use strict";

  // Menu button for narrow screens.
  var button = document.querySelector(".nav-toggle");
  var menu = document.getElementById("site-nav");
  if (button && menu && menu.querySelector("a")) {
    var root = document.documentElement;
    var setOpen = function (open) {
      menu.classList.toggle("open", open);
      button.setAttribute("aria-expanded", String(open));
    };
    root.classList.add("js", "has-menu");
    button.hidden = false;
    button.addEventListener("click", function () {
      setOpen(!menu.classList.contains("open"));
    });
    document.addEventListener("keydown", function (event) {
      if (event.key === "Escape" && menu.classList.contains("open")) {
        setOpen(false);
        button.focus();
      }
    });
  }

  // Let keyboard users scroll wide code and tables.
  document.querySelectorAll("pre, table").forEach(function (el) {
    if (el.scrollWidth > el.clientWidth) el.tabIndex = 0;
  });

  // Copy buttons on code blocks.
  if (!navigator.clipboard) return;
  var status = document.createElement("p");
  status.className = "sr-only";
  status.setAttribute("role", "status");
  document.body.appendChild(status);

  document.querySelectorAll("pre").forEach(function (pre) {
    var box = document.createElement("div");
    var bar = document.createElement("div");
    var copy = document.createElement("button");
    box.className = "code";
    bar.className = "code-bar";
    copy.className = "copy";
    copy.type = "button";
    copy.textContent = "Copy";
    pre.parentNode.insertBefore(box, pre);
    bar.appendChild(copy);
    box.appendChild(bar);
    box.appendChild(pre);

    var timer;
    var show = function (label, message) {
      copy.textContent = label;
      status.textContent = message;
      clearTimeout(timer);
      timer = setTimeout(function () {
        copy.textContent = "Copy";
        status.textContent = "";
      }, 2000);
    };
    copy.addEventListener("click", function () {
      navigator.clipboard.writeText(pre.textContent.replace(/\n$/, "")).then(
        function () { show("Copied", "Copied to clipboard"); },
        function () { show("Failed", "Copy failed. Select the text and copy it."); }
      );
    });
  });
})();
