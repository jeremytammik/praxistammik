const header = document.querySelector(".site-header");
const toggle = header.querySelector(".site-navigation-toggle");

toggle.addEventListener("click", () => {
  const expanded = toggle.getAttribute("aria-expanded") === "true";
  toggle.setAttribute("aria-expanded", String(!expanded));
});

toggle.hidden = false;
header.classList.add("menu-ready");
