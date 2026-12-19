let searchTheme = determineComputedTheme();
const ninjaKeys = document.querySelector("ninja-keys");

if (searchTheme === "dark") {
  ninjaKeys.classList.add("dark");
} else {
  ninjaKeys.classList.remove("dark");
}

// The search UI (ninja-keys, ~35 small ES modules) is downloaded only when first needed:
// hovering/focusing the search button, clicking it, or pressing ⌘K / Ctrl K.
// Data set on the element before then (search-data.js) is kept by Lit when it upgrades.
let searchReady;
const loadSearch = () => {
  searchReady ||= import(ninjaKeys.dataset.module).then(() => customElements.whenDefined("ninja-keys"));
  return searchReady;
};

const openSearchModal = async () => {
  // collapse navbarNav if expanded on mobile
  const $navbarNav = $("#navbarNav");
  if ($navbarNav.hasClass("show")) {
    $navbarNav.collapse("hide");
  }
  await loadSearch();
  ninjaKeys.open();
};

// First ⌘K / Ctrl K: load the search and open it; afterwards ninja-keys handles the hotkey itself.
document.addEventListener("keydown", (event) => {
  if ((event.metaKey || event.ctrlKey) && event.key.toLowerCase() === "k" && !customElements.get("ninja-keys")) {
    event.preventDefault();
    openSearchModal();
  }
});

const searchToggle = document.getElementById("search-toggle");
if (searchToggle) {
  for (const type of ["pointerenter", "focus", "touchstart"]) {
    searchToggle.addEventListener(type, loadSearch, { once: true, passive: true });
  }
}
