// Show the platform's search shortcut: ⌘K on Apple devices, Ctrl K elsewhere.
document.addEventListener("readystatechange", () => {
  if (document.readyState === "interactive") {
    const platform = navigator.userAgentData?.platform || navigator.platform || "";
    const isApple = /mac|iphone|ipad|ipod/i.test(platform);
    const kbd = document.querySelector("#search-toggle .search-shortcut");
    if (kbd && isApple) kbd.textContent = "\u2318K";
  }
});
